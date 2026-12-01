module 0x94c86befe591140c8912f1cf70ebfbd8b74ca8c9b3b7fc596324c3e102a3862f::blake2b_personal {
    fun add2(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) + (arg1 as u128) & 18446744073709551615) as u64)
    }

    fun add3(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) + (arg1 as u128) + (arg2 as u128) & 18446744073709551615) as u64)
    }

    fun append_u64_le(arg0: &mut vector<u8>, arg1: u64) {
        0x1::vector::push_back<u8>(arg0, ((arg1 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 8 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 16 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 24 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 32 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 40 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 48 & 255) as u8));
        0x1::vector::push_back<u8>(arg0, ((arg1 >> 56 & 255) as u8));
    }

    public fun blake2b256_personal(arg0: &vector<u8>, arg1: &vector<u8>) : vector<u8> {
        let v0 = blake2b_personal_state(arg0, arg1, 16842784);
        let v1 = b"";
        let v2 = &mut v1;
        append_u64_le(v2, *0x1::vector::borrow<u64>(&v0, 0));
        let v3 = &mut v1;
        append_u64_le(v3, *0x1::vector::borrow<u64>(&v0, 1));
        let v4 = &mut v1;
        append_u64_le(v4, *0x1::vector::borrow<u64>(&v0, 2));
        let v5 = &mut v1;
        append_u64_le(v5, *0x1::vector::borrow<u64>(&v0, 3));
        v1
    }

    public fun blake2b512_personal(arg0: &vector<u8>, arg1: &vector<u8>) : vector<u8> {
        let v0 = blake2b_personal_state(arg1, arg0, 16842816);
        let v1 = b"";
        let v2 = &mut v1;
        append_u64_le(v2, *0x1::vector::borrow<u64>(&v0, 0));
        let v3 = &mut v1;
        append_u64_le(v3, *0x1::vector::borrow<u64>(&v0, 1));
        let v4 = &mut v1;
        append_u64_le(v4, *0x1::vector::borrow<u64>(&v0, 2));
        let v5 = &mut v1;
        append_u64_le(v5, *0x1::vector::borrow<u64>(&v0, 3));
        let v6 = &mut v1;
        append_u64_le(v6, *0x1::vector::borrow<u64>(&v0, 4));
        let v7 = &mut v1;
        append_u64_le(v7, *0x1::vector::borrow<u64>(&v0, 5));
        let v8 = &mut v1;
        append_u64_le(v8, *0x1::vector::borrow<u64>(&v0, 6));
        let v9 = &mut v1;
        append_u64_le(v9, *0x1::vector::borrow<u64>(&v0, 7));
        v1
    }

    fun blake2b_personal_state(arg0: &vector<u8>, arg1: &vector<u8>, arg2: u64) : vector<u64> {
        assert!(0x1::vector::length<u8>(arg1) == 16, 1);
        let v0 = 0x1::vector::empty<u64>();
        let v1 = &mut v0;
        0x1::vector::push_back<u64>(v1, 7640891576956012808 ^ arg2);
        0x1::vector::push_back<u64>(v1, 13503953896175478587);
        0x1::vector::push_back<u64>(v1, 4354685564936845355);
        0x1::vector::push_back<u64>(v1, 11912009170470909681);
        0x1::vector::push_back<u64>(v1, 5840696475078001361);
        0x1::vector::push_back<u64>(v1, 11170449401992604703);
        0x1::vector::push_back<u64>(v1, 2270897969802886507 ^ read_u64_le_slice(arg1, 0));
        0x1::vector::push_back<u64>(v1, 6620516959819538809 ^ read_u64_le_slice(arg1, 8));
        let v2 = vector[x"000102030405060708090a0b0c0d0e0f", x"0e0a0408090f0d06010c00020b070503", x"0b080c0005020f0d0a0e030607010904", x"070903010d0c0b0e0206050a04000f08", x"0900050702040a0f0e010b0c0608030d", x"020c060a000b0803040d07050f0e0109", x"0c05010f0e0d040a000706030902080b", x"0d0b070e0c01030905000f040806020a", x"060f0e090b0300080c020d0701040a05", x"0a020804070601050f0b090e030c0d00"];
        let v3 = 0x1::vector::length<u8>(arg0);
        if (v3 == 0) {
            let v4 = vector[];
            let v5 = 0;
            while (v5 < 16) {
                0x1::vector::push_back<u64>(&mut v4, 0);
                v5 = v5 + 1;
            };
            let v6 = &mut v0;
            compress(v6, &v4, 0, true, &v2);
        } else {
            let v7 = (v3 + 127) / 128;
            let v8 = 0;
            while (v8 < v7) {
                let v9 = v8 * 128;
                let v10 = v8 + 1 == v7;
                let v11 = if (v10) {
                    v3
                } else {
                    v9 + 128
                };
                let v12 = vector[];
                let v13 = 0;
                while (v13 < 16) {
                    let v14 = 0;
                    let v15 = 0;
                    while (v15 < 8) {
                        let v16 = v9 + v13 * 8 + v15;
                        if (v16 < v3) {
                            v14 = v14 | (*0x1::vector::borrow<u8>(arg0, v16) as u64) << ((v15 * 8) as u8);
                        };
                        v15 = v15 + 1;
                    };
                    0x1::vector::push_back<u64>(&mut v12, v14);
                    v13 = v13 + 1;
                };
                let v17 = &mut v0;
                compress(v17, &v12, v11, v10, &v2);
                v8 = v8 + 1;
            };
        };
        v0
    }

    fun compress(arg0: &mut vector<u64>, arg1: &vector<u64>, arg2: u64, arg3: bool, arg4: &vector<vector<u8>>) {
        let v0 = if (arg3) {
            2270897969802886507 ^ 18446744073709551615
        } else {
            2270897969802886507
        };
        let v1 = 0x1::vector::empty<u64>();
        let v2 = &mut v1;
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 0));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 1));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 2));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 3));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 4));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 5));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 6));
        0x1::vector::push_back<u64>(v2, *0x1::vector::borrow<u64>(arg0, 7));
        0x1::vector::push_back<u64>(v2, 7640891576956012808);
        0x1::vector::push_back<u64>(v2, 13503953896175478587);
        0x1::vector::push_back<u64>(v2, 4354685564936845355);
        0x1::vector::push_back<u64>(v2, 11912009170470909681);
        0x1::vector::push_back<u64>(v2, 5840696475078001361 ^ arg2);
        0x1::vector::push_back<u64>(v2, 11170449401992604703);
        0x1::vector::push_back<u64>(v2, v0);
        0x1::vector::push_back<u64>(v2, 6620516959819538809);
        let v3 = 0;
        while (v3 < 12) {
            let v4 = 0x1::vector::borrow<vector<u8>>(arg4, v3 % 10);
            let v5 = &mut v1;
            g_mix(v5, 0, 4, 8, 12, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 0) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 1) as u64)));
            let v6 = &mut v1;
            g_mix(v6, 1, 5, 9, 13, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 2) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 3) as u64)));
            let v7 = &mut v1;
            g_mix(v7, 2, 6, 10, 14, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 4) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 5) as u64)));
            let v8 = &mut v1;
            g_mix(v8, 3, 7, 11, 15, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 6) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 7) as u64)));
            let v9 = &mut v1;
            g_mix(v9, 0, 5, 10, 15, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 8) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 9) as u64)));
            let v10 = &mut v1;
            g_mix(v10, 1, 6, 11, 12, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 10) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 11) as u64)));
            let v11 = &mut v1;
            g_mix(v11, 2, 7, 8, 13, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 12) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 13) as u64)));
            let v12 = &mut v1;
            g_mix(v12, 3, 4, 9, 14, *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 14) as u64)), *0x1::vector::borrow<u64>(arg1, (*0x1::vector::borrow<u8>(v4, 15) as u64)));
            v3 = v3 + 1;
        };
        let v13 = 0;
        while (v13 < 8) {
            *0x1::vector::borrow_mut<u64>(arg0, v13) = *0x1::vector::borrow<u64>(arg0, v13) ^ *0x1::vector::borrow<u64>(&v1, v13) ^ *0x1::vector::borrow<u64>(&v1, v13 + 8);
            v13 = v13 + 1;
        };
    }

    fun g_mix(arg0: &mut vector<u64>, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = add3(*0x1::vector::borrow<u64>(arg0, arg1), *0x1::vector::borrow<u64>(arg0, arg2), arg5);
        let v1 = rotr64(*0x1::vector::borrow<u64>(arg0, arg4) ^ v0, 32);
        let v2 = add2(*0x1::vector::borrow<u64>(arg0, arg3), v1);
        let v3 = rotr64(*0x1::vector::borrow<u64>(arg0, arg2) ^ v2, 24);
        let v4 = add3(v0, v3, arg6);
        let v5 = rotr64(v1 ^ v4, 16);
        let v6 = add2(v2, v5);
        *0x1::vector::borrow_mut<u64>(arg0, arg1) = v4;
        *0x1::vector::borrow_mut<u64>(arg0, arg2) = rotr64(v3 ^ v6, 63);
        *0x1::vector::borrow_mut<u64>(arg0, arg3) = v6;
        *0x1::vector::borrow_mut<u64>(arg0, arg4) = v5;
    }

    fun read_u256_le_slice(arg0: &vector<u8>, arg1: u64) : u256 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 32) {
            v0 = v0 | (*0x1::vector::borrow<u8>(arg0, arg1 + v1) as u256) << ((v1 * 8) as u8);
            v1 = v1 + 1;
        };
        v0
    }

    fun read_u64_le_slice(arg0: &vector<u8>, arg1: u64) : u64 {
        (*0x1::vector::borrow<u8>(arg0, arg1) as u64) | (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 2) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, arg1 + 3) as u64) << 24 | (*0x1::vector::borrow<u8>(arg0, arg1 + 4) as u64) << 32 | (*0x1::vector::borrow<u8>(arg0, arg1 + 5) as u64) << 40 | (*0x1::vector::borrow<u8>(arg0, arg1 + 6) as u64) << 48 | (*0x1::vector::borrow<u8>(arg0, arg1 + 7) as u64) << 56
    }

    public fun reduce_pallas_scalar_64le(arg0: &vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(arg0) == 64, 2);
        let v0 = read_u256_le_slice(arg0, 32) % 28948022309329048855892746252171976963363056481941647379679742748393362948097;
        let v1 = 0;
        while (v1 < 256) {
            let v2 = v0 << 1;
            v0 = v2;
            if (v2 >= 28948022309329048855892746252171976963363056481941647379679742748393362948097) {
                v0 = v2 - 28948022309329048855892746252171976963363056481941647379679742748393362948097;
            };
            v1 = v1 + 1;
        };
        let v3 = v0 + read_u256_le_slice(arg0, 0) % 28948022309329048855892746252171976963363056481941647379679742748393362948097;
        v0 = v3;
        if (v3 >= 28948022309329048855892746252171976963363056481941647379679742748393362948097) {
            v0 = v3 - 28948022309329048855892746252171976963363056481941647379679742748393362948097;
        };
        let v4 = b"";
        let v5 = 0;
        while (v5 < 32) {
            0x1::vector::push_back<u8>(&mut v4, ((v0 >> ((v5 * 8) as u8) & 255) as u8));
            v5 = v5 + 1;
        };
        v4
    }

    fun rotr64(arg0: u64, arg1: u8) : u64 {
        arg0 >> arg1 | arg0 << 64 - arg1
    }

    // decompiled from Move bytecode v7
}

