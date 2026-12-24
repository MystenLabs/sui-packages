module 0x2a530b9c6aa7ac619c21bbe8ffefc3c0850b3fc98325daf7583feec22ffedaa7::v2_gate_and_split {
    struct ArbReceiptV2<phantom T0> {
        repay_amount: u64,
        min_profit: u64,
        treasury: address,
    }

    public fun assert_clmm_inv_spread_bps(arg0: u128, arg1: u128, arg2: u64) : u64 {
        assert!(arg0 > 0 && arg1 > 0, 3006);
        let v0 = (arg0 as u256) * (arg1 as u256) >> 64;
        assert!(v0 < 1329227995784915872903807060280344576, 3004);
        let v1 = v0 * v0;
        assert!(v1 > 340282366920938463463374607431768211456, 3006);
        let v2 = (v1 - 340282366920938463463374607431768211456) * (10000 as u256) / 340282366920938463463374607431768211456;
        assert!(v2 >= (arg2 as u256), 3006);
        if (v2 > (18446744073709551615 as u256)) {
            (18446744073709551615 as u64)
        } else {
            (v2 as u64)
        }
    }

    public fun assert_clmm_spread_bps(arg0: u128, arg1: u128, arg2: u64) : u64 {
        assert!(arg0 > 0 && arg1 > arg0, 3006);
        let v0 = (arg0 as u256);
        let v1 = (arg1 as u256);
        let v2 = (v1 * v1 - v0 * v0) * (10000 as u256) / v0 * v0;
        assert!(v2 >= (arg2 as u256), 3006);
        if (v2 > (18446744073709551615 as u256)) {
            (18446744073709551615 as u64)
        } else {
            (v2 as u64)
        }
    }

    public fun assert_deadline_ms(arg0: &0x2::clock::Clock, arg1: u64) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 3008);
    }

    public fun assert_min_balance_and_split_repay<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0, 3003);
        assert!(arg3 != @0x0, 3002);
        let v0 = (arg1 as u128) + (arg2 as u128);
        assert!(v0 <= 18446744073709551615, 3004);
        assert!((0x2::balance::value<T0>(&arg0) as u128) >= v0, 3001);
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::balance::send_funds<T0>(arg0, arg3);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
        0x2::balance::split<T0>(&mut arg0, arg1)
    }

    public fun assert_profit_and_settle_sip58<T0>(arg0: ArbReceiptV2<T0>, arg1: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        let ArbReceiptV2 {
            repay_amount : v0,
            min_profit   : v1,
            treasury     : v2,
        } = arg0;
        assert!((0x2::balance::value<T0>(&arg1) as u128) >= (v0 as u128) + (v1 as u128), 3001);
        if (0x2::balance::value<T0>(&arg1) > 0) {
            0x2::balance::send_funds<T0>(arg1, v2);
        } else {
            0x2::balance::destroy_zero<T0>(arg1);
        };
        0x2::balance::split<T0>(&mut arg1, v0)
    }

    public fun assert_profit_coin_and_settle_sip58<T0>(arg0: ArbReceiptV2<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x2::coin::from_balance<T0>(assert_profit_and_settle_sip58<T0>(arg0, 0x2::coin::into_balance<T0>(arg1)), arg2)
    }

    public fun assert_sqrt_price_at_least(arg0: u128, arg1: u128) {
        assert!(arg0 >= arg1, 3005);
    }

    public fun assert_sqrt_price_at_most(arg0: u128, arg1: u128) {
        assert!(arg0 <= arg1, 3005);
    }

    public fun assert_sqrt_price_in_band(arg0: u128, arg1: u128, arg2: u128) {
        assert!(arg0 >= arg1 && arg0 <= arg2, 3005);
    }

    public fun assert_u64_in_band(arg0: u64, arg1: u64, arg2: u64) {
        assert!(arg0 >= arg1 && arg0 <= arg2, 3005);
    }

    public fun assert_u64_spread_bps(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg0 > 0 && arg1 > arg0, 3006);
        let v0 = ((arg1 - arg0) as u128) * 10000 / (arg0 as u128);
        assert!(v0 >= (arg2 as u128), 3006);
        if (v0 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v0 as u64)
        }
    }

    public fun begin_arb_v2<T0>(arg0: u64, arg1: u64, arg2: address) : ArbReceiptV2<T0> {
        assert!(arg0 > 0, 3003);
        assert!(arg2 != @0x0, 3002);
        assert!((arg0 as u128) + (arg1 as u128) <= 18446744073709551615, 3004);
        ArbReceiptV2<T0>{
            repay_amount : arg0,
            min_profit   : arg1,
            treasury     : arg2,
        }
    }

    public fun merge3_and_settle_sip58<T0>(arg0: ArbReceiptV2<T0>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        0x2::balance::join<T0>(&mut arg1, arg2);
        0x2::balance::join<T0>(&mut arg1, arg3);
        assert_profit_and_settle_sip58<T0>(arg0, arg1)
    }

    public fun merge3_and_split_repay_sip58<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: u64, arg5: address) : 0x2::balance::Balance<T0> {
        0x2::balance::join<T0>(&mut arg0, arg1);
        0x2::balance::join<T0>(&mut arg0, arg2);
        assert_min_balance_and_split_repay<T0>(arg0, arg3, arg4, arg5)
    }

    public fun merge3_surplus_and_settle_sip58<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: address) {
        0x2::balance::join<T0>(&mut arg0, arg1);
        0x2::balance::join<T0>(&mut arg0, arg2);
        settle_surplus_sip58<T0>(arg0, arg3, arg4);
    }

    public fun merge_and_settle_sip58<T0>(arg0: ArbReceiptV2<T0>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        0x2::balance::join<T0>(&mut arg1, arg2);
        assert_profit_and_settle_sip58<T0>(arg0, arg1)
    }

    public fun merge_and_split_repay_sip58<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: u64, arg4: address) : 0x2::balance::Balance<T0> {
        0x2::balance::join<T0>(&mut arg0, arg1);
        assert_min_balance_and_split_repay<T0>(arg0, arg2, arg3, arg4)
    }

    public fun merge_surplus_and_settle_sip58<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: address) {
        0x2::balance::join<T0>(&mut arg0, arg1);
        settle_surplus_sip58<T0>(arg0, arg2, arg3);
    }

    public fun min_u64(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun mul_div_u64(arg0: u64, arg1: u64, arg2: u64) : u64 {
        assert!(arg2 > 0, 3009);
        let v0 = (arg0 as u128) * (arg1 as u128) / (arg2 as u128);
        assert!(v0 <= 18446744073709551615, 3004);
        (v0 as u64)
    }

    public fun scale_input_by_live_spread(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        assert!(arg0 >= arg1, 3006);
        if (arg4 <= arg3 || arg2 <= arg1) {
            return arg3
        };
        if (arg0 >= arg2) {
            return arg4
        };
        arg3 + ((((arg0 - arg1) as u128) * ((arg4 - arg3) as u128) / ((arg2 - arg1) as u128)) as u64)
    }

    public fun scale_lot_aligned_input(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : u64 {
        assert!(arg5 > 0, 3009);
        let v0 = (scale_input_by_live_spread(arg0, arg1, arg2, arg3, arg4) as u128) * (arg5 as u128);
        assert!(v0 <= 18446744073709551615, 3004);
        (v0 as u64)
    }

    public fun scale_u128_by_live_spread(arg0: u64, arg1: u64, arg2: u64, arg3: u128, arg4: u128) : u128 {
        assert!(arg0 >= arg1, 3006);
        if (arg4 <= arg3 || arg2 <= arg1) {
            return arg3
        };
        if (arg0 >= arg2) {
            return arg4
        };
        arg3 + ((((arg0 - arg1) as u256) * ((arg4 - arg3) as u256) / ((arg2 - arg1) as u256)) as u128)
    }

    public fun settle_surplus_sip58<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) {
        assert!(arg2 != @0x0, 3002);
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 3001);
        if (v0 > 0) {
            0x2::balance::send_funds<T0>(arg0, arg2);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public fun split_balance_3way_bps<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = if (arg1 > 0) {
            if (arg2 > 0) {
                (arg1 as u128) + (arg2 as u128) < 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3007);
        let v1 = 0x2::balance::value<T0>(arg0);
        (0x2::balance::split<T0>(arg0, (((v1 as u128) * (arg1 as u128) / 10000) as u64)), 0x2::balance::split<T0>(arg0, (((v1 as u128) * (arg2 as u128) / 10000) as u64)))
    }

    public fun split_balance_bps<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0 && arg1 < (10000 as u64), 3007);
        0x2::balance::split<T0>(arg0, (((0x2::balance::value<T0>(arg0) as u128) * (arg1 as u128) / 10000) as u64))
    }

    public fun split_coin_bps<T0>(arg0: &mut 0x2::coin::Coin<T0>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg1 > 0 && arg1 < (10000 as u64), 3007);
        0x2::coin::split<T0>(arg0, (((0x2::coin::value<T0>(arg0) as u128) * (arg1 as u128) / 10000) as u64), arg2)
    }

    public fun sub_sat_u64(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

