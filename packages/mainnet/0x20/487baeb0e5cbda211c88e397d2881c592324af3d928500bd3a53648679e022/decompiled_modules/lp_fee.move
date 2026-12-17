module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::lp_fee {
    public fun fee_rate(arg0: u32) : u64 {
        if (arg0 == 1) {
            100
        } else if (arg0 == 10) {
            500
        } else if (arg0 == 60) {
            3000
        } else {
            assert!(arg0 == 200, 13835058300095954955);
            10000
        }
    }

    public fun fee_rate_denominator() : u64 {
        1000000
    }

    public fun is_supported(arg0: u32) : bool {
        if (arg0 == 1) {
            true
        } else if (arg0 == 10) {
            true
        } else if (arg0 == 60) {
            true
        } else {
            arg0 == 200
        }
    }

    public fun max_fee_rate() : u64 {
        100000
    }

    public fun supported_spacings() : vector<u32> {
        let v0 = 0x1::vector::empty<u32>();
        let v1 = &mut v0;
        0x1::vector::push_back<u32>(v1, 1);
        0x1::vector::push_back<u32>(v1, 10);
        0x1::vector::push_back<u32>(v1, 60);
        0x1::vector::push_back<u32>(v1, 200);
        v0
    }

    // decompiled from Move bytecode v7
}

