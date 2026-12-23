module 0x40bc6171601db65de22545f4f2d71be61e04dc8312631b646c2d577bf3b95e15::liq_guard {
    public fun assert_fluid_tick_liquidatable(arg0: u32, arg1: bool, arg2: u32, arg3: bool) {
        assert!(fluid_tick_gt(arg0, arg1, arg2, arg3), 101);
    }

    public fun assert_min_profit_balance<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 103);
    }

    public fun assert_min_profit_coin<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(arg0) >= arg1, 103);
    }

    public fun assert_navi_unhealthy(arg0: u256, arg1: bool) {
        if (arg1) {
            assert!(arg0 > 0, 104);
        };
        assert!(arg0 < 1000000000000000000000000000, 102);
    }

    public fun fluid_tick_gt(arg0: u32, arg1: bool, arg2: u32, arg3: bool) : bool {
        let v0 = arg1 && arg0 > 0;
        let v1 = arg3 && arg2 > 0;
        v0 != v1 && !v0 || v0 && arg0 < arg2 || arg0 > arg2
    }

    public fun settle_profit_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 103);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg3), arg2);
        };
    }

    // decompiled from Move bytecode v7
}

