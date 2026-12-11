module 0x4052eaa0f92e894e84787ffea0cf74d881c3159f3527127780d2447a22baf688::race {
    fun age(arg0: u64, arg1: u64) : u64 {
        if (arg0 >= arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        }
    }

    public fun guard(arg0: &0x2::clock::Clock, arg1: u64, arg2: u256, arg3: u256, arg4: u256, arg5: u256) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 101);
        assert!(arg3 > 0 && arg2 >= arg3, 102);
        assert!(arg5 > 0 && arg4 >= arg5, 103);
    }

    public fun min_value(arg0: u256, arg1: u256) : u256 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun refresh(arg0: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::state::State, arg1: &0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::state::State, arg2: &mut 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::get_stale_price_threshold_secs(arg0);
        let v1 = 0x2::clock::timestamp_ms(arg6) / 1000;
        let v2 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::get_price_unsafe(arg2);
        let v3 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_timestamp(&v2);
        if (v3 < arg3 || age(v1, v3) >= v0) {
            0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::hot_potato_vector::destroy<0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfo>(0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::update_single_price_feed(arg0, 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::create_authenticated_price_infos_using_accumulator(arg0, arg5, 0x99de5c967d8206ef4b75c0afab3df2a59eb02b05c282821db803831008ac25b4::vaa::parse_and_verify(arg1, arg4, arg6), arg6), arg2, 0x2::coin::zero<0x2::sui::SUI>(arg7), arg6));
        };
        let v4 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::pyth::get_price_unsafe(arg2);
        let v5 = 0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price::get_timestamp(&v4);
        assert!(v5 >= arg3 && age(v1, v5) < v0, 121);
    }

    public fun repay(arg0: u256, arg1: u8, arg2: u64, arg3: u64, arg4: u64) : u64 {
        assert!(arg3 > 0 && arg3 <= 10000, 132);
        let v0 = arg0;
        let v1 = 9;
        while (v1 > arg1) {
            v0 = v0 / 10;
            v1 = v1 - 1;
        };
        let v2 = ((arg2 as u256) * 10000 + (arg3 as u256) - 1) / (arg3 as u256);
        while (v1 < arg1 && v0 < v2) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        let v3 = min_value(min_value(v0, v2) * (arg3 as u256) / 10000, (arg2 as u256));
        assert!(arg4 > 0 && v3 >= (arg4 as u256), 133);
        (v3 as u64)
    }

    public fun require_unhealthy(arg0: u256) {
        assert!(arg0 < 1000000000000000000000000000, 104);
    }

    // decompiled from Move bytecode v7
}

