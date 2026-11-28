module 0xdce42b3d8620013682fe629c30d4294a7386d36dde418120946ed8ddaf5e2aa5::router_guard {
    public fun assert_min_coin<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(arg0) >= arg1, 1001);
    }

    public fun settle_self_profit<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: address) {
        assert!(0x2::coin::value<T0>(&arg0) >= arg1, 1002);
        0x2::balance::send_funds<T0>(0x2::coin::into_balance<T0>(arg0), arg2);
    }

    public fun split_repay_and_settle_balance<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: address) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::coin::into_balance<T0>(arg0);
        assert!(0x2::balance::value<T0>(&v0) >= arg1 + arg2, 1003);
        if (0x2::balance::value<T0>(&v0) > 0) {
            0x2::balance::send_funds<T0>(v0, arg3);
        } else {
            0x2::balance::destroy_zero<T0>(v0);
        };
        0x2::balance::split<T0>(&mut v0, arg1)
    }

    public fun split_repay_and_settle_coin<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: u64, arg3: address, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let v0 = 0x2::coin::into_balance<T0>(arg0);
        assert!(0x2::balance::value<T0>(&v0) >= arg1 + arg2, 1003);
        if (0x2::balance::value<T0>(&v0) > 0) {
            0x2::balance::send_funds<T0>(v0, arg3);
        } else {
            0x2::balance::destroy_zero<T0>(v0);
        };
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v0, arg1), arg4)
    }

    public fun sweep_or_destroy_zero<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address) {
        if (0x2::coin::value<T0>(&arg0) > 0) {
            0x2::balance::send_funds<T0>(0x2::coin::into_balance<T0>(arg0), arg1);
        } else {
            0x2::coin::destroy_zero<T0>(arg0);
        };
    }

    // decompiled from Move bytecode v7
}

