module 0x85fa6c52b06385d61259fac4030971f182620d1db635c6792d6d271613c24f05::rate {
    public fun of(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg2 == 0) {
            return 0
        };
        let v0 = (arg0 as u128) * (arg1 as u128) / (arg2 as u128);
        if (v0 > 18446744073709551615) {
            0
        } else {
            (v0 as u64)
        }
    }

    public fun wide(arg0: u64) : u128 {
        (arg0 as u128)
    }

    // decompiled from Move bytecode v7
}

