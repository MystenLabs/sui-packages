module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote {
    fun along(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        if (arg3 == 0 || arg2 <= arg0) {
            return arg0
        };
        arg0 + 0x1::u64::min(clamp(((arg2 - arg0) as u256) * (arg1 as u256) / (arg3 as u256)), 10000)
    }

    fun bands(arg0: &vector<u8>, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : (vector<u64>, vector<u64>) {
        let v0 = 0;
        let v1 = vector[];
        let v2 = vector[];
        while (v0 < arg2) {
            let v3 = arg1 + v0 * 14;
            let v4 = if (arg3 >= number(arg0, v3 + 8, 4)) {
                number(arg0, v3 + 12, 2)
            } else {
                0
            };
            let v5 = 0x1::u64::min(arg4 + v4, arg5);
            let v6 = 0x1::vector::length<u64>(&v1);
            if (v6 > 0 && *0x1::vector::borrow<u64>(&v1, v6 - 1) == v5) {
                *0x1::vector::borrow_mut<u64>(&mut v2, v6 - 1) = 0x1::u64::max(*0x1::vector::borrow<u64>(&v2, v6 - 1), eight(arg0, v3));
            } else {
                0x1::vector::push_back<u64>(&mut v2, eight(arg0, v3));
                0x1::vector::push_back<u64>(&mut v1, v5);
            };
            v0 = v0 + 1;
        };
        if (arg2 == 0) {
            0x1::vector::push_back<u64>(&mut v2, 0);
            0x1::vector::push_back<u64>(&mut v1, 0x1::u64::min(arg4, arg5));
        };
        (v2, v1)
    }

    public(friend) fun bins(arg0: &vector<u64>, arg1: &vector<u128>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) : (vector<u64>, vector<u64>) {
        let v0 = 0;
        let v1 = vector[];
        let v2 = vector[];
        if (arg7 > 100000000) {
            return (v2, v1)
        };
        while (v0 < 0x1::vector::length<u64>(arg0)) {
            let v3 = (*0x1::vector::borrow<u64>(arg0, v0) as u256);
            let v4 = (*0x1::vector::borrow<u128>(arg1, v0) as u256);
            let v5 = if (arg2) {
                arg3 - v0
            } else {
                arg3 + v0
            };
            v0 = v0 + 1;
            if (v3 == 0) {
                continue
            };
            let v6 = (0x1::u64::min(arg5 + 0x1::u64::diff(v5, arg4) * 10000, arg6) as u256) * (arg9 as u256);
            let v7 = 0x1::u256::min((arg7 as u256) + (v6 * v6 * (arg8 as u256) + 99999999999) / 100000000000, (100000000 as u256));
            let v8 = if (arg2) {
                v4 * (1000000000 - v7) >> 64
            } else {
                (v4 * 1000000000000000000 + (1000000000 - v7 << 64) - 1) / (1000000000 - v7 << 64)
            };
            if (v8 == 0 || v8 > 18446744073709551615) {
                break
            };
            0x1::vector::push_back<u64>(&mut v2, (v8 as u64));
            let v9 = if (arg2) {
                v3 * 1000000000 / v8
            } else {
                v3
            };
            0x1::vector::push_back<u64>(&mut v1, clamp(less(v9)));
        };
        (v2, v1)
    }

    fun by_age(arg0: &vector<u8>, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        let v5 = v1;
        let v6 = v0;
        while (v4 < arg2) {
            let v7 = arg1 + v4 * 6;
            let v8 = number(arg0, v7, 4);
            if (arg3 <= v8) {
                return along(v1, arg3 - v0, number(arg0, v7 + 4, 2), v8 - v0)
            };
            v6 = v8;
            v5 = number(arg0, v7 + 4, 2);
            v4 = v4 + 1;
        };
        if (v6 == v2) {
            return v5
        };
        v5 + along(v3, arg3 - v6, v5, v6 - v2) - v3
    }

    fun clamp(arg0: u256) : u64 {
        (0x1::u256::min(arg0, 18446744073709551615) as u64)
    }

    fun eight(arg0: &vector<u8>, arg1: u64) : u64 {
        (*0x1::vector::borrow<u8>(arg0, arg1) as u64) | (*0x1::vector::borrow<u8>(arg0, arg1 + 1) as u64) << 8 | (*0x1::vector::borrow<u8>(arg0, arg1 + 2) as u64) << 16 | (*0x1::vector::borrow<u8>(arg0, arg1 + 3) as u64) << 24 | (*0x1::vector::borrow<u8>(arg0, arg1 + 4) as u64) << 32 | (*0x1::vector::borrow<u8>(arg0, arg1 + 5) as u64) << 40 | (*0x1::vector::borrow<u8>(arg0, arg1 + 6) as u64) << 48 | (*0x1::vector::borrow<u8>(arg0, arg1 + 7) as u64) << 56
    }

    public fun layers(arg0: &vector<u8>, arg1: bool, arg2: u64, arg3: u64, arg4: u64) : (vector<u64>, vector<u64>) {
        let v0 = vector[];
        let v1 = vector[];
        if (*0x1::vector::borrow<u8>(arg0, 0) >= 128) {
            return (v1, v0)
        };
        let v2 = 2 + (*0x1::vector::borrow<u8>(arg0, 0) as u64);
        let v3 = (*0x1::vector::borrow<u8>(arg0, v2 - 1) as u64);
        if (v3 >= 128) {
            return (v1, v0)
        };
        let v4 = v2 + v3 * 32 + 1;
        let v5 = (*0x1::vector::borrow<u8>(arg0, v4 - 1) as u64);
        if (v5 >= 128) {
            return (v1, v0)
        };
        let v6 = v4 + v5 * 6 + 1;
        let v7 = (*0x1::vector::borrow<u8>(arg0, v6 - 1) as u64);
        let v8 = v6 + v7 * 14;
        let v9 = if (0x1::vector::length<u8>(arg0) != v8 + 60) {
            true
        } else if (*0x1::vector::borrow<u8>(arg0, v8 + 18) != 0) {
            true
        } else {
            eight(arg0, v8 + 19) != 0
        };
        if (v9) {
            return (v1, v0)
        };
        let v10 = eight(arg0, v8 + 2);
        let v11 = if (arg2 > v10) {
            arg2 - v10
        } else {
            0
        };
        let (v12, v13) = bands(arg0, v6, v7, v11, by_age(arg0, v4, v5, v11), 0x1::u64::min(number(arg0, v8, 2), 10000));
        let v14 = v13;
        let v15 = v12;
        let v16 = 0;
        let v17 = 0;
        let v18 = less((arg4 as u256));
        let v19 = 0;
        loop {
            let v20 = if (v17 < v3) {
                if (0x1::vector::length<u64>(&v1) < arg3) {
                    v18 > 0
                } else {
                    false
                }
            } else {
                false
            };
            if (v20) {
                let v21 = v2 + v17 * 32;
                v17 = v17 + 1;
                let v22 = eight(arg0, v21 + 16);
                let v23 = eight(arg0, v21 + 24);
                if (v23 >= v22) {
                    continue
                };
                let v24 = ((v22 - v23) as u256);
                loop {
                    let v25 = if (v24 > 0) {
                        if (0x1::vector::length<u64>(&v1) < arg3) {
                            v18 > 0
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v25) {
                        while (v16 + 1 < 0x1::vector::length<u64>(&v14) && v19 >= (*0x1::vector::borrow<u64>(&v15, v16) as u256)) {
                            v16 = v16 + 1;
                        };
                        let v26 = if (v16 + 1 < 0x1::vector::length<u64>(&v14)) {
                            0x1::u256::min(v24, (*0x1::vector::borrow<u64>(&v15, v16) as u256) - v19)
                        } else {
                            v24
                        };
                        let v27 = if (arg1) {
                            ((eight(arg0, v21) as u256) + ((eight(arg0, v21 + 8) as u256) << 64)) * ((10000 - *0x1::vector::borrow<u64>(&v14, v16)) as u256) / (10000 as u256) / 1000000000
                        } else {
                            (((eight(arg0, v21) as u256) + ((eight(arg0, v21 + 8) as u256) << 64)) * ((10000 + *0x1::vector::borrow<u64>(&v14, v16)) as u256) + (10000 as u256) * 1000000000 - 1) / (10000 as u256) / 1000000000
                        };
                        if (v27 == 0) {
                            return (v1, v0)
                        };
                        v19 = v19 + v26;
                        v24 = v24 - v26;
                        let v28 = if (arg1) {
                            0x1::u256::min(v26, v18 * 1000000000 / v27)
                        } else {
                            0x1::u256::min(v26, v18)
                        };
                        let v29 = if (v28 < v26) {
                            0
                        } else {
                            let v30 = if (arg1) {
                                v26 * v27 / 1000000000
                            } else {
                                v26
                            };
                            v18 - v30
                        };
                        v18 = v29;
                        0x1::vector::push_back<u64>(&mut v1, clamp(v27));
                        0x1::vector::push_back<u64>(&mut v0, clamp(v28));
                    } else {
                        break
                    };
                };
            } else {
                break
            };
        };
        (v1, v0)
    }

    fun less(arg0: u256) : u256 {
        let v0 = if (arg0 > 0) {
            1
        } else {
            0
        };
        arg0 - arg0 / 1000 - v0
    }

    fun net(arg0: u64, arg1: u64) : u256 {
        (arg0 as u256) * ((10000000 - arg1) as u256) / (10000000 as u256)
    }

    public(friend) fun number(arg0: &vector<u8>, arg1: u64, arg2: u64) : u64 {
        let v0 = 0;
        while (arg2 > 0) {
            let v1 = arg2 - 1;
            arg2 = v1;
            let v2 = v0 << 8;
            v0 = v2 | (*0x1::vector::borrow<u8>(arg0, arg1 + v1) as u64);
        };
        v0
    }

    public fun oracle(arg0: u8, arg1: u8, arg2: u128, arg3: u128, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        if (arg4 >= 10000000) {
            return 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(arg0, arg1)
        };
        let v0 = vector[];
        let v1 = vector[];
        let v2 = vector[];
        let v3 = vector[];
        if (arg2 > 0) {
            0x1::vector::push_back<u64>(&mut v3, clamp(1000000000000000000 * 1000000000 / (arg2 as u256)));
            0x1::vector::push_back<u64>(&mut v2, clamp(less((arg6 as u256) * (arg2 as u256) / 1000000000000000000)));
        };
        if (arg3 > 0) {
            0x1::vector::push_back<u64>(&mut v1, clamp(((arg3 as u256) + 1000000000 - 1) / 1000000000));
            0x1::vector::push_back<u64>(&mut v0, clamp(less(0x1::u256::min(net(arg5, arg4), net(arg7, arg4) * 1000000000000000000 / (arg3 as u256)))));
        };
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::quoted(arg0, arg1, clamp(((arg4 as u256) * 1000000000 + ((10000000 - arg4) as u256) - 1) / ((10000000 - arg4) as u256)), 0, v3, v2, v1, v0)
    }

    public(friend) fun volatility(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : (u64, u64) {
        if (arg0 < arg1) {
            (arg5, arg6)
        } else {
            let v2 = if (arg0 < arg2) {
                arg7 * arg3 / 10000
            } else {
                0
            };
            (arg4, v2)
        }
    }

    // decompiled from Move bytecode v7
}

