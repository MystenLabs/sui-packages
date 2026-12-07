module 0xda599161a1c411399a54aa6f2da47f36a86f329564285d722cd30492de650deb::sizer {
    fun apply_hop_rate_q128(arg0: u256, arg1: u128, arg2: bool, arg3: u64) : u256 {
        let v0 = (arg1 as u256);
        assert!(v0 >= 4295048016 && v0 <= 79226673515401279992447579055, 1);
        assert!((arg3 as u256) < 1000000, 1);
        if (arg2) {
            mul_div_u256(mul_div_u256(mul_div_u256(arg0, 1000000 - (arg3 as u256), 1000000), v0, 18446744073709551616), v0, 18446744073709551616)
        } else {
            mul_div_u256(mul_div_u256(mul_div_u256(arg0, 1000000 - (arg3 as u256), 1000000), 18446744073709551616, v0), 18446744073709551616, v0)
        }
    }

    public fun assert_live_edge_3hop(arg0: u128, arg1: bool, arg2: u64, arg3: u128, arg4: bool, arg5: u64, arg6: u128, arg7: bool, arg8: u64) {
        assert!(apply_hop_rate_q128(apply_hop_rate_q128(apply_hop_rate_q128(340282366920938463463374607431768211456, arg0, arg1, arg2), arg3, arg4, arg5), arg6, arg7, arg8) > 340282366920938463463374607431768211456, 2);
    }

    fun isqrt_u256(arg0: u256) : u256 {
        if (arg0 < 2) {
            return arg0
        };
        let v0 = 0;
        while (arg0 > 0) {
            arg0 = arg0 >> 1;
            v0 = v0 + 1;
        };
        let v1 = 1 << ((((v0 as u16) + 1) / 2) as u8);
        loop {
            let v2 = v1 + arg0 / v1 >> 1;
            if (v2 >= v1) {
                break
            };
            v1 = v2;
        };
        v1
    }

    fun mul_div_u256(arg0: u256, arg1: u256, arg2: u256) : u256 {
        assert!(arg2 > 0, 1);
        if (arg0 == 0 || arg1 == 0) {
            return 0
        };
        while (arg1 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 / arg0) {
            if (arg0 >= arg1) {
                arg0 = arg0 >> 8;
            } else {
                arg1 = arg1 >> 8;
            };
            let v0 = arg2 >> 8;
            arg2 = v0;
            let v1 = if (v0 > 0) {
                if (arg0 > 0) {
                    arg1 > 0
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v1, 1);
        };
        arg0 * arg1 / arg2
    }

    public fun size_two_hop_clmm(arg0: u128, arg1: u128, arg2: bool, arg3: u64, arg4: u128, arg5: u128, arg6: bool, arg7: u64, arg8: u128, arg9: u128, arg10: u128, arg11: u128, arg12: u64, arg13: u64, arg14: u64) : u64 {
        let v0 = (arg0 as u256);
        let v1 = (arg4 as u256);
        let v2 = if (v0 >= 4295048016) {
            if (v0 <= 79226673515401279992447579055) {
                if (v1 >= 4295048016) {
                    if (v1 <= 79226673515401279992447579055) {
                        if (arg1 > 0) {
                            if (arg5 > 0) {
                                if ((arg3 as u256) < 1000000) {
                                    if ((arg7 as u256) < 1000000) {
                                        if (arg13 > 0) {
                                            arg14 >= arg13
                                        } else {
                                            false
                                        }
                                    } else {
                                        false
                                    }
                                } else {
                                    false
                                }
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 1);
        let v3 = if (arg0 == arg8) {
            if (arg1 == arg9) {
                if (arg4 == arg10) {
                    arg5 == arg11
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        if (v3) {
            let v4 = arg12;
            if (arg12 < arg13) {
                v4 = arg13;
            };
            if (v4 > arg14) {
                v4 = arg14;
            };
            return v4
        };
        let v5 = 1000000 - (arg3 as u256);
        let v6 = 1000000 - (arg7 as u256);
        let (v7, v8) = if (arg2 && !arg6) {
            (isqrt_u256(v5 * v6 * 1000000000000) * v0, 1000000000000 * v1)
        } else if (!arg2 && arg6) {
            (isqrt_u256(v5 * v6 * 1000000000000) * v1, 1000000000000 * v0)
        } else if (arg2 && arg6) {
            (isqrt_u256(v5 * v6 * 1000000000000) * v0 * v1, 1000000000000 << 128)
        } else {
            (isqrt_u256(v5 * v6 * 1000000000000) << 128, 1000000000000 * v0 * v1)
        };
        assert!(v7 > v8, 2);
        let v9 = (arg1 as u256);
        let (v10, v11) = if (arg2) {
            ((v9 << 64) / v0, v9 * v0 >> 64)
        } else {
            (v9 * v0 >> 64, (v9 << 64) / v0)
        };
        let v12 = if (arg6) {
            ((arg5 as u256) << 64) / v1
        } else {
            (arg5 as u256) * v1 >> 64
        };
        let v13 = if (v10 > 0) {
            if (v11 > 0) {
                v12 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v13, 1);
        let v14 = mul_div_u256(mul_div_u256(v7 - v8, 18446744073709551616, v8), mul_div_u256(mul_div_u256(v10, 1000000 * v12, 1000000 * v12 + v6 * v11), 1000000, v5), 18446744073709551616);
        let v15 = v14;
        assert!(v14 > 0, 3);
        let v16 = (arg13 as u256);
        let v17 = (arg14 as u256);
        if (v14 < v16) {
            v15 = v16;
        };
        if (v15 > v17) {
            v15 = v17;
        };
        (v15 as u64)
    }

    // decompiled from Move bytecode v7
}

