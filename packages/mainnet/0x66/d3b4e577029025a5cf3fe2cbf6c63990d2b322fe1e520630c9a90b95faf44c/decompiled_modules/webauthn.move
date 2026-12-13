module 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::webauthn {
    public fun base64url(arg0: &vector<u8>) : vector<u8> {
        let v0 = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_";
        let v1 = 0x1::vector::length<u8>(arg0);
        let v2 = b"";
        let v3 = 0;
        while (v3 + 3 <= v1) {
            let v4 = (*0x1::vector::borrow<u8>(arg0, v3) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, v3 + 1) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, v3 + 2) as u64);
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v4 >> 18 & 63));
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v4 >> 12 & 63));
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v4 >> 6 & 63));
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v4 & 63));
            v3 = v3 + 3;
        };
        let v5 = v1 - v3;
        if (v5 == 1) {
            let v6 = (*0x1::vector::borrow<u8>(arg0, v3) as u64) << 16;
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v6 >> 18 & 63));
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v6 >> 12 & 63));
        } else if (v5 == 2) {
            let v7 = (*0x1::vector::borrow<u8>(arg0, v3) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, v3 + 1) as u64) << 8;
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v7 >> 18 & 63));
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v7 >> 12 & 63));
            0x1::vector::push_back<u8>(&mut v2, *0x1::vector::borrow<u8>(&v0, v7 >> 6 & 63));
        };
        v2
    }

    fun check_assertion(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) == 33 && (*0x1::vector::borrow<u8>(arg0, 0) == 2 || *0x1::vector::borrow<u8>(arg0, 0) == 3), 1);
        assert!(0x1::vector::length<u8>(arg1) >= 37, 2);
        let v0 = *0x1::vector::borrow<u8>(arg1, 32);
        assert!(v0 & 1 != 0, 3);
        assert!(v0 & 4 != 0, 4);
        let v1 = client_data_prefix(arg4);
        assert!(starts_with(arg2, &v1), 5);
        assert!(0x1::vector::length<u8>(arg3) == 64, 6);
        let v2 = *arg1;
        0x1::vector::append<u8>(&mut v2, 0x1::hash::sha2_256(*arg2));
        assert!(0x2::ecdsa_r1::secp256r1_verify(arg3, arg0, &v2, 1), 6);
    }

    fun check_site(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<vector<u8>>, arg4: &vector<vector<u8>>) {
        assert!(0x1::vector::length<u8>(arg0) >= 37, 2);
        let v0 = client_data_prefix(arg2);
        assert!(starts_with(arg1, &v0), 5);
        let v1 = b",\"origin\":\"";
        let v2 = 0x1::vector::length<u8>(&v0);
        assert!(matches_at(arg1, v2, &v1), 7);
        let v3 = v2 + 0x1::vector::length<u8>(&v1);
        let v4 = 0x1::vector::length<vector<u8>>(arg3);
        assert!(0x1::vector::length<vector<u8>>(arg4) == v4, 9);
        let v5 = v4;
        let v6 = 0;
        while (v6 < v4) {
            let v7 = 0x1::vector::borrow<vector<u8>>(arg3, v6);
            let v8 = v3 + 0x1::vector::length<u8>(v7);
            let v9 = if (v8 + 1 < 0x1::vector::length<u8>(arg1)) {
                if (matches_at(arg1, v3, v7)) {
                    if (*0x1::vector::borrow<u8>(arg1, v8) == 34) {
                        *0x1::vector::borrow<u8>(arg1, v8 + 1) == 44 || *0x1::vector::borrow<u8>(arg1, v8 + 1) == 125
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (v9) {
                v5 = v6;
                break
            };
            v6 = v6 + 1;
        };
        assert!(v5 < v4, 7);
        let v10 = b"\"crossOrigin\":true";
        assert!(!contains(arg1, &v10), 8);
        let v11 = 0x1::vector::borrow<vector<u8>>(arg4, v5);
        assert!(0x1::vector::length<u8>(v11) == 32, 9);
        let v12 = 0;
        while (v12 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg0, v12) == *0x1::vector::borrow<u8>(v11, v12), 9);
            v12 = v12 + 1;
        };
    }

    fun client_data_prefix(arg0: &vector<u8>) : vector<u8> {
        let v0 = b"{\"type\":\"webauthn.get\",\"challenge\":\"";
        0x1::vector::append<u8>(&mut v0, base64url(arg0));
        0x1::vector::push_back<u8>(&mut v0, 34);
        v0
    }

    fun contains(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg1);
        if (0x1::vector::length<u8>(arg0) < v0) {
            return false
        };
        let v1 = 0;
        while (v1 + v0 <= 0x1::vector::length<u8>(arg0)) {
            if (matches_at(arg0, v1, arg1)) {
                return true
            };
            v1 = v1 + 1;
        };
        false
    }

    fun matches_at(arg0: &vector<u8>, arg1: u64, arg2: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg2);
        if (0x1::vector::length<u8>(arg0) < arg1 + v0) {
            return false
        };
        let v1 = 0;
        while (v1 < v0) {
            if (*0x1::vector::borrow<u8>(arg0, arg1 + v1) != *0x1::vector::borrow<u8>(arg2, v1)) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    public fun passkey_address(arg0: &vector<u8>) : address {
        let v0 = b"reef-passkey:v1";
        0x1::vector::append<u8>(&mut v0, *arg0);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    public fun scoped_passkey_address(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>) : address {
        let v0 = b"reef-scoped-passkey:v1";
        0x1::vector::append<u8>(&mut v0, 0x1::hash::sha2_256(*arg0));
        0x1::vector::append<u8>(&mut v0, 0x1::hash::sha2_256(*arg1));
        0x1::vector::append<u8>(&mut v0, *arg2);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    fun starts_with(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        matches_at(arg0, 0, arg1)
    }

    public(friend) fun verify(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>) : address {
        check_assertion(arg0, arg1, arg2, arg3, arg4);
        passkey_address(arg0)
    }

    public(friend) fun verify_for_site(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>, arg5: bool, arg6: &vector<vector<u8>>, arg7: &vector<vector<u8>>) : address {
        if (!arg5) {
            check_site(arg1, arg2, arg4, arg6, arg7);
        };
        verify(arg0, arg1, arg2, arg3, arg4)
    }

    public(friend) fun verify_scoped(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>, arg5: &vector<u8>, arg6: &vector<u8>) : address {
        let v0 = 0x1::vector::empty<vector<u8>>();
        0x1::vector::push_back<vector<u8>>(&mut v0, *arg5);
        let v1 = 0x1::vector::empty<vector<u8>>();
        0x1::vector::push_back<vector<u8>>(&mut v1, 0x1::hash::sha2_256(*arg6));
        check_site(arg1, arg2, arg4, &v0, &v1);
        check_assertion(arg0, arg1, arg2, arg3, arg4);
        scoped_passkey_address(arg5, arg6, arg0)
    }

    // decompiled from Move bytecode v7
}

