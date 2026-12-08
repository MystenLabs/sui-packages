module 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver {
    struct Grid has drop {
        inputs: vector<u64>,
        amounts: vector<u64>,
        alive: vector<bool>,
    }

    public fun aftermath_apply_fee_haircut(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u256);
        let v1 = v0;
        if (arg1 > 0) {
            if ((arg1 as u128) >= 10000) {
                return 0
            };
            v1 = v0 - v0 * (arg1 as u256) / (10000 as u256);
        };
        if (arg2 > 0) {
            if ((arg2 as u256) >= 1000000000000000000) {
                return 0
            };
            let v2 = v1 * (arg2 as u256) / 1000000000000000000;
            v1 = v1 - v2;
        };
        (v1 as u64)
    }

    public fun amount_at(arg0: &Grid, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.amounts, arg1)
    }

    public fun best_candidate(arg0: &Grid) : (u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = v1;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.inputs)) {
            if (*0x1::vector::borrow<bool>(&arg0.alive, v3)) {
                let v4 = *0x1::vector::borrow<u64>(&arg0.inputs, v3);
                let v5 = *0x1::vector::borrow<u64>(&arg0.amounts, v3);
                if (v5 > v4) {
                    let v6 = v5 - v4;
                    if (v6 > v1) {
                        v2 = v6;
                        v0 = v4;
                    };
                };
            };
            v3 = v3 + 1;
        };
        (v0, v2)
    }

    public fun bluemove_compute_out(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg3 < 10) {
            10
        } else {
            arg3
        };
        let v1 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (v0 as u128) >= 10000
        };
        if (v1) {
            return 0
        };
        let v2 = ((arg0 - (((arg0 as u256) * (v0 as u256) / (10000 as u256)) as u64)) as u256);
        if (v2 == 0) {
            return 0
        };
        let v3 = v2 * (arg2 as u256) / ((arg1 as u256) + v2);
        if (v3 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v3 as u64)
        }
    }

    public fun bucket_psm_compute_out(arg0: u64, arg1: bool, arg2: u8, arg3: u64, arg4: u256, arg5: u64, arg6: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg5 > 0 && arg0 < arg5) {
            true
        } else if (arg6 > 0 && arg0 > arg6) {
            true
        } else {
            arg4 >= 1000000000
        };
        if (v0) {
            return 0
        };
        let v1 = if (arg1) {
            if (arg2 >= 6) {
                let v2 = pow10_u256(arg2 - 6);
                if (v2 == 0) {
                    return 0
                };
                (arg0 as u256) / v2
            } else {
                let v3 = pow10_u256(6 - arg2);
                if (v3 == 0) {
                    return 0
                };
                (arg0 as u256) * v3
            }
        } else if (arg2 >= 6) {
            let v4 = pow10_u256(arg2 - 6);
            if (v4 == 0) {
                return 0
            };
            (arg0 as u256) * v4
        } else {
            let v5 = pow10_u256(6 - arg2);
            if (v5 == 0) {
                return 0
            };
            (arg0 as u256) / v5
        };
        if (v1 == 0 || v1 > 18446744073709551615) {
            return 0
        };
        if (!arg1 && v1 > (arg3 as u256)) {
            return 0
        };
        let v6 = div_round_u256(v1 * arg4, 1000000000, true);
        if (v6 >= v1) {
            0
        } else {
            ((v1 - v6) as u64)
        }
    }

    public fun div_round_u256(arg0: u256, arg1: u256, arg2: bool) : u256 {
        if (arg2 && arg0 % arg1 > 0) {
            arg0 / arg1 + 1
        } else {
            arg0 / arg1
        }
    }

    fun flowx_amount_delta_safe(arg0: u128, arg1: u128, arg2: u128, arg3: bool, arg4: bool) : (bool, u64) {
        if (arg3) {
            flowx_amount_x_delta_safe(arg0, arg1, arg2, arg4)
        } else {
            flowx_amount_y_delta_safe(arg0, arg1, arg2, arg4)
        }
    }

    fun flowx_amount_x_delta_safe(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : (bool, u64) {
        let (v0, v1) = if (arg0 > arg1) {
            (arg1, arg0)
        } else {
            (arg0, arg1)
        };
        if (v0 == 0) {
            return (false, 0)
        };
        if (v0 == v1 || arg2 == 0) {
            return (true, 0)
        };
        let v2 = (arg2 as u256) * ((v1 - v0) as u256);
        if (v2 > 6277101735386680763835789423207666416102355444464034512895) {
            return (false, 0)
        };
        let v3 = div_round_u256(v2 << 64, (v0 as u256) * (v1 as u256), arg3);
        if (v3 > 18446744073709551615) {
            (false, 0)
        } else {
            (true, (v3 as u64))
        }
    }

    fun flowx_amount_y_delta_safe(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : (bool, u64) {
        let (v0, v1) = if (arg0 > arg1) {
            (arg1, arg0)
        } else {
            (arg0, arg1)
        };
        if (v0 == v1 || arg2 == 0) {
            return (true, 0)
        };
        let v2 = div_round_u256((arg2 as u256) * ((v1 - v0) as u256), 18446744073709551616, arg3);
        if (v2 > 18446744073709551615) {
            (false, 0)
        } else {
            (true, (v2 as u64))
        }
    }

    public fun flowx_compute_swap_step(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: u64, arg5: u128, arg6: u128) : (bool, u128, u64, u64, u64) {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            (arg4 as u256) >= 1000000
        };
        if (v0) {
            return (false, arg0, 0, 0, 0)
        };
        if (arg2 == 0) {
            return (true, arg1, 0, 0, 0)
        };
        let v1 = arg0 >= arg1;
        let v2 = (arg4 as u256);
        let v3 = (((arg3 as u256) * (1000000 - v2) / 1000000) as u64);
        let (v4, v5) = flowx_amount_delta_safe(arg0, arg1, arg2, v1, true);
        if (!v4) {
            return (false, arg0, 0, 0, 0)
        };
        let v6 = if (v3 >= v5) {
            arg1
        } else if (v1) {
            if (v3 == 0) {
                arg0
            } else {
                let v7 = (arg0 as u256) * (arg2 as u256);
                if (v7 > 6277101735386680763835789423207666416102355444464034512895) {
                    return (false, arg0, 0, 0, 0)
                };
                let v8 = (arg2 as u256) << 64;
                let v9 = (arg0 as u256) * (v3 as u256);
                if (v8 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 - v9) {
                    return (false, arg0, 0, 0, 0)
                };
                let v10 = div_round_u256(v7 << 64, v8 + v9, true);
                if (v10 < (arg5 as u256) || v10 > (arg6 as u256)) {
                    return (false, arg0, 0, 0, 0)
                };
                (v10 as u128)
            }
        } else {
            let v11 = (arg0 as u256) + ((v3 as u256) << 64) / (arg2 as u256);
            if (v11 < (arg5 as u256) || v11 > (arg6 as u256)) {
                return (false, arg0, 0, 0, 0)
            };
            (v11 as u128)
        };
        let v12 = v6 == arg1;
        let (v13, v14) = if (v12) {
            (true, v5)
        } else {
            flowx_amount_delta_safe(arg0, v6, arg2, v1, true)
        };
        if (!v13) {
            return (false, arg0, 0, 0, 0)
        };
        let (v15, v16) = flowx_amount_delta_safe(arg0, v6, arg2, !v1, false);
        if (!v15) {
            return (false, arg0, 0, 0, 0)
        };
        let v17 = if (!v12) {
            if (arg3 < v14) {
                return (false, arg0, 0, 0, 0)
            };
            arg3 - v14
        } else {
            let v18 = div_round_u256((v14 as u256) * v2, 1000000 - v2, true);
            if (v18 > 18446744073709551615) {
                return (false, arg0, 0, 0, 0)
            };
            (v18 as u64)
        };
        (true, v6, v14, v16, v17)
    }

    public fun grid_len(arg0: &Grid) : u64 {
        0x1::vector::length<u64>(&arg0.amounts)
    }

    public fun grid_outputs(arg0: &Grid) : (vector<u64>, vector<u64>) {
        (arg0.inputs, arg0.amounts)
    }

    public fun is_alive(arg0: &Grid, arg1: u64) : bool {
        *0x1::vector::borrow<bool>(&arg0.alive, arg1)
    }

    public fun kriya_v2_stable_out(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else {
            arg6 == 0
        };
        if (v0) {
            return 0
        };
        if ((arg4 as u256) >= 1000000 || (arg3 as u256) >= 1000000) {
            return 0
        };
        let v1 = arg0 - (((arg0 as u256) * (arg4 as u256) / 1000000) as u64);
        let v2 = v1 - (((v1 as u256) * (arg3 as u256) / 1000000) as u64);
        if (v2 == 0) {
            return 0
        };
        let v3 = (arg1 as u256) * 1000000000 / (arg5 as u256);
        let v4 = (arg2 as u256) * 1000000000 / (arg6 as u256);
        let v5 = (v2 as u256) * 1000000000 / (arg5 as u256);
        let v6 = 0;
        loop {
            let v7 = if (v3 > 1000000000000000000) {
                true
            } else if (v4 > 1000000000000000000) {
                true
            } else {
                v5 > 1000000000000000000
            };
            if (v7 && v6 < 64) {
                v3 = v3 >> 4;
                v4 = v4 >> 4;
                v5 = v5 >> 4;
                v6 = v6 + 4;
            } else {
                break
            };
        };
        let v8 = if (v3 == 0) {
            true
        } else if (v4 == 0) {
            true
        } else {
            v5 == 0
        };
        if (v8) {
            return 0
        };
        let v9 = v3 * v4 * v4 * v4 + v3 * v3 * v3 * v4;
        let v10 = v3 + v5;
        let v11 = v10 * v10 * v10;
        let v12 = v4;
        let v13 = 0;
        while (v13 < 128) {
            let v14 = v12 * v12;
            let v15 = v10 * v14 * v12 + v11 * v12;
            let v16 = 3 * v10 * v14 + v11;
            if (v16 == 0) {
                break
            };
            let v17 = if (v15 < v9) {
                let v18 = (v9 - v15) / v16 + 1;
                v12 = v12 + v18;
                v18
            } else {
                let v19 = (v15 - v9) / v16;
                let v20 = if (v12 >= v19) {
                    v12 - v19
                } else {
                    0
                };
                v12 = v20;
                v19
            };
            if (v17 <= 1) {
                break
            };
            v13 = v13 + 1;
        };
        if (v4 <= v12) {
            return 0
        };
        let v21 = (v4 - v12 << v6) * (arg6 as u256) / 1000000000;
        if (v21 > (arg2 as u256)) {
            arg2
        } else {
            (v21 as u64)
        }
    }

    public fun kriya_v2_uncorrelated_out(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        let v0 = (arg3 as u256) + (arg4 as u256);
        let v1 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            v0 >= 1000000
        };
        if (v1) {
            return 0
        };
        let v2 = (arg0 as u256) * (1000000 - v0);
        let v3 = v2 * (arg2 as u256) / ((arg1 as u256) * 1000000 + v2);
        if (v3 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v3 as u64)
        }
    }

    public fun mark_all_dead(arg0: &mut Grid) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            *0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0) = 0;
            *0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0) = false;
            v0 = v0 + 1;
        };
    }

    public fun mark_dead(arg0: &mut Grid, arg1: u64) {
        *0x1::vector::borrow_mut<u64>(&mut arg0.amounts, arg1) = 0;
        *0x1::vector::borrow_mut<bool>(&mut arg0.alive, arg1) = false;
    }

    public fun new_adaptive_grid(arg0: u64, arg1: vector<u64>) : Grid {
        let v0 = 0x1::vector::length<u64>(&arg1);
        assert!(v0 > 0, 408);
        let v1 = 0x1::vector::empty<u64>();
        let v2 = 0x1::vector::empty<u64>();
        let v3 = 0x1::vector::empty<bool>();
        let v4 = 0;
        while (v4 < v0) {
            let v5 = (arg0 as u128) * (*0x1::vector::borrow<u64>(&arg1, v4) as u128) / 10000;
            let v6 = if (v5 > 18446744073709551615) {
                (18446744073709551615 as u64)
            } else {
                (v5 as u64)
            };
            0x1::vector::push_back<u64>(&mut v1, v6);
            0x1::vector::push_back<u64>(&mut v2, v6);
            0x1::vector::push_back<bool>(&mut v3, v6 > 0);
            v4 = v4 + 1;
        };
        Grid{
            inputs  : v1,
            amounts : v2,
            alive   : v3,
        }
    }

    public fun new_grid(arg0: vector<u64>) : Grid {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 > 0, 408);
        let v1 = 0x1::vector::empty<u64>();
        let v2 = 0x1::vector::empty<bool>();
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<u64>(&arg0, v3);
            0x1::vector::push_back<u64>(&mut v1, v4);
            0x1::vector::push_back<bool>(&mut v2, v4 > 0);
            v3 = v3 + 1;
        };
        Grid{
            inputs  : arg0,
            amounts : v1,
            alive   : v2,
        }
    }

    public fun pick_best_of_two(arg0: &Grid, arg1: &Grid, arg2: u64) : (u64, u64) {
        let (v0, v1) = best_candidate(arg0);
        let (v2, v3) = best_candidate(arg1);
        if (v1 >= v3) {
            let v6 = if (v0 > 0) {
                if (v1 > 0) {
                    v1 >= arg2
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v6, 409);
            (v0, 0)
        } else {
            let v7 = if (v2 > 0) {
                if (v3 > 0) {
                    v3 >= arg2
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v7, 409);
            (0, v2)
        }
    }

    public fun pick_optimal(arg0: &Grid, arg1: u64) : u64 {
        let (v0, v1) = best_candidate(arg0);
        let v2 = if (v0 > 0) {
            if (v1 > 0) {
                v1 >= arg1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 409);
        v0
    }

    fun pow10_u256(arg0: u8) : u256 {
        if (arg0 > 18) {
            return 0
        };
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    public fun quote_constant_product(arg0: &mut Grid, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = (arg1 as u128);
        let v1 = (arg2 as u128);
        let v2 = if ((arg3 as u128) >= 10000) {
            0
        } else {
            10000 - (arg3 as u128)
        };
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v4 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v3);
            if (*v4) {
                let v5 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v3);
                let v6 = if (*v5 == 0) {
                    true
                } else if (v0 == 0) {
                    true
                } else if (v1 == 0) {
                    true
                } else {
                    v2 == 0
                };
                if (v6) {
                    *v5 = 0;
                    *v4 = false;
                } else {
                    let v7 = (*v5 as u128) * v2;
                    let v8 = v7 * v1 / (v0 * 10000 + v7);
                    let v9 = if (v8 > 18446744073709551615) {
                        (18446744073709551615 as u64)
                    } else {
                        (v8 as u64)
                    };
                    *v5 = v9;
                    if (v9 == 0) {
                        *v4 = false;
                    };
                };
            };
            v3 = v3 + 1;
        };
    }

    public fun safe_add_liquidity(arg0: u128, arg1: bool, arg2: u128) : (bool, u128) {
        if (arg1) {
            if (arg0 < arg2) {
                (false, 0)
            } else {
                (true, arg0 - arg2)
            }
        } else {
            let v2 = (arg0 as u256) + (arg2 as u256);
            if (v2 > 340282366920938463463374607431768211455) {
                (false, 0)
            } else {
                (true, (v2 as u128))
            }
        }
    }

    public fun set_amount_at(arg0: &mut Grid, arg1: u64, arg2: u64) {
        *0x1::vector::borrow_mut<u64>(&mut arg0.amounts, arg1) = arg2;
        if (arg2 == 0) {
            *0x1::vector::borrow_mut<bool>(&mut arg0.alive, arg1) = false;
        };
    }

    public fun suidex_compute_out(arg0: u64, arg1: u256, arg2: u256) : u64 {
        let v0 = if (arg0 < 1000) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 == 0
        };
        if (v0) {
            return 0
        };
        let v1 = (arg0 as u256) * ((10000 as u256) - 30);
        if (v1 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 / arg2) {
            return 0
        };
        let v2 = arg1 * (10000 as u256);
        if (v2 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 - v1) {
            return 0
        };
        let v3 = v1 * arg2 / (v2 + v1);
        if (v3 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v3 as u64)
        }
    }

    fun turbos_amount_a_delta_safe(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : (bool, u128) {
        let (v0, v1) = if (arg0 > arg1) {
            (arg1, arg0)
        } else {
            (arg0, arg1)
        };
        if (v0 == 0) {
            return (false, 0)
        };
        if (v0 == v1 || arg2 == 0) {
            return (true, 0)
        };
        let v2 = (arg2 as u256) << 64;
        let v3 = ((v1 - v0) as u256);
        if (v2 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 / v3) {
            return (false, 0)
        };
        let v4 = if (arg3) {
            div_round_u256(div_round_u256(v2 * v3, (v1 as u256), true), (v0 as u256), true)
        } else {
            v2 * v3 / (v1 as u256) / (v0 as u256)
        };
        if (v4 > 340282366920938463463374607431768211455) {
            (false, 0)
        } else {
            (true, (v4 as u128))
        }
    }

    fun turbos_amount_b_delta_safe(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : (bool, u128) {
        let (v0, v1) = if (arg0 > arg1) {
            (arg1, arg0)
        } else {
            (arg0, arg1)
        };
        if (v0 == v1 || arg2 == 0) {
            return (true, 0)
        };
        let v2 = div_round_u256((arg2 as u256) * ((v1 - v0) as u256), 18446744073709551616, arg3);
        if (v2 > 340282366920938463463374607431768211455) {
            (false, 0)
        } else {
            (true, (v2 as u128))
        }
    }

    fun turbos_amount_delta_safe(arg0: u128, arg1: u128, arg2: u128, arg3: bool, arg4: bool) : (bool, u128) {
        if (arg3) {
            turbos_amount_a_delta_safe(arg0, arg1, arg2, arg4)
        } else {
            turbos_amount_b_delta_safe(arg0, arg1, arg2, arg4)
        }
    }

    public fun turbos_compute_swap_step(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u32) : (bool, u128, u128, u128, u128) {
        let v0 = if (arg2 == 0) {
            true
        } else if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            (arg4 as u256) >= 1000000
        };
        if (v0) {
            return (false, arg0, 0, 0, 0)
        };
        let v1 = arg0 >= arg1;
        let v2 = (arg4 as u256);
        let v3 = (((arg3 as u256) * (1000000 - v2) / 1000000) as u128);
        let (v4, v5) = turbos_amount_delta_safe(arg0, arg1, arg2, v1, true);
        if (!v4) {
            return (false, arg0, 0, 0, 0)
        };
        let v6 = if (v3 >= v5) {
            arg1
        } else if (v1) {
            if (v3 == 0) {
                arg0
            } else {
                let v7 = (arg2 as u256) * (arg0 as u256);
                if (v7 > 6277101735386680763835789423207666416102355444464034512895) {
                    return (false, arg0, 0, 0, 0)
                };
                let v8 = (arg2 as u256) << 64;
                let v9 = (v3 as u256) * (arg0 as u256);
                if (v8 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 - v9) {
                    return (false, arg0, 0, 0, 0)
                };
                let v10 = div_round_u256(v7 << 64, v8 + v9, true);
                if (v10 < (4295048016 as u256) || v10 > (79226673515401279992447579055 as u256)) {
                    return (false, arg0, 0, 0, 0)
                };
                (v10 as u128)
            }
        } else {
            let v11 = (arg0 as u256) + ((v3 as u256) << 64) / (arg2 as u256);
            if (v11 < (4295048016 as u256) || v11 > (79226673515401279992447579055 as u256)) {
                return (false, arg0, 0, 0, 0)
            };
            (v11 as u128)
        };
        let v12 = v6 == arg1;
        let (v13, v14) = turbos_amount_delta_safe(arg0, v6, arg2, !v1, false);
        if (!v13) {
            return (false, arg0, 0, 0, 0)
        };
        let (v15, v16) = if (v12) {
            (true, v5)
        } else {
            turbos_amount_delta_safe(arg0, v6, arg2, v1, true)
        };
        if (!v15) {
            return (false, arg0, 0, 0, 0)
        };
        let v17 = if (!v12) {
            if (arg3 < v16) {
                return (false, arg0, 0, 0, 0)
            };
            arg3 - v16
        } else {
            let v18 = div_round_u256((v16 as u256) * v2, 1000000 - v2, true);
            if (v18 > 340282366920938463463374607431768211455) {
                return (false, arg0, 0, 0, 0)
            };
            (v18 as u128)
        };
        (true, v6, v16, v14, v17)
    }

    // decompiled from Move bytecode v6
}

