module 0x2b88413bc1d2df3d9da044ce08bb7bed20f77d8eb5993cd34adf3d4ce802a6fb::liquidator {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public fun assert_deadline_ms(arg0: &0x2::clock::Clock, arg1: u64) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 100);
    }

    public fun assert_debt_intact(arg0: &AdminCap, arg1: u256, arg2: u256) {
        assert!(arg1 >= arg2 * 99 / 100, 101);
    }

    public fun extract_repay_or_abort<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T0>(arg0) >= arg1 + arg2, 20);
        0x2::balance::split<T0>(arg0, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun needs_pyth_update(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) : bool {
        if (arg0 == arg2 && arg1 * 1000 + arg3 >= 0x2::clock::timestamp_ms(arg4)) {
            return false
        };
        true
    }

    public fun sweep_profit<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    // decompiled from Move bytecode v7
}

