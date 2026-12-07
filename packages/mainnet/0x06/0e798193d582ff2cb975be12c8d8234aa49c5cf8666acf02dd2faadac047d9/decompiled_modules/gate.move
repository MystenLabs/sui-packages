module 0x60e798193d582ff2cb975be12c8d8234aa49c5cf8666acf02dd2faadac047d9::gate {
    public fun assert_false(arg0: bool) {
        assert!(!arg0, 105);
    }

    public fun assert_true(arg0: bool) {
        assert!(arg0, 104);
    }

    public fun assert_u128_ge(arg0: u128, arg1: u128) {
        assert!(arg0 >= arg1, 102);
    }

    public fun assert_u256_ge(arg0: u256, arg1: u256) {
        assert!(arg0 >= arg1, 103);
    }

    public fun assert_u64_ge(arg0: u64, arg1: u64) {
        assert!(arg0 >= arg1, 101);
    }

    // decompiled from Move bytecode v7
}

