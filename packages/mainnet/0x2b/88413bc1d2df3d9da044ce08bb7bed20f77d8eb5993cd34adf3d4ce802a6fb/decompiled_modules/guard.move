module 0x2b88413bc1d2df3d9da044ce08bb7bed20f77d8eb5993cd34adf3d4ce802a6fb::guard {
    public fun assert_deadline_ms(arg0: &0x2::clock::Clock, arg1: u64) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 100);
    }

    public fun assert_min_balance<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 4);
    }

    // decompiled from Move bytecode v7
}

