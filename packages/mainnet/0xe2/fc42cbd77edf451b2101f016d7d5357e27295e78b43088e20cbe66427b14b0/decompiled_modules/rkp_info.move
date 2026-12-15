module 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::rkp_info {
    struct RkpInfo has copy, drop {
        certificates_issued: 0x1::option::Option<u64>,
        manufacturer: 0x1::option::Option<vector<u8>>,
        rkp_status: 0x1::option::Option<vector<u8>>,
    }

    public fun certificates_issued(arg0: &RkpInfo) : 0x1::option::Option<u64> {
        arg0.certificates_issued
    }

    public fun extract_extension(arg0: &vector<u8>) : 0x1::option::Option<vector<u8>> {
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::one(arg0);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v0, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v1 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v0);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1) == 3, 1);
        let v2 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 0);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v2, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v3 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v2);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v3) >= 7, 1);
        if (0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v3) == 7) {
            return 0x1::option::none<vector<u8>>()
        };
        let v4 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v3, 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v3) - 1);
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag(&v4) == 163, 1);
        let v5 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::inside(arg0, &v4);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v5, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v6 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v5);
        let v7 = x"2b06010401d67902011e";
        let v8 = 0x1::option::none<vector<u8>>();
        let v9 = 0;
        while (v9 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v6)) {
            let v10 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v6, v9);
            0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v10, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
            let v11 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v10);
            assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v11) == 2 || 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v11) == 3, 1);
            0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::check_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v11, 0));
            if (0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::contents_are(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v11, 0), &v7)) {
                assert!(0x1::option::is_none<vector<u8>>(&v8), 1);
                let v12 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v11, 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v11) - 1);
                0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v12, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_octet_string());
                v8 = 0x1::option::some<vector<u8>>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::contents(arg0, &v12));
            };
            v9 = v9 + 1;
        };
        v8
    }

    public fun from_certificate(arg0: &vector<u8>) : 0x1::option::Option<RkpInfo> {
        let v0 = extract_extension(arg0);
        if (0x1::option::is_none<vector<u8>>(&v0)) {
            return 0x1::option::none<RkpInfo>()
        };
        0x1::option::some<RkpInfo>(parse(0x1::option::borrow<vector<u8>>(&v0)))
    }

    public fun manufacturer(arg0: &RkpInfo) : &0x1::option::Option<vector<u8>> {
        &arg0.manufacturer
    }

    public fun oid_rkp_info() : vector<u8> {
        x"2b06010401d67902011e"
    }

    public fun parse(arg0: &vector<u8>) : RkpInfo {
        let (v0, _, v2, v3) = read_head(arg0, 0);
        let v4 = v3;
        assert!(v0 == 5 && v2 <= 64, 1);
        let v5 = 0x1::option::none<u64>();
        let v6 = 0x1::option::none<vector<u8>>();
        let v7 = 0x1::option::none<vector<u8>>();
        let v8 = vector[];
        let v9 = 0;
        while (v9 < v2) {
            let (v10, _, v12, _) = read_head(arg0, v4);
            let v14 = skip_item(arg0, v4, 0);
            let v15 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::slice(arg0, v4, v14);
            assert!(!0x1::vector::contains<vector<u8>>(&v8, &v15), 1);
            0x1::vector::push_back<vector<u8>>(&mut v8, v15);
            if (v10 == 0 && v12 == 1) {
                let (v16, _, v18, v19) = read_head(arg0, v14);
                assert!(v16 == 0, 1);
                v5 = 0x1::option::some<u64>(v18);
                v4 = v19;
            } else if (v10 == 0 && v12 == 3) {
                let (v20, _, v22, v23) = read_head(arg0, v14);
                assert!(v20 == 3 && v22 <= 0x1::vector::length<u8>(arg0) - v23, 1);
                v6 = 0x1::option::some<vector<u8>>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::slice(arg0, v23, v23 + v22));
                v4 = v23 + v22;
            } else if (v10 == 0 && v12 == 5) {
                let (v24, _, v26, v27) = read_head(arg0, v14);
                let v28 = v27;
                assert!(v24 == 5 && v26 <= 64, 1);
                let v29 = vector[];
                let v30 = 0;
                while (v30 < v26) {
                    let (v31, _, v33, _) = read_head(arg0, v28);
                    let v35 = skip_item(arg0, v28, 1);
                    let v36 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::slice(arg0, v28, v35);
                    assert!(!0x1::vector::contains<vector<u8>>(&v29, &v36), 1);
                    0x1::vector::push_back<vector<u8>>(&mut v29, v36);
                    if (v31 == 0 && v33 == 1) {
                        let (v37, _, v39, v40) = read_head(arg0, v35);
                        assert!(v37 == 3 && v39 <= 0x1::vector::length<u8>(arg0) - v40, 1);
                        v7 = 0x1::option::some<vector<u8>>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::slice(arg0, v40, v40 + v39));
                        v28 = v40 + v39;
                    } else {
                        v28 = skip_item(arg0, v35, 1);
                    };
                    v30 = v30 + 1;
                };
                v4 = v28;
            } else {
                v4 = skip_item(arg0, v14, 1);
            };
            v9 = v9 + 1;
        };
        assert!(v4 == 0x1::vector::length<u8>(arg0), 1);
        RkpInfo{
            certificates_issued : v5,
            manufacturer        : v6,
            rkp_status          : v7,
        }
    }

    fun read_head(arg0: &vector<u8>, arg1: u64) : (u8, u8, u64, u64) {
        assert!(arg1 < 0x1::vector::length<u8>(arg0), 1);
        let v0 = *0x1::vector::borrow<u8>(arg0, arg1);
        let v1 = v0 >> 5;
        let v2 = v0 & 31;
        let (v3, v4) = if (v2 < 24) {
            ((v2 as u64), arg1 + 1)
        } else if (v2 == 24) {
            assert!(arg1 + 2 <= 0x1::vector::length<u8>(arg0), 1);
            let v5 = (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64);
            if (v1 == 7) {
                assert!(v5 >= 32, 1);
            } else {
                assert!(v5 >= 24, 1);
            };
            (v5, arg1 + 2)
        } else if (v2 == 25) {
            assert!(arg1 + 3 <= 0x1::vector::length<u8>(arg0), 1);
            let v6 = (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 2) as u64);
            if (v1 != 7) {
                assert!(v6 >= 256, 1);
            };
            (v6, arg1 + 3)
        } else if (v2 == 26) {
            assert!(arg1 + 5 <= 0x1::vector::length<u8>(arg0), 1);
            let v7 = (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64) << 24 | (*0x1::vector::borrow<u8>(arg0, arg1 + 2) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, arg1 + 3) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 4) as u64);
            if (v1 != 7) {
                assert!(v7 >= 65536, 1);
            };
            (v7, arg1 + 5)
        } else {
            assert!(v2 == 27, 1);
            assert!(arg1 + 9 <= 0x1::vector::length<u8>(arg0), 1);
            let v8 = (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64) << 56 | (*0x1::vector::borrow<u8>(arg0, arg1 + 2) as u64) << 48 | (*0x1::vector::borrow<u8>(arg0, arg1 + 3) as u64) << 40 | (*0x1::vector::borrow<u8>(arg0, arg1 + 4) as u64) << 32 | (*0x1::vector::borrow<u8>(arg0, arg1 + 5) as u64) << 24 | (*0x1::vector::borrow<u8>(arg0, arg1 + 6) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, arg1 + 7) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 8) as u64);
            if (v1 != 7) {
                assert!(v8 >= 4294967296, 1);
            };
            (v8, arg1 + 9)
        };
        (v1, v2, v3, v4)
    }

    public fun rkp_status(arg0: &RkpInfo) : &0x1::option::Option<vector<u8>> {
        &arg0.rkp_status
    }

    fun skip_item(arg0: &vector<u8>, arg1: u64, arg2: u64) : u64 {
        assert!(arg2 < 8, 1);
        let (v0, _, v2, v3) = read_head(arg0, arg1);
        let v4 = v3;
        let v5 = if (v0 == 0) {
            true
        } else if (v0 == 1) {
            true
        } else {
            v0 == 7
        };
        if (v5) {
            v3
        } else if (v0 == 2 || v0 == 3) {
            assert!(v2 <= 0x1::vector::length<u8>(arg0) - v3, 1);
            v3 + v2
        } else if (v0 == 4) {
            assert!(v2 <= 64, 1);
            let v7 = 0;
            while (v7 < v2) {
                v4 = skip_item(arg0, v4, arg2 + 1);
                v7 = v7 + 1;
            };
            v4
        } else if (v0 == 5) {
            assert!(v2 <= 64, 1);
            let v8 = vector[];
            let v9 = 0;
            while (v9 < v2) {
                let v10 = skip_item(arg0, v4, arg2 + 1);
                let v11 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::slice(arg0, v4, v10);
                assert!(!0x1::vector::contains<vector<u8>>(&v8, &v11), 1);
                0x1::vector::push_back<vector<u8>>(&mut v8, v11);
                v4 = skip_item(arg0, v10, arg2 + 1);
                v9 = v9 + 1;
            };
            v4
        } else {
            skip_item(arg0, v3, arg2 + 1)
        }
    }

    // decompiled from Move bytecode v7
}

