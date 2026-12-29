module 0xa2007b52d96ee3bae752f3b3fb3125ea11c221953a55b8fdc3e9e4dd44d93574::pnau {
    public fun extract_vaa(arg0: &vector<u8>) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(arg0);
        assert!(v0 >= 7, 304);
        let v1 = if (*0x1::vector::borrow<u8>(arg0, 0) == 80) {
            if (*0x1::vector::borrow<u8>(arg0, 1) == 78) {
                if (*0x1::vector::borrow<u8>(arg0, 2) == 65) {
                    *0x1::vector::borrow<u8>(arg0, 3) == 85
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 301);
        assert!(*0x1::vector::borrow<u8>(arg0, 4) == 1, 302);
        let v2 = (*0x1::vector::borrow<u8>(arg0, 6) as u64);
        assert!(v0 - 7 >= v2, 304);
        let v3 = 7 + v2;
        assert!(v0 - v3 >= 3, 304);
        assert!(*0x1::vector::borrow<u8>(arg0, v3) == 0, 303);
        let v4 = v3 + 1;
        let v5 = (*0x1::vector::borrow<u8>(arg0, v4) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, v4 + 1) as u64);
        let v6 = v4 + 2;
        assert!(v0 - v6 >= v5, 304);
        let v7 = b"";
        let v8 = &mut v7;
        push_slice(v8, arg0, v6, v6 + v5);
        v7
    }

    public fun popcount(arg0: u64) : u64 {
        let v0 = 0;
        while (arg0 != 0) {
            let v1 = arg0 - 1;
            arg0 = arg0 & v1;
            v0 = v0 + 1;
        };
        v0
    }

    fun push_slice(arg0: &mut vector<u8>, arg1: &vector<u8>, arg2: u64, arg3: u64) {
        while (arg2 < arg3) {
            0x1::vector::push_back<u8>(arg0, *0x1::vector::borrow<u8>(arg1, arg2));
            arg2 = arg2 + 1;
        };
    }

    public fun slice_pnau(arg0: vector<u8>, arg1: u64) : vector<u8> {
        let v0 = 0x1::vector::length<u8>(&arg0);
        assert!(v0 >= 7, 304);
        let v1 = if (*0x1::vector::borrow<u8>(&arg0, 0) == 80) {
            if (*0x1::vector::borrow<u8>(&arg0, 1) == 78) {
                if (*0x1::vector::borrow<u8>(&arg0, 2) == 65) {
                    *0x1::vector::borrow<u8>(&arg0, 3) == 85
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 301);
        assert!(*0x1::vector::borrow<u8>(&arg0, 4) == 1, 302);
        let v2 = (*0x1::vector::borrow<u8>(&arg0, 6) as u64);
        assert!(v0 - 7 >= v2, 304);
        let v3 = 7 + v2;
        assert!(v0 - v3 >= 3, 304);
        assert!(*0x1::vector::borrow<u8>(&arg0, v3) == 0, 303);
        let v4 = v3 + 1;
        let v5 = (*0x1::vector::borrow<u8>(&arg0, v4) as u64) << 8 | (*0x1::vector::borrow<u8>(&arg0, v4 + 1) as u64);
        let v6 = v4 + 2;
        assert!(v0 - v6 >= v5, 304);
        let v7 = v6 + v5;
        assert!(v0 - v7 >= 1, 304);
        let v8 = (*0x1::vector::borrow<u8>(&arg0, v7) as u64);
        let v9 = v7 + 1;
        if (v8 < 64) {
            assert!(arg1 >> (v8 as u8) == 0, 306);
        };
        let v10 = popcount(arg1);
        assert!(v10 <= 255, 306);
        let v11 = v10 == v8;
        let v12 = b"";
        if (!v11) {
            let v13 = &mut v12;
            push_slice(v13, &arg0, 0, v7);
            0x1::vector::push_back<u8>(&mut v12, (v10 as u8));
        };
        let v14 = 0;
        while (v14 < v8) {
            let v15 = v9;
            assert!(v0 - v9 >= 2, 304);
            let v16 = (*0x1::vector::borrow<u8>(&arg0, v9) as u64) << 8 | (*0x1::vector::borrow<u8>(&arg0, v9 + 1) as u64);
            let v17 = v9 + 2;
            assert!(v0 - v17 >= v16, 304);
            let v18 = v17 + v16;
            assert!(v0 - v18 >= 1, 304);
            let v19 = v18 + 1;
            let v20 = (*0x1::vector::borrow<u8>(&arg0, v18) as u64) * 20;
            assert!(v0 - v19 >= v20, 304);
            let v21 = v19 + v20;
            v9 = v21;
            let v22 = if (!v11) {
                if (v14 < 64) {
                    arg1 >> (v14 as u8) & 1 == 1
                } else {
                    false
                }
            } else {
                false
            };
            if (v22) {
                let v23 = &mut v12;
                push_slice(v23, &arg0, v15, v21);
            };
            v14 = v14 + 1;
        };
        assert!(v9 == v0, 305);
        if (v11) {
            arg0
        } else {
            v12
        }
    }

    // decompiled from Move bytecode v7
}

