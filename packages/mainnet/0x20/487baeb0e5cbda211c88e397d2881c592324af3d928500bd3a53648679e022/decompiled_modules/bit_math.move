module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::bit_math {
    public fun most_significant_bit(arg0: u256) : u8 {
        let v0 = arg0;
        assert!(arg0 > 0, 13835058119706673153);
        let v1 = 0;
        let v2 = v1;
        if (arg0 > 340282366920938463463374607431768211455) {
            v0 = arg0 >> 128;
            v2 = v1 + 128;
        };
        if (v0 > 18446744073709551615) {
            v0 = v0 >> 64;
            v2 = v2 + 64;
        };
        if (v0 > 4294967295) {
            v0 = v0 >> 32;
            v2 = v2 + 32;
        };
        if (v0 > 65535) {
            v0 = v0 >> 16;
            v2 = v2 + 16;
        };
        if (v0 > 255) {
            v0 = v0 >> 8;
            v2 = v2 + 8;
        };
        if (v0 > 15) {
            v0 = v0 >> 4;
            v2 = v2 + 4;
        };
        if (v0 > 3) {
            v0 = v0 >> 2;
            v2 = v2 + 2;
        };
        if (v0 > 1) {
            v2 = v2 + 1;
        };
        v2
    }

    // decompiled from Move bytecode v7
}

