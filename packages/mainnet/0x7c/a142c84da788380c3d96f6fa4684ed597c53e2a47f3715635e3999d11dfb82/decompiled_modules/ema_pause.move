module 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause {
    struct EmaState has drop, store {
        fast: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        slow: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        last_price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        last_update_s: u64,
    }

    public(friend) fun armed_floor(arg0: &EmaState, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let (_, v1, _, v3) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ema_pause_settings(arg1);
        let v4 = if (v1 > 0) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(arg2, arg0.fast)
        } else {
            arg2
        };
        if (v3 > 0) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(v4, arg0.slow)
        } else {
            v4
        }
    }

    fun catch_up(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: u64, arg3: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        if (arg3 == 0 || arg2 == 0) {
            return arg0
        };
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ge(arg0, arg1)) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(arg0, arg1), half_pow(arg2, arg3)))
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(arg1, arg0), half_pow(arg2, arg3)))
        }
    }

    public(friend) fun fast(arg0: &EmaState) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.fast
    }

    public(friend) fun half_pow(arg0: u64, arg1: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = arg0 / arg1;
        if (v0 >= 60) {
            return 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)
        };
        let v1 = (arg1 as u128);
        let v2 = ((arg0 % arg1) as u128);
        let v3 = 1000000000000000000;
        let v4 = vector[707106781186547524, 840896415253714543, 917004043204671232, 957603280698573647, 978572062087700135, 989228013193975484, 994599423483633176, 997296056085470126, 998647112890970174, 999323327502650752, 999661606496243684, 999830788931929063, 999915390886613498, 999957694548431133, 999978847050491930, 999989423469314464, 999994711720674283, 999997355856841395, 999998677927546760, 999999338963554895, 999999669481722826, 999999834740847758, 999999917370420465, 999999958685209379, 999999979342604476, 999999989671302185, 999999994835651079, 999999997417825536, 999999998708912767, 999999999354456383, 999999999677228192, 999999999838614096];
        let v5 = 0;
        while (v2 != 0 && v5 < 0x1::vector::length<u256>(&v4)) {
            v2 = v2 * 2;
            if (v2 >= v1) {
                v2 = v2 - v1;
                let v6 = v3 * *0x1::vector::borrow<u256>(&v4, v5);
                v3 = v6 / 1000000000000000000;
            };
            v5 = v5 + 1;
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from_scaled_val(v3 >> (v0 as u8))
    }

    public(friend) fun new_state(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: u64) : EmaState {
        EmaState{
            fast          : arg0,
            slow          : arg0,
            last_price    : arg0,
            last_update_s : arg1,
        }
    }

    public(friend) fun on_refresh(arg0: &mut EmaState, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : bool {
        let v0 = if (arg2 > arg0.last_update_s) {
            arg2 - arg0.last_update_s
        } else {
            0
        };
        arg0.fast = catch_up(arg0.fast, arg0.last_price, v0, arg3);
        arg0.slow = catch_up(arg0.slow, arg0.last_price, v0, arg5);
        let v1 = past_gap(arg1, arg0.fast, arg4) || past_gap(arg1, arg0.slow, arg6);
        arg0.last_price = arg1;
        arg0.last_update_s = arg2;
        v1
    }

    fun past_gap(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: u64) : bool {
        if (arg2 == 0) {
            return false
        };
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(arg0);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(arg1);
        let v2 = 10000 + (arg2 as u256);
        v0 * 10000 > v1 * v2 || v1 * 10000 > v0 * v2
    }

    public(friend) fun slow(arg0: &EmaState) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.slow
    }

    // decompiled from Move bytecode v7
}

