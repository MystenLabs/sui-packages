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

    public fun assert_live_edge_4hop(arg0: u128, arg1: bool, arg2: u64, arg3: u128, arg4: bool, arg5: u64, arg6: u128, arg7: bool, arg8: u64, arg9: u128, arg10: bool, arg11: u64) {
        assert!(apply_hop_rate_q128(apply_hop_rate_q128(apply_hop_rate_q128(apply_hop_rate_q128(340282366920938463463374607431768211456, arg0, arg1, arg2), arg3, arg4, arg5), arg6, arg7, arg8), arg9, arg10, arg11) > 340282366920938463463374607431768211456, 2);
    }

    fun compose_mobius(arg0: u256, arg1: u256, arg2: u256, arg3: u256) : (u256, u256) {
        let v0 = arg3 + arg0;
        assert!(v0 > 0, 1);
        (mul_div_u256(arg2, arg0, v0), mul_div_u256(arg3, arg1, v0))
    }

    fun eval_mobius(arg0: u256, arg1: u256, arg2: u256) : u256 {
        if (arg2 == 0 || arg0 == 0) {
            return 0
        };
        mul_div_u256(arg0, arg2, arg1 + arg2)
    }

    fun isqrt_mul_u256(arg0: u256, arg1: u256) : u256 {
        if (arg0 == 0 || arg1 == 0) {
            return 0
        };
        let v0 = 0;
        while (arg1 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 / arg0) {
            let v1 = arg0 >> 1;
            arg0 = v1;
            let v2 = arg1 >> 1;
            arg1 = v2;
            v0 = v0 + 1;
            if (v1 == 0 || v2 == 0) {
                return 0
            };
        };
        isqrt_u256(arg0 * arg1) << v0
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

    fun leg_mobius(arg0: bool, arg1: u128, arg2: u128, arg3: bool, arg4: u64) : (u256, u256) {
        assert!((arg4 as u256) < 1000000, 1);
        let v0 = 1000000 - (arg4 as u256);
        assert!(v0 > 0, 1);
        let (v1, v2) = if (arg0) {
            assert!(arg1 > 0 && arg2 > 0, 1);
            if (arg3) {
                ((arg1 as u256), (arg2 as u256))
            } else {
                ((arg2 as u256), (arg1 as u256))
            }
        } else {
            let v3 = (arg1 as u256);
            let v4 = (arg2 as u256);
            let v5 = if (v3 >= 4295048016) {
                if (v3 <= 79226673515401279992447579055) {
                    v4 > 0
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v5, 1);
            if (arg3) {
                ((v4 << 64) / v3, v4 * v3 >> 64)
            } else {
                (v4 * v3 >> 64, (v4 << 64) / v3)
            }
        };
        assert!(v1 > 0 && v2 > 0, 1);
        let v6 = mul_div_u256(v1, 1000000, v0);
        assert!(v6 > 0, 1);
        (v2, v6)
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

    public fun pick_best_two_probes(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        let v0 = if (arg0 > 0 && arg1 > arg0) {
            arg1 - arg0
        } else {
            0
        };
        let v1 = if (arg2 > 0 && arg3 > arg2) {
            arg3 - arg2
        } else {
            0
        };
        if (v0 >= v1) {
            assert!(v0 > arg4 && arg0 > 0, 2);
            arg0
        } else {
            assert!(v1 > arg4 && arg2 > 0, 2);
            arg2
        }
    }

    public fun pick_best_two_probes_after_db(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u128, arg5: u128, arg6: bool, arg7: u64, arg8: u64) : u64 {
        let (v0, v1) = leg_mobius(false, arg4, arg5, arg6, arg7);
        let v2 = eval_mobius(v0, v1, (arg1 as u256));
        let v3 = eval_mobius(v0, v1, (arg3 as u256));
        let v4 = if (v2 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v2 as u64)
        };
        let v5 = if (v3 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v3 as u64)
        };
        pick_best_two_probes(arg0, v4, arg2, v5, arg8)
    }

    public fun quote_clmm_hop(arg0: u128, arg1: u128, arg2: bool, arg3: u64, arg4: u64) : u64 {
        let (v0, v1) = leg_mobius(false, arg0, arg1, arg2, arg3);
        let v2 = eval_mobius(v0, v1, (arg4 as u256));
        if (v2 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v2 as u64)
        }
    }

    public fun size_three_hop_clmm(arg0: u128, arg1: u128, arg2: bool, arg3: u64, arg4: u128, arg5: u128, arg6: bool, arg7: u64, arg8: u128, arg9: u128, arg10: bool, arg11: u64, arg12: u64, arg13: u64, arg14: u64) : u64 {
        let (v0, v1) = leg_mobius(false, arg0, arg1, arg2, arg3);
        let (v2, v3) = leg_mobius(false, arg4, arg5, arg6, arg7);
        let (v4, v5) = leg_mobius(false, arg8, arg9, arg10, arg11);
        let (v6, v7) = compose_mobius(v0, v1, v2, v3);
        let (v8, v9) = compose_mobius(v6, v7, v4, v5);
        let v10 = solve_mobius_and_check(v8, v9, arg12, arg13, arg14);
        assert!(eval_mobius(v4, v5, eval_mobius(v2, v3, eval_mobius(v0, v1, (v10 as u256)))) > (v10 as u256) + (arg14 as u256), 2);
        v10
    }

    public fun size_three_hop_mixed(arg0: bool, arg1: u128, arg2: u128, arg3: bool, arg4: u64, arg5: bool, arg6: u128, arg7: u128, arg8: bool, arg9: u64, arg10: bool, arg11: u128, arg12: u128, arg13: bool, arg14: u64, arg15: u64, arg16: u64, arg17: u64) : u64 {
        let (v0, v1) = leg_mobius(arg0, arg1, arg2, arg3, arg4);
        let (v2, v3) = leg_mobius(arg5, arg6, arg7, arg8, arg9);
        let (v4, v5) = leg_mobius(arg10, arg11, arg12, arg13, arg14);
        let (v6, v7) = compose_mobius(v0, v1, v2, v3);
        let (v8, v9) = compose_mobius(v6, v7, v4, v5);
        let v10 = solve_mobius_and_check(v8, v9, arg15, arg16, arg17);
        assert!(eval_mobius(v4, v5, eval_mobius(v2, v3, eval_mobius(v0, v1, (v10 as u256)))) > (v10 as u256) + (arg17 as u256), 2);
        v10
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

    public fun size_two_hop_clmm_v2(arg0: u128, arg1: u128, arg2: bool, arg3: u64, arg4: u128, arg5: u128, arg6: bool, arg7: u64, arg8: u64, arg9: u64, arg10: u64) : u64 {
        let (v0, v1) = leg_mobius(false, arg0, arg1, arg2, arg3);
        let (v2, v3) = leg_mobius(false, arg4, arg5, arg6, arg7);
        let (v4, v5) = compose_mobius(v0, v1, v2, v3);
        let v6 = solve_mobius_and_check(v4, v5, arg8, arg9, arg10);
        assert!(eval_mobius(v2, v3, eval_mobius(v0, v1, (v6 as u256))) > (v6 as u256) + (arg10 as u256), 2);
        v6
    }

    public fun size_two_hop_mixed(arg0: bool, arg1: u128, arg2: u128, arg3: bool, arg4: u64, arg5: bool, arg6: u128, arg7: u128, arg8: bool, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : u64 {
        let (v0, v1) = leg_mobius(arg0, arg1, arg2, arg3, arg4);
        let (v2, v3) = leg_mobius(arg5, arg6, arg7, arg8, arg9);
        let (v4, v5) = compose_mobius(v0, v1, v2, v3);
        let v6 = solve_mobius_and_check(v4, v5, arg10, arg11, arg12);
        assert!(eval_mobius(v2, v3, eval_mobius(v0, v1, (v6 as u256))) > (v6 as u256) + (arg12 as u256), 2);
        v6
    }

    fun solve_mobius_and_check(arg0: u256, arg1: u256, arg2: u64, arg3: u64, arg4: u64) : u64 {
        assert!(arg2 > 0 && arg3 >= arg2, 1);
        assert!(arg0 > arg1 && arg1 > 0, 2);
        let v0 = isqrt_mul_u256(arg0, arg1);
        assert!(v0 > arg1, 2);
        let v1 = v0 - arg1;
        let v2 = v1;
        assert!(v1 > 0, 3);
        let v3 = (arg2 as u256);
        let v4 = (arg3 as u256);
        if (v1 < v3) {
            v2 = v3;
        };
        if (v2 > v4) {
            v2 = v4;
        };
        assert!(eval_mobius(arg0, arg1, v2) > v2 + (arg4 as u256), 2);
        (v2 as u64)
    }

    public fun to_u128(arg0: u64) : u128 {
        (arg0 as u128)
    }

    // decompiled from Move bytecode v7
}

