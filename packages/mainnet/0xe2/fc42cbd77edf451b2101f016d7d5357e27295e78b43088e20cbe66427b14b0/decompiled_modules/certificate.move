module 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::certificate {
    struct Certificate has copy, drop {
        tbs: vector<u8>,
        sha384: bool,
        signature: vector<u8>,
        serial: vector<u8>,
        issuer: vector<u8>,
        subject: vector<u8>,
        organizations: vector<vector<u8>>,
        not_before_ms: u64,
        not_after_ms: u64,
        p256: bool,
        point: vector<u8>,
        ca: bool,
        path_len: 0x1::option::Option<u64>,
        key_cert_sign: bool,
        avf: 0x1::option::Option<vector<u8>>,
    }

    public fun avf(arg0: &Certificate) : &0x1::option::Option<vector<u8>> {
        &arg0.avf
    }

    fun basic_constraints(arg0: &vector<u8>, arg1: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv) : (bool, 0x1::option::Option<u64>) {
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::inside(arg0, arg1);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v0, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v1 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v0);
        let v2 = 0;
        let v3 = v2;
        let v4 = false;
        let v5 = 0x1::option::none<u64>();
        if (v2 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1) && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, v2)) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_boolean()) {
            let v6 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::boolean(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, v2));
            v4 = v6;
            assert!(v6, 1);
            v3 = v2 + 1;
        };
        if (v3 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1) && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, v3)) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_integer()) {
            v5 = 0x1::option::some<u64>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::small_integer(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, v3)));
            v3 = v3 + 1;
        };
        assert!(v3 == 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1), 1);
        (v4, v5)
    }

    public fun ca(arg0: &Certificate) : bool {
        arg0.ca
    }

    public fun issuer(arg0: &Certificate) : &vector<u8> {
        &arg0.issuer
    }

    public fun key_cert_sign(arg0: &Certificate) : bool {
        arg0.key_cert_sign
    }

    public fun not_after_ms(arg0: &Certificate) : u64 {
        arg0.not_after_ms
    }

    public fun not_before_ms(arg0: &Certificate) : u64 {
        arg0.not_before_ms
    }

    fun organizations(arg0: &vector<u8>, arg1: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv) : vector<vector<u8>> {
        let v0 = vector[];
        let v1 = x"55040a";
        let v2 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v2)) {
            0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v2, v3), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_set());
            let v4 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v2, v3));
            let v5 = 0;
            while (v5 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4)) {
                0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v5), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
                let v6 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v5));
                assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v6) == 2, 1);
                0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::check_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v6, 0));
                if (0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::contents_are(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v6, 0), &v1)) {
                    0x1::vector::push_back<vector<u8>>(&mut v0, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::text(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v6, 1)));
                };
                v5 = v5 + 1;
            };
            v3 = v3 + 1;
        };
        v0
    }

    public fun organizations_of(arg0: &Certificate) : &vector<vector<u8>> {
        &arg0.organizations
    }

    public fun p256(arg0: &Certificate) : bool {
        arg0.p256
    }

    public fun parse(arg0: &vector<u8>) : Certificate {
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::one(arg0);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v0, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v1 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v0);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1) == 3, 1);
        let v2 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 0);
        let v3 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 1);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v2, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v4 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v2);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4) >= 7 && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, 0)) == 160, 1);
        let v5 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::inside(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, 0));
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::small_integer(arg0, &v5) == 2, 1);
        let v6 = 0 + 1;
        let v7 = v6 + 1;
        let v8 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v7);
        let v9 = v7 + 1;
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v8, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::raw(arg0, &v8) == 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::raw(arg0, &v3), 1);
        let v10 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v9);
        let v11 = v9 + 1;
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v10, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v12 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v11);
        let v13 = v11 + 1;
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v12, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v14 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v12);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v14) == 2, 1);
        let v15 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v13);
        let v16 = v13 + 1;
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v15, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let (v17, v18) = public_key(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v16));
        let v19 = v16 + 1;
        let v20 = false;
        let v21 = 0x1::option::none<u64>();
        let v22 = true;
        let v23 = 0x1::option::none<vector<u8>>();
        if (v19 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4)) {
            assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v19)) == 163 && v19 == 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4) - 1, 1);
            let v24 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::inside(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v19));
            0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v24, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
            let v25 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v24);
            assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v25) > 0, 1);
            let v26 = vector[];
            let v27 = 0;
            while (v27 < 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v25)) {
                let v28 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v25, v27);
                0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v28, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
                let v29 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, &v28);
                assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29) == 2 || 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29) == 3, 1);
                0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::check_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29, 0));
                let v30 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::contents(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29, 0));
                assert!(!0x1::vector::contains<vector<u8>>(&v26, &v30), 1);
                0x1::vector::push_back<vector<u8>>(&mut v26, v30);
                if (0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29) == 3) {
                    assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::boolean(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29, 1)), 1);
                    let v31 = if (v30 == x"551d13") {
                        true
                    } else if (v30 == x"551d0f") {
                        true
                    } else if (v30 == x"2b06010401d67902011d01") {
                        true
                    } else {
                        v30 == x"2b06010401d67902011e"
                    };
                    assert!(v31, 1);
                };
                let v32 = *0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29, 0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v29) - 1);
                0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(&v32, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_octet_string());
                if (v30 == x"551d13") {
                    let (v33, v34) = basic_constraints(arg0, &v32);
                    v20 = v33;
                    v21 = v34;
                } else if (v30 == x"551d0f") {
                    let v35 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::inside(arg0, &v32);
                    v22 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::bit(arg0, &v35, 5);
                } else if (v30 == x"2b06010401d67902011d01") {
                    v23 = 0x1::option::some<vector<u8>>(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::contents(arg0, &v32));
                };
                v27 = v27 + 1;
            };
        };
        Certificate{
            tbs           : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::raw(arg0, &v2),
            sha384        : signature_algorithm(arg0, &v3),
            signature     : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::bit_string_bytes(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 2)),
            serial        : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::unsigned(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v4, v6)),
            issuer        : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::raw(arg0, &v10),
            subject       : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::raw(arg0, &v15),
            organizations : organizations(arg0, &v15),
            not_before_ms : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::time_ms(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v14, 0)),
            not_after_ms  : 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::time_ms(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v14, 1)),
            p256          : v17,
            point         : v18,
            ca            : v20,
            path_len      : v21,
            key_cert_sign : v22,
            avf           : v23,
        }
    }

    public fun path_len(arg0: &Certificate) : 0x1::option::Option<u64> {
        arg0.path_len
    }

    public fun point(arg0: &Certificate) : &vector<u8> {
        &arg0.point
    }

    fun public_key(arg0: &vector<u8>, arg1: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv) : (bool, vector<u8>) {
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(arg1, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, arg1);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0) == 2, 1);
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0, 0), 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v1 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0, 0));
        let v2 = x"2a8648ce3d0201";
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1) == 2 && 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::is_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 0), &v2), 1);
        let v3 = x"2a8648ce3d030107";
        let v4 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::is_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 1), &v3);
        let v5 = x"2b81040022";
        assert!(v4 || 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::is_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v1, 1), &v5), 1);
        (v4, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::bit_string_bytes(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0, 1)))
    }

    public fun serial(arg0: &Certificate) : &vector<u8> {
        &arg0.serial
    }

    public fun sha384(arg0: &Certificate) : bool {
        arg0.sha384
    }

    public fun signature(arg0: &Certificate) : &vector<u8> {
        &arg0.signature
    }

    fun signature_algorithm(arg0: &vector<u8>, arg1: &0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv) : bool {
        0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::expect(arg1, 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::tag_sequence());
        let v0 = 0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::children(arg0, arg1);
        assert!(0x1::vector::length<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0) == 1, 1);
        let v1 = x"2a8648ce3d040303";
        if (0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::is_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0, 0), &v1)) {
            return true
        };
        let v2 = x"2a8648ce3d040302";
        assert!(0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::is_oid(arg0, 0x1::vector::borrow<0xe2fc42cbd77edf451b2101f016d7d5357e27295e78b43088e20cbe66427b14b0::der::Tlv>(&v0, 0), &v2), 1);
        false
    }

    public fun subject(arg0: &Certificate) : &vector<u8> {
        &arg0.subject
    }

    public fun tbs(arg0: &Certificate) : &vector<u8> {
        &arg0.tbs
    }

    // decompiled from Move bytecode v7
}

