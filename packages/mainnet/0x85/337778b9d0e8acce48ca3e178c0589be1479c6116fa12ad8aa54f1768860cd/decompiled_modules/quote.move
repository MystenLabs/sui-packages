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
        if (*0x1::vector::borrow<u8>(arg0, 0) >= 128) {
            return (vector[], vector[])
        };
        let v0 = 2 + (*0x1::vector::borrow<u8>(arg0, 0) as u64);
        let v1 = (*0x1::vector::borrow<u8>(arg0, v0 - 1) as u64);
        if (v1 >= 128) {
            return (vector[], vector[])
        };
        let v2 = v0 + v1 * 32 + 1;
        let v3 = (*0x1::vector::borrow<u8>(arg0, v2 - 1) as u64);
        if (v3 >= 128) {
            return (vector[], vector[])
        };
        let v4 = v2 + v3 * 6 + 1;
        let v5 = (*0x1::vector::borrow<u8>(arg0, v4 - 1) as u64);
        let v6 = v4 + v5 * 14;
        let v7 = if (0x1::vector::length<u8>(arg0) != v6 + 60) {
            true
        } else if (*0x1::vector::borrow<u8>(arg0, v6 + 18) != 0) {
            true
        } else {
            eight(arg0, v6 + 19) != 0
        };
        if (v7) {
            return (vector[], vector[])
        };
        let v8 = eight(arg0, v6 + 2);
        let v9 = if (arg2 > v8) {
            arg2 - v8
        } else {
            0
        };
        let (v10, v11) = bands(arg0, v4, v5, v9, by_age(arg0, v2, v3, v9), 0x1::u64::min(number(arg0, v6, 2), 10000));
        let v12 = v11;
        let v13 = v10;
        levels(arg0, v0, v1, arg1, arg3, arg4, &v13, &v12)
    }

    fun less(arg0: u256) : u256 {
        let v0 = if (arg0 > 0) {
            1
        } else {
            0
        };
        arg0 - arg0 / 1000 - v0
    }

    fun levels(arg0: &vector<u8>, arg1: u64, arg2: u64, arg3: bool, arg4: u64, arg5: u64, arg6: &vector<u64>, arg7: &vector<u64>) : (vector<u64>, vector<u64>) {
        let v0 = vector[];
        let v1 = vector[];
        let v2 = 0;
        let v3 = 0;
        let v4 = less((arg5 as u256));
        let v5 = 0;
        loop {
            let v6 = if (v3 < arg2) {
                if (0x1::vector::length<u64>(&v1) < arg4) {
                    v4 > 0
                } else {
                    false
                }
            } else {
                false
            };
            if (v6) {
                let v7 = arg1 + v3 * 32;
                v3 = v3 + 1;
                let v8 = eight(arg0, v7 + 16);
                let v9 = eight(arg0, v7 + 24);
                if (v9 >= v8) {
                    continue
                };
                let v10 = ((v8 - v9) as u256);
                loop {
                    let v11 = if (v10 > 0) {
                        if (0x1::vector::length<u64>(&v1) < arg4) {
                            v4 > 0
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v11) {
                        while (v2 + 1 < 0x1::vector::length<u64>(arg7) && v5 >= (*0x1::vector::borrow<u64>(arg6, v2) as u256)) {
                            v2 = v2 + 1;
                        };
                        let v12 = if (v2 + 1 < 0x1::vector::length<u64>(arg7)) {
                            0x1::u256::min(v10, (*0x1::vector::borrow<u64>(arg6, v2) as u256) - v5)
                        } else {
                            v10
                        };
                        let v13 = if (arg3) {
                            ((eight(arg0, v7) as u256) + ((eight(arg0, v7 + 8) as u256) << 64)) * ((10000 - *0x1::vector::borrow<u64>(arg7, v2)) as u256) / (10000 as u256) / 1000000000
                        } else {
                            (((eight(arg0, v7) as u256) + ((eight(arg0, v7 + 8) as u256) << 64)) * ((10000 + *0x1::vector::borrow<u64>(arg7, v2)) as u256) + (10000 as u256) * 1000000000 - 1) / (10000 as u256) / 1000000000
                        };
                        if (v13 == 0) {
                            return (v1, v0)
                        };
                        v5 = v5 + v12;
                        v10 = v10 - v12;
                        let v14 = if (arg3) {
                            0x1::u256::min(v12, v4 * 1000000000 / v13)
                        } else {
                            0x1::u256::min(v12, v4)
                        };
                        let v15 = if (v14 < v12) {
                            0
                        } else {
                            let v16 = if (arg3) {
                                v12 * v13 / 1000000000
                            } else {
                                v12
                            };
                            v4 - v16
                        };
                        v4 = v15;
                        0x1::vector::push_back<u64>(&mut v1, clamp(v13));
                        0x1::vector::push_back<u64>(&mut v0, clamp(v14));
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

    public(friend) fun old_layers(arg0: &vector<u8>, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : (vector<u64>, vector<u64>) {
        if (0x1::vector::length<u8>(arg0) < 2 || *0x1::vector::borrow<u8>(arg0, 0) >= 128) {
            return (vector[], vector[])
        };
        let v0 = 2 + (*0x1::vector::borrow<u8>(arg0, 0) as u64);
        if (v0 > 0x1::vector::length<u8>(arg0)) {
            return (vector[], vector[])
        };
        let v1 = (*0x1::vector::borrow<u8>(arg0, v0 - 1) as u64);
        let v2 = v0 + v1 * 32;
        let v3 = if (v1 >= 128) {
            true
        } else if (0x1::vector::length<u8>(arg0) != v2 + 48) {
            true
        } else if (*0x1::vector::borrow<u8>(arg0, v2 + 22) != 0) {
            true
        } else {
            eight(arg0, v2 + 23) != 0
        };
        if (v3) {
            return (vector[], vector[])
        };
        let v4 = number(arg0, v2, 4);
        let v5 = number(arg0, v2 + 4, 2);
        if (v4 == 0 && v5 > 0) {
            return (vector[], vector[])
        };
        let v6 = eight(arg0, v2 + 6);
        let v7 = if (arg2 > v6) {
            0x1::u64::min(along(0, arg2 - v6, v5, v4), arg5)
        } else {
            0
        };
        let v8 = vector[0];
        let v9 = 0x1::vector::empty<u64>();
        0x1::vector::push_back<u64>(&mut v9, v7);
        levels(arg0, v0, v1, arg1, arg3, arg4, &v8, &v9)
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
            0x1::vector::push_back<u64>(&mut v2, clamp(less(net(arg6, arg4) * (arg2 as u256) / 1000000000000000000)));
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

