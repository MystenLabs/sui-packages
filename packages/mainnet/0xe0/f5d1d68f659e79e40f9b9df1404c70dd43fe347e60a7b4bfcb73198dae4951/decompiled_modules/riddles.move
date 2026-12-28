module 0xe0f5d1d68f659e79e40f9b9df1404c70dd43fe347e60a7b4bfcb73198dae4951::riddles {
    public(friend) fun accepts(arg0: u64, arg1: u8, arg2: &vector<u8>) : bool {
        arg1 == 1 && beam(arg0, arg2) || arg1 == 2 && aqueduct(arg0, arg2) || arg1 == 3 && sky(arg0, arg2) || arg1 == 4 && lanterns(arg0, arg2) || arg1 == 5 && tides(arg0, arg2) || arg1 == 6 && scales(arg0, arg2) || arg1 == 7 && serpent(arg0, arg2) || arg1 == 8 && spire(arg0, arg2) || arg1 == 9 && eye(arg0, arg2) || arg1 == 10 && eclipse(arg0, arg2) || arg1 == 11 && twins(arg0, arg2) || arg1 == 12 && infinite(arg0, arg2)
    }

    fun aligned(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 3) {
            return false
        };
        let v0 = 0;
        let v1 = 0;
        while (v1 < 3) {
            let v2 = *0x1::vector::borrow<u8>(arg1, v1);
            if (v2 >= 6) {
                return false
            };
            let v3 = (v0 + v2) % 6;
            v0 = v3;
            if ((1 + (((arg0 % 5 + v1 * 2) % 5) as u8) + v3) % 6 != 0) {
                return false
            };
            arg0 = arg0 / 5;
            v1 = v1 + 1;
        };
        true
    }

    fun aqueduct(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 16) {
            return false
        };
        let v0 = b"";
        let v1 = 0;
        while (v1 < 16) {
            0x1::vector::push_back<u8>(&mut v0, 0);
            v1 = v1 + 1;
        };
        let v2 = 1;
        while (v2 < 16) {
            let v3 = v2 % 4 != 0 && (v2 < 4 || arg0 % 2 == 0);
            let v4 = if (v3) {
                v2 - 1
            } else {
                v2 - 4
            };
            let v5 = if (v3) {
                8
            } else {
                1
            };
            *0x1::vector::borrow_mut<u8>(&mut v0, v2) = *0x1::vector::borrow<u8>(&v0, v2) | v5;
            let v6 = if (v3) {
                2
            } else {
                4
            };
            *0x1::vector::borrow_mut<u8>(&mut v0, v4) = *0x1::vector::borrow<u8>(&v0, v4) | v6;
            arg0 = arg0 / 2;
            v2 = v2 + 1;
        };
        v2 = 0;
        while (v2 < 16) {
            let v7 = 0;
            let v8 = *0x1::vector::borrow<u8>(&v0, v2);
            while (v8 != *0x1::vector::borrow<u8>(arg1, v2)) {
                if (v7 == 3) {
                    return false
                };
                let v9 = v8 << 1 & 15;
                let v10 = v8 >> 3;
                v8 = v9 | v10;
                v7 = v7 + 1;
            };
            v2 = v2 + 1;
        };
        let v11 = x"00";
        let v12 = 1;
        v2 = 0;
        while (v2 < 0x1::vector::length<u8>(&v11)) {
            let v13 = *0x1::vector::borrow<u8>(&v11, v2);
            let v14 = 0;
            while (v14 < 4) {
                if (*0x1::vector::borrow<u8>(arg1, (v13 as u64)) & 1 << v14 != 0) {
                    let v15 = if (v14 == 0 && v13 < 4) {
                        true
                    } else if (v14 == 1 && v13 % 4 == 3) {
                        true
                    } else if (v14 == 2 && v13 >= 12) {
                        true
                    } else {
                        v14 == 3 && v13 % 4 == 0
                    };
                    if (v15) {
                        return false
                    };
                    let v16 = if (v14 == 0) {
                        v13 - 4
                    } else if (v14 == 1) {
                        v13 + 1
                    } else if (v14 == 2) {
                        v13 + 4
                    } else {
                        v13 - 1
                    };
                    if (*0x1::vector::borrow<u8>(arg1, (v16 as u64)) & 1 << (v14 + 2) % 4 == 0) {
                        return false
                    };
                    let v17 = 1 << v16;
                    if (v12 & v17 == 0) {
                        v12 = v12 | v17;
                        0x1::vector::push_back<u8>(&mut v11, v16);
                    };
                };
                v14 = v14 + 1;
            };
            v2 = v2 + 1;
        };
        0x1::vector::length<u8>(&v11) == 16
    }

    fun beam(arg0: u64, arg1: &vector<u8>) : bool {
        let v0 = vector[15, 14, 7, 152, 1, 101, 133, 38, 26, 86, 188, 351, 28, 57, 198, 310, 14, 17, 77, 111, 12, 70, 154, 346, 10, 55, 224, 462, 21, 73, 250, 224];
        let v1 = arg0 % 0x1::vector::length<u16>(&v0);
        if (0x1::vector::length<u8>(arg1) != 6 + v1 % 4) {
            return false
        };
        let v2 = *0x1::vector::borrow<u16>(&v0, v1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u8>(arg1)) {
            if (*0x1::vector::borrow<u8>(arg1, v3) != ((v2 % 2) as u8)) {
                return false
            };
            v2 = v2 / 2;
            v3 = v3 + 1;
        };
        true
    }

    public(friend) fun deduce(arg0: u64, arg1: u64, arg2: u64, arg3: u8, arg4: &vector<u8>) : bool {
        let v0 = if (arg2 % 3 == 2) {
            5
        } else {
            4
        };
        if (0x1::vector::length<u8>(arg4) != v0) {
            return false
        };
        let v1 = (arg0 % 2147483647 * 131 + arg1 % 2147483647 * 773 + arg2 % 2147483647 * 7937 + (arg3 as u64) * 5323) % 2147483647;
        let v2 = x"0001020304";
        if (v0 == 4) {
            0x1::vector::pop_back<u8>(&mut v2);
        };
        let v3 = 0;
        while (v3 < v0) {
            v1 = (v1 * 48271 + 71) % 2147483647;
            if (*0x1::vector::borrow<u8>(arg4, v3) != 0x1::vector::remove<u8>(&mut v2, v1 % 0x1::vector::length<u8>(&v2))) {
                return false
            };
            v3 = v3 + 1;
        };
        true
    }

    fun eclipse(arg0: u64, arg1: &vector<u8>) : bool {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = &mut v0;
        0x1::vector::push_back<u8>(v1, ((arg0 % 4) as u8));
        0x1::vector::push_back<u8>(v1, (((arg0 / 7 + 1) % 4) as u8));
        0x1::vector::push_back<u8>(v1, (((arg0 / 13 + 2) % 4) as u8));
        *arg1 == v0
    }

    fun eye(arg0: u64, arg1: &vector<u8>) : bool {
        let v0 = arg0 % 256;
        if (0x1::vector::length<u8>(arg1) != 4) {
            return false
        };
        let v1 = 0;
        while (v1 < 4) {
            if (*0x1::vector::borrow<u8>(arg1, v1) != ((v0 % 4) as u8)) {
                return false
            };
            v0 = v0 / 4;
            v1 = v1 + 1;
        };
        true
    }

    fun infinite(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 14) {
            return false
        };
        let v0 = 0x1::vector::empty<u8>();
        let v1 = &mut v0;
        0x1::vector::push_back<u8>(v1, *0x1::vector::borrow<u8>(arg1, 0));
        0x1::vector::push_back<u8>(v1, *0x1::vector::borrow<u8>(arg1, 1));
        0x1::vector::push_back<u8>(v1, *0x1::vector::borrow<u8>(arg1, 2));
        if (aligned(arg0, &v0)) {
            let v3 = 0x1::vector::empty<u8>();
            let v4 = &mut v3;
            0x1::vector::push_back<u8>(v4, *0x1::vector::borrow<u8>(arg1, 3));
            0x1::vector::push_back<u8>(v4, *0x1::vector::borrow<u8>(arg1, 4));
            0x1::vector::push_back<u8>(v4, *0x1::vector::borrow<u8>(arg1, 5));
            0x1::vector::push_back<u8>(v4, *0x1::vector::borrow<u8>(arg1, 6));
            0x1::vector::push_back<u8>(v4, *0x1::vector::borrow<u8>(arg1, 7));
            if (reflected(arg0, &v3)) {
                let v5 = 0x1::vector::empty<u8>();
                let v6 = &mut v5;
                0x1::vector::push_back<u8>(v6, *0x1::vector::borrow<u8>(arg1, 8));
                0x1::vector::push_back<u8>(v6, *0x1::vector::borrow<u8>(arg1, 9));
                0x1::vector::push_back<u8>(v6, *0x1::vector::borrow<u8>(arg1, 10));
                0x1::vector::push_back<u8>(v6, *0x1::vector::borrow<u8>(arg1, 11));
                0x1::vector::push_back<u8>(v6, *0x1::vector::borrow<u8>(arg1, 12));
                0x1::vector::push_back<u8>(v6, *0x1::vector::borrow<u8>(arg1, 13));
                traced(arg0, &v5)
            } else {
                false
            }
        } else {
            false
        }
    }

    fun lanterns(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 9) {
            return false
        };
        let v0 = 1 + arg0 % 511;
        let v1 = 0;
        while (v1 < 9) {
            if (*0x1::vector::borrow<u8>(arg1, v1) != ((v0 % 2) as u8)) {
                return false
            };
            v0 = v0 / 2;
            v1 = v1 + 1;
        };
        true
    }

    public(friend) fun next(arg0: u64, arg1: u8, arg2: u64) : u64 {
        (arg0 % 2147483647 * 48271 + (arg1 as u64) * 7919 + arg2 % 997 + 11) % 2147483647
    }

    public(friend) fun offered(arg0: u64, arg1: u64, arg2: u8, arg3: bool, arg4: u16, arg5: u8) : bool {
        if (arg5 == 0 || arg5 > 12) {
            return false
        };
        if (arg5 == 10 || arg5 == arg2) {
            return true
        };
        if (arg5 == 11) {
            return arg3
        };
        if (arg5 == 12) {
            return arg4 & 511 == 511
        };
        if (arg1 == 0) {
            return arg5 <= 3
        };
        let v0 = vector[1, 2, 4, 5, 7, 8];
        let v1 = 0;
        while (v1 < 3) {
            if (1 + (arg0 % 9 + *0x1::vector::borrow<u64>(&v0, arg0 / 9 % 6) * v1) % 9 == (arg5 as u64)) {
                return true
            };
            v1 = v1 + 1;
        };
        false
    }

    fun reflected(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 5) {
            return false
        };
        let v0 = arg0 / 4;
        let v1 = ((arg0 % 4) as u8);
        let v2 = 0;
        while (v2 < 5) {
            if (*0x1::vector::borrow<u8>(arg1, 4 - v2) != v1) {
                return false
            };
            let v3 = v1 + 1 + ((v0 % 3) as u8);
            v1 = v3 % 4;
            let v4 = v0 / 3;
            v0 = v4 + 7;
            v2 = v2 + 1;
        };
        true
    }

    fun scales(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 6) {
            return false
        };
        let v0 = x"010304070a0d";
        let v1 = ((arg0 / 9 % 4) as u8);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 6) {
            if (*0x1::vector::borrow<u8>(arg1, v3) > 1) {
                return false
            };
            if (*0x1::vector::borrow<u8>(arg1, v3) == 1) {
                let v4 = v2 + *0x1::vector::borrow<u8>(&v0, v3);
                v2 = v4 + v1;
            };
            v3 = v3 + 1;
        };
        *0x1::vector::borrow<u8>(&v0, arg0 % 3) + *0x1::vector::borrow<u8>(&v0, 3 + arg0 / 3 % 3) + 2 * v1 == v2
    }

    fun serpent(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 16) {
            return false
        };
        let v0 = x"00030f0c";
        let v1 = arg0 % 4;
        if (*0x1::vector::borrow<u8>(arg1, 0) != *0x1::vector::borrow<u8>(&v0, v1) || *0x1::vector::borrow<u8>(arg1, 15) != *0x1::vector::borrow<u8>(&v0, (v1 + 1 + 2 * arg0 / 4 % 2) % 4)) {
            return false
        };
        let v2 = 0;
        let v3 = 0;
        while (v3 < 16) {
            let v4 = *0x1::vector::borrow<u8>(arg1, v3);
            if (v4 >= 16) {
                return false
            };
            let v5 = 1 << v4;
            if (v2 & v5 != 0) {
                return false
            };
            v2 = v2 | v5;
            if (v3 > 0) {
                let v6 = *0x1::vector::borrow<u8>(arg1, v3 - 1);
                let v7 = 0x1::u8::max(v4, v6) - 0x1::u8::min(v4, v6);
                let v8 = if (v7 != 4) {
                    let v9 = v7 == 1 && v4 / 4 == v6 / 4;
                    !v9
                } else {
                    false
                };
                if (v8) {
                    return false
                };
            };
            v3 = v3 + 1;
        };
        true
    }

    fun sky(arg0: u64, arg1: &vector<u8>) : bool {
        let v0 = b"03142142031302402413314202041320413302412413030241130240241330241203142413002413302413142003142130243142042031024132413003142024133142020413203143140241302130421420303142024131420314203241303024120314";
        if (0x1::vector::length<u8>(arg1) != 5) {
            return false
        };
        let v1 = 0;
        while (v1 < 5) {
            if (*0x1::vector::borrow<u8>(arg1, v1) != *0x1::vector::borrow<u8>(&v0, arg0 % 40 * 5 + v1) - 48) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    fun spire(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) > 48) {
            return false
        };
        let v0 = ((arg0 % 3) as u8);
        let v1 = (v0 + 1 + ((arg0 / 3 % 2) as u8)) % 3;
        let v2 = 0x1::vector::empty<u8>();
        let v3 = &mut v2;
        0x1::vector::push_back<u8>(v3, v0);
        0x1::vector::push_back<u8>(v3, v0);
        0x1::vector::push_back<u8>(v3, v0);
        let v4 = 0;
        while (v4 < 0x1::vector::length<u8>(arg1)) {
            let v5 = *0x1::vector::borrow<u8>(arg1, v4) / 3;
            let v6 = *0x1::vector::borrow<u8>(arg1, v4) % 3;
            if (v5 > 2 || v5 == v6) {
                return false
            };
            let v7 = 0;
            while (v7 < 3 && *0x1::vector::borrow<u8>(&v2, v7) != v5) {
                if (*0x1::vector::borrow<u8>(&v2, v7) == v6) {
                    return false
                };
                v7 = v7 + 1;
            };
            if (v7 == 3) {
                return false
            };
            *0x1::vector::borrow_mut<u8>(&mut v2, v7) = v6;
            v4 = v4 + 1;
        };
        let v8 = 0x1::vector::empty<u8>();
        let v9 = &mut v8;
        0x1::vector::push_back<u8>(v9, v1);
        0x1::vector::push_back<u8>(v9, v1);
        0x1::vector::push_back<u8>(v9, v1);
        v2 == v8
    }

    fun tides(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) > 48) {
            return false
        };
        let v0 = x"050708";
        let v1 = 3 + ((arg0 % 3) as u8);
        let v2 = if (arg0 / 3 % 2 == 0) {
            v1 + 1
        } else {
            v1 - 1
        };
        let v3 = 0;
        let v4 = 0;
        let v5 = 0;
        while (v5 < 0x1::vector::length<u8>(arg1)) {
            let v6 = *0x1::vector::borrow<u8>(arg1, v5);
            if (v6 == 0) {
                v3 = v1;
            } else if (v6 == 1) {
                v4 = *0x1::vector::borrow<u8>(&v0, arg0 % 3);
            } else if (v6 == 2) {
                v3 = 0;
            } else if (v6 == 3) {
                v4 = 0;
            } else if (v6 == 4) {
                let v7 = 0x1::u8::min(v3, *0x1::vector::borrow<u8>(&v0, arg0 % 3) - v4);
                v3 = v3 - v7;
                v4 = v4 + v7;
            } else if (v6 == 5) {
                let v8 = 0x1::u8::min(v4, v1 - v3);
                v4 = v4 - v8;
                v3 = v3 + v8;
            } else {
                return false
            };
            v5 = v5 + 1;
        };
        v3 == v2 || v4 == v2
    }

    public(friend) fun title(arg0: u8) : 0x1::string::String {
        let v0 = vector[b"Uncut", b"Sun", b"Moon", b"Star", b"Lantern", b"Tide", b"Scales", b"Serpent", b"Spire", b"Eye", b"Eclipse", b"Twins", b"Infinity"];
        0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v0, (arg0 as u64)))
    }

    fun traced(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 6 || *0x1::vector::borrow<u8>(arg1, 0) != ((arg0 % 5) as u8)) {
            return false
        };
        let v0 = if (*0x1::vector::borrow<u8>(arg1, 1) == (*0x1::vector::borrow<u8>(arg1, 0) + 2) % 5) {
            2
        } else {
            3
        };
        let v1 = 0;
        while (v1 < 5) {
            if (*0x1::vector::borrow<u8>(arg1, v1 + 1) != (*0x1::vector::borrow<u8>(arg1, v1) + v0) % 5) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    fun twins(arg0: u64, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg1) != 8) {
            return false
        };
        let v0 = x"0001020301030002";
        let v1 = 0;
        let v2 = 0;
        while (v2 < 8) {
            let v3 = *0x1::vector::borrow<u8>(arg1, v2);
            if (v3 >= 8 || v1 & 1 << v3 != 0) {
                return false
            };
            v1 = v1 | 1 << v3;
            if (v2 % 2 == 1) {
                if (*0x1::vector::borrow<u8>(&v0, ((*0x1::vector::borrow<u8>(arg1, v2 - 1) as u64) + arg0 % 8) % 8) != *0x1::vector::borrow<u8>(&v0, ((v3 as u64) + arg0 % 8) % 8)) {
                    return false
                };
            };
            v2 = v2 + 1;
        };
        true
    }

    // decompiled from Move bytecode v7
}

