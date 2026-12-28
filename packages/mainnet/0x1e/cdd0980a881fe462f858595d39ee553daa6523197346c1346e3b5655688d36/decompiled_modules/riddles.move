module 0x1ecdd0980a881fe462f858595d39ee553daa6523197346c1346e3b5655688d36::riddles {
    public(friend) fun accepts(arg0: u64, arg1: u8, arg2: &vector<u8>) : bool {
        arg1 == 1 && aligned(arg0, arg2) || arg1 == 2 && reflected(arg0, arg2) || arg1 == 3 && traced(arg0, arg2) || arg1 == 4 && lanterns(arg0, arg2) || arg1 == 5 && tides(arg0, arg2) || arg1 == 6 && scales(arg0, arg2) || arg1 == 7 && serpent(arg0, arg2) || arg1 == 8 && spire(arg0, arg2) || arg1 == 9 && eye(arg0, arg2) || arg1 == 10 && eclipse(arg0, arg2) || arg1 == 11 && twins(arg0, arg2) || arg1 == 12 && infinite(arg0, arg2)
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

