module 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der {
    struct Tlv has copy, drop {
        tag: u8,
        start: u64,
        body: u64,
        end: u64,
    }

    public fun length(arg0: &Tlv) : u64 {
        arg0.end - arg0.body
    }

    public fun bit(arg0: &vector<u8>, arg1: &Tlv, arg2: u64) : bool {
        expect(arg1, 3);
        let v0 = arg1.end - arg1.body;
        assert!(v0 > 0, 1);
        let v1 = (*0x1::vector::borrow<u8>(arg0, arg1.body) as u64);
        let v2 = if (v1 <= 7) {
            let v3 = v0 == 1 && v1 != 0;
            !v3
        } else {
            false
        };
        assert!(v2, 1);
        if (v1 > 0) {
            assert!(*0x1::vector::borrow<u8>(arg0, arg1.end - 1) & (((1 << (v1 as u8)) - 1) as u8) == 0, 1);
        };
        if (arg2 >= (v0 - 1) * 8 - v1) {
            return false
        };
        *0x1::vector::borrow<u8>(arg0, arg1.body + 1 + arg2 / 8) >> ((7 - arg2 % 8) as u8) & 1 == 1
    }

    public fun bit_string_bytes(arg0: &vector<u8>, arg1: &Tlv) : vector<u8> {
        expect(arg1, 3);
        assert!(arg1.end > arg1.body && *0x1::vector::borrow<u8>(arg0, arg1.body) == 0, 1);
        slice(arg0, arg1.body + 1, arg1.end)
    }

    public fun body_start(arg0: &Tlv) : u64 {
        arg0.body
    }

    public fun boolean(arg0: &vector<u8>, arg1: &Tlv) : bool {
        expect(arg1, 1);
        assert!(arg1.end - arg1.body == 1, 1);
        let v0 = *0x1::vector::borrow<u8>(arg0, arg1.body);
        assert!(v0 == 0 || v0 == 255, 1);
        v0 == 255
    }

    public fun check_oid(arg0: &vector<u8>, arg1: &Tlv) {
        expect(arg1, 6);
        assert!(arg1.end > arg1.body, 1);
        let v0 = arg1.body;
        let v1 = true;
        while (v0 < arg1.end) {
            let v2 = *0x1::vector::borrow<u8>(arg0, v0);
            let v3 = v1 && v2 == 128;
            assert!(!v3, 1);
            v1 = v2 & 128 == 0;
            v0 = v0 + 1;
        };
        assert!(v1, 1);
    }

    public fun children(arg0: &vector<u8>, arg1: &Tlv) : vector<Tlv> {
        assert!(arg1.tag & 32 != 0, 1);
        let v0 = 0x1::vector::empty<Tlv>();
        let v1 = arg1.body;
        while (v1 < arg1.end) {
            let v2 = read(arg0, v1, arg1.end);
            v1 = v2.end;
            0x1::vector::push_back<Tlv>(&mut v0, v2);
        };
        v0
    }

    public fun contents(arg0: &vector<u8>, arg1: &Tlv) : vector<u8> {
        slice(arg0, arg1.body, arg1.end)
    }

    public fun contents_are(arg0: &vector<u8>, arg1: &Tlv, arg2: &vector<u8>) : bool {
        if (arg1.end - arg1.body != 0x1::vector::length<u8>(arg2)) {
            return false
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg2)) {
            if (*0x1::vector::borrow<u8>(arg0, arg1.body + v0) != *0x1::vector::borrow<u8>(arg2, v0)) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    fun days_from_civil(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = if (arg1 <= 2) {
            arg0 - 1
        } else {
            arg0
        };
        let v1 = v0 / 400;
        let v2 = v0 - v1 * 400;
        v1 * 146097 + v2 * 365 + v2 / 4 - v2 / 100 + (153 * (arg1 + 9) % 12 + 2) / 5 + arg2 - 1 - 719468
    }

    fun days_in_month(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 2) {
            if (arg0 % 4 == 0 && arg0 % 100 != 0 || arg0 % 400 == 0) {
                29
            } else {
                28
            }
        } else {
            let v1 = if (arg1 == 4) {
                true
            } else if (arg1 == 6) {
                true
            } else if (arg1 == 9) {
                true
            } else {
                arg1 == 11
            };
            if (v1) {
                30
            } else {
                31
            }
        }
    }

    fun digits(arg0: &vector<u8>, arg1: u64, arg2: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < arg2) {
            let v2 = *0x1::vector::borrow<u8>(arg0, arg1 + v1);
            assert!(v2 >= 48 && v2 <= 57, 1);
            let v3 = v0 * 10;
            v0 = v3 + ((v2 - 48) as u64);
            v1 = v1 + 1;
        };
        v0
    }

    public fun end(arg0: &Tlv) : u64 {
        arg0.end
    }

    public fun expect(arg0: &Tlv, arg1: u8) {
        assert!(arg0.tag == arg1, 1);
    }

    public fun inside(arg0: &vector<u8>, arg1: &Tlv) : Tlv {
        let v0 = read(arg0, arg1.body, arg1.end);
        assert!(v0.end == arg1.end, 1);
        v0
    }

    public fun is_oid(arg0: &vector<u8>, arg1: &Tlv, arg2: &vector<u8>) : bool {
        check_oid(arg0, arg1);
        contents_are(arg0, arg1, arg2)
    }

    public fun one(arg0: &vector<u8>) : Tlv {
        let v0 = read(arg0, 0, 0x1::vector::length<u8>(arg0));
        assert!(v0.end == 0x1::vector::length<u8>(arg0), 1);
        v0
    }

    public fun raw(arg0: &vector<u8>, arg1: &Tlv) : vector<u8> {
        slice(arg0, arg1.start, arg1.end)
    }

    public fun read(arg0: &vector<u8>, arg1: u64, arg2: u64) : Tlv {
        assert!(arg2 <= 0x1::vector::length<u8>(arg0) && arg1 + 2 <= arg2, 1);
        let v0 = *0x1::vector::borrow<u8>(arg0, arg1);
        assert!(v0 & 31 != 31, 1);
        let v1 = *0x1::vector::borrow<u8>(arg0, arg1 + 1);
        let (v2, v3) = if (v1 < 128) {
            ((v1 as u64), 2)
        } else {
            let v4 = ((v1 & 127) as u64);
            assert!(v4 != 0 && v4 <= 4, 1);
            assert!(arg1 + 2 + v4 <= arg2, 1);
            assert!(*0x1::vector::borrow<u8>(arg0, arg1 + 2) != 0, 1);
            let v5 = 0;
            let v6 = 0;
            while (v6 < v4) {
                let v7 = v5 * 256;
                v5 = v7 + (*0x1::vector::borrow<u8>(arg0, arg1 + 2 + v6) as u64);
                v6 = v6 + 1;
            };
            assert!(v5 >= 128, 1);
            (v5, 2 + v4)
        };
        let v8 = arg1 + v3 + v2;
        assert!(v8 <= arg2, 1);
        Tlv{
            tag   : v0,
            start : arg1,
            body  : arg1 + v3,
            end   : v8,
        }
    }

    public fun slice(arg0: &vector<u8>, arg1: u64, arg2: u64) : vector<u8> {
        let v0 = b"";
        while (arg1 < arg2) {
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(arg0, arg1));
            arg1 = arg1 + 1;
        };
        v0
    }

    public fun small_integer(arg0: &vector<u8>, arg1: &Tlv) : u64 {
        let v0 = unsigned(arg0, arg1);
        assert!(0x1::vector::length<u8>(&v0) <= 6, 1);
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(&v0)) {
            let v3 = v1 * 256;
            v1 = v3 + (*0x1::vector::borrow<u8>(&v0, v2) as u64);
            v2 = v2 + 1;
        };
        v1
    }

    public fun start(arg0: &Tlv) : u64 {
        arg0.start
    }

    public fun tag(arg0: &Tlv) : u8 {
        arg0.tag
    }

    public fun tag_boolean() : u8 {
        1
    }

    public fun tag_integer() : u8 {
        2
    }

    public fun tag_octet_string() : u8 {
        4
    }

    public fun tag_sequence() : u8 {
        48
    }

    public fun tag_set() : u8 {
        49
    }

    public fun tag_utf8_string() : u8 {
        12
    }

    public fun text(arg0: &vector<u8>, arg1: &Tlv) : vector<u8> {
        let v0 = if (arg1.tag == 12) {
            true
        } else if (arg1.tag == 19) {
            true
        } else {
            arg1.tag == 22
        };
        assert!(v0, 1);
        contents(arg0, arg1)
    }

    public fun time_ms(arg0: &vector<u8>, arg1: &Tlv) : u64 {
        let v0 = arg1.end - arg1.body;
        let (v1, v2) = if (arg1.tag == 23 && v0 == 13) {
            let v3 = digits(arg0, arg1.body, 2);
            let v4 = if (v3 < 50) {
                2000 + v3
            } else {
                1900 + v3
            };
            (v4, arg1.body + 2)
        } else {
            assert!(arg1.tag == 24 && v0 == 15, 1);
            (digits(arg0, arg1.body, 4), arg1.body + 4)
        };
        assert!(*0x1::vector::borrow<u8>(arg0, arg1.end - 1) == 90, 1);
        let v5 = digits(arg0, v2, 2);
        let v6 = digits(arg0, v2 + 2, 2);
        let v7 = digits(arg0, v2 + 4, 2);
        let v8 = digits(arg0, v2 + 6, 2);
        let v9 = digits(arg0, v2 + 8, 2);
        assert!(v1 >= 1970, 1);
        let v10 = if (v5 >= 1) {
            if (v5 <= 12) {
                if (v6 >= 1) {
                    v6 <= days_in_month(v1, v5)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v10, 1);
        let v11 = if (v7 <= 23) {
            if (v8 <= 59) {
                v9 <= 59
            } else {
                false
            }
        } else {
            false
        };
        assert!(v11, 1);
        (days_from_civil(v1, v5, v6) * 86400 + v7 * 3600 + v8 * 60 + v9) * 1000
    }

    public fun unsigned(arg0: &vector<u8>, arg1: &Tlv) : vector<u8> {
        expect(arg1, 2);
        let v0 = arg1.end - arg1.body;
        assert!(v0 > 0, 1);
        let v1 = *0x1::vector::borrow<u8>(arg0, arg1.body);
        assert!(v1 & 128 == 0, 1);
        if (v0 > 1 && v1 == 0) {
            assert!(*0x1::vector::borrow<u8>(arg0, arg1.body + 1) & 128 != 0, 1);
            slice(arg0, arg1.body + 1, arg1.end)
        } else {
            slice(arg0, arg1.body, arg1.end)
        }
    }

    // decompiled from Move bytecode v7
}

