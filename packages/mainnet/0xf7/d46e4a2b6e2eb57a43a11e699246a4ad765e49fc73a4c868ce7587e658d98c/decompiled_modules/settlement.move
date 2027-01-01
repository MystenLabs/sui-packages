module 0xf7d46e4a2b6e2eb57a43a11e699246a4ad765e49fc73a4c868ce7587e658d98c::settlement {
    public fun assert_min_value<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 1);
    }

    public fun settle<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) {
        assert_min_value<T0>(&arg0, arg1);
        0x2::balance::send_funds<T0>(arg0, arg2);
    }

    // decompiled from Move bytecode v7
}

