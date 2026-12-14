module 0x6193f202acc9323b05a31cc5bb3ea03a68007c2a36dd5747ae632850a2d04d1c::depth {
    public(friend) fun check(arg0: u128, arg1: u64, arg2: u64) {
        let v0 = if (arg0 > 0) {
            if (arg1 >= 100000000000) {
                arg2 <= arg1 / 20
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
    }

    // decompiled from Move bytecode v7
}

