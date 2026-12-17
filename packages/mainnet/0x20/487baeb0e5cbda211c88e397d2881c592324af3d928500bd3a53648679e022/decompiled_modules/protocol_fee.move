module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::protocol_fee {
    public fun assert_valid_rate(arg0: u8) {
        assert!(is_valid_rate(arg0), 13835058248555888644);
    }

    public fun is_valid_rate(arg0: u8) : bool {
        arg0 == 0 || arg0 >= 4 && arg0 <= 10
    }

    public fun max_denominator() : u8 {
        10
    }

    public fun min_denominator() : u8 {
        4
    }

    public fun rate_off() : u8 {
        0
    }

    public fun share_of(arg0: u64, arg1: u8) : u64 {
        if (arg1 == 0) {
            0
        } else {
            arg0 / (arg1 as u64)
        }
    }

    // decompiled from Move bytecode v7
}

