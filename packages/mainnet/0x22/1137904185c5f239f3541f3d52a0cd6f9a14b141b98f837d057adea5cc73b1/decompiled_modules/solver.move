module 0x221137904185c5f239f3541f3d52a0cd6f9a14b141b98f837d057adea5cc73b1::solver {
    struct Grid has drop {
        inputs: vector<u64>,
        amounts: vector<u64>,
        alive: vector<bool>,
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

    fun div_round_u256(arg0: u256, arg1: u256, arg2: bool) : u256 {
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

    fun flowx_compute_swap_step(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: u64, arg5: u128, arg6: u128) : (bool, u128, u64, u64, u64) {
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

    public fun grid_outputs(arg0: &Grid) : (vector<u64>, vector<u64>) {
        (arg0.inputs, arg0.amounts)
    }

    fun mark_all_dead(arg0: &mut Grid) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            *0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0) = 0;
            *0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0) = false;
            v0 = v0 + 1;
        };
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

    public fun quote_b5_clmm<T0, T1>(arg0: &mut Grid, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                    if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_specified(&v3) > 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_bluefin<T0, T1>(arg0: &mut Grid, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, *v2, arg3);
                    if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v3)) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_cetus<T0, T1>(arg0: &mut Grid, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, *v2);
                    if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v3)) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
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

    public fun quote_deepbook<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                let v3 = *v2;
                let v4 = v3;
                if (arg3 > 0 && (arg3 as u128) < 10000) {
                    v4 = (((v3 as u128) * (10000 - (arg3 as u128)) / 10000) as u64);
                };
                if (v4 == 0) {
                    *v2 = 0;
                    *v1 = false;
                } else if (arg2) {
                    let (_, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, v4, arg4);
                    if (v6 == 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        *v2 = v6;
                    };
                } else {
                    let (v8, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, v4, arg4);
                    if (v8 == 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        *v2 = v8;
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_deepbook_v2<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                let v3 = *v2;
                let v4 = v3;
                if (arg4 > 0 && (arg4 as u128) < 10000) {
                    v4 = (((v3 as u128) * (10000 - (arg4 as u128)) / 10000) as u64);
                };
                if (v4 == 0) {
                    *v2 = 0;
                    *v1 = false;
                } else if (arg2) {
                    let v5 = if (arg3) {
                        let (_, v7, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg1, v4, arg5);
                        v7
                    } else {
                        let (_, v10, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, v4, arg5);
                        v10
                    };
                    if (v5 == 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        *v2 = v5;
                    };
                } else {
                    let v12 = if (arg3) {
                        let (v13, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg1, v4, arg5);
                        v13
                    } else {
                        let (v16, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, v4, arg5);
                        v16
                    };
                    if (v12 == 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        *v2 = v12;
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_ferra_clmm<T0, T1>(arg0: &mut Grid, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, *v2);
                    if (0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculated_swap_result_is_exceed(&v3)) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculated_swap_result_amount_out(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_flowx_v2<T0, T1>(arg0: &mut Grid, arg1: &0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::Container, arg2: bool) {
        let v0 = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::borrow_pair<T0, T1>(arg1);
        let (v1, v2) = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::get_reserves<T0, T1>(v0);
        let (v3, v4) = if (arg2) {
            (v1, v2)
        } else {
            (v2, v1)
        };
        quote_constant_product(arg0, v3, v4, 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::fee_rate<T0, T1>(v0));
    }

    public fun quote_flowx_v3<T0, T1>(arg0: &mut Grid, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: bool, arg4: u128) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg1, arg2);
        if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::is_locked<T0, T1>(v0)) {
            mark_all_dead(arg0);
            return
        };
        let v1 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v0);
        let v2 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_fee_rate<T0, T1>(v0);
        let v3 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_spacing<T0, T1>(v0);
        let v4 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::min_sqrt_price();
        let v5 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::max_sqrt_price();
        let v6 = arg3 && arg4 < v1 && arg4 > v4 || arg4 > v1 && arg4 < v5;
        let v7 = if (v3 == 0) {
            true
        } else if ((v2 as u256) >= 1000000) {
            true
        } else {
            !v6
        };
        if (v7) {
            mark_all_dead(arg0);
            return
        };
        let v8 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_tick_bitmap<T0, T1>(v0);
        let v9 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_ticks<T0, T1>(v0);
        let v10 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::min_tick();
        let v11 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::max_tick();
        let v12 = 0;
        while (v12 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v13 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v12);
            if (*v13) {
                let v14 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v12);
                if (*v14 == 0) {
                    *v13 = false;
                } else {
                    let v15 = *v14;
                    let v16 = 0;
                    let v17 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_index_current<T0, T1>(v0);
                    let v18 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v0);
                    let v19 = 0;
                    let v20 = true;
                    while (v15 != 0 && v1 != arg4) {
                        if (v19 >= 128) {
                            v20 = false;
                            break
                        };
                        v19 = v19 + 1;
                        let v21 = v1;
                        let (v22, v23) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_bitmap::next_initialized_tick_within_one_word(v8, v17, v3, arg3);
                        let v24 = v23;
                        let v25 = v22;
                        if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::lt(v22, v10)) {
                            v25 = v10;
                            v24 = false;
                        } else if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::gt(v22, v11)) {
                            v25 = v11;
                            v24 = false;
                        };
                        let v26 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::get_sqrt_price_at_tick(v25);
                        let v27 = if (arg3) {
                            if (v26 > arg4) {
                                v26
                            } else {
                                arg4
                            }
                        } else if (v26 < arg4) {
                            v26
                        } else {
                            arg4
                        };
                        let (v28, v29, v30, v31, v32) = flowx_compute_swap_step(v1, v27, v18, v15, v2, v4, v5);
                        if (!v28) {
                            v20 = false;
                            break
                        };
                        v1 = v29;
                        let v33 = (v30 as u128) + (v32 as u128);
                        if (v33 > (v15 as u128)) {
                            v20 = false;
                            break
                        };
                        v15 = v15 - (v33 as u64);
                        let v34 = v16 + (v31 as u128);
                        v16 = v34;
                        if (v34 > 18446744073709551615) {
                            v20 = false;
                            break
                        };
                        if (v29 == v26) {
                            if (v24) {
                                let v35 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick::get_liquidity_net(v9, v25);
                                let v36 = v35;
                                if (arg3) {
                                    v36 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::neg(v35);
                                };
                                let (v37, v38) = safe_add_liquidity(v18, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::is_neg(v36), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::abs_u128(v36));
                                if (!v37) {
                                    v20 = false;
                                    break
                                };
                                v18 = v38;
                            };
                            let v39 = if (arg3) {
                                0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::sub(v25, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::from(1))
                            } else {
                                v25
                            };
                            v17 = v39;
                            continue
                        };
                        if (v29 != v21) {
                            v17 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::get_tick_at_sqrt_price(v29);
                        };
                    };
                    let v40 = if (!v20) {
                        true
                    } else if (v15 > 0) {
                        true
                    } else if (v16 == 0) {
                        true
                    } else {
                        v16 > 18446744073709551615
                    };
                    if (v40) {
                        *v14 = 0;
                        *v13 = false;
                    } else {
                        *v14 = (v16 as u64);
                    };
                };
            };
            v12 = v12 + 1;
        };
    }

    public fun quote_fullsail<T0, T1>(arg0: &mut Grid, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg2: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, *v2);
                    if (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_is_exceed(&v3)) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_amount_out(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_kriya_v3<T0, T1>(arg0: &mut Grid, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                    if (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::get_state_amount_specified(&v3) > 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::get_state_amount_calculated(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_magma<T0, T1>(arg0: &mut Grid, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, *v2);
                    if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_is_exceed(&v3)) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_amount_out(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_mmt<T0, T1>(arg0: &mut Grid, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, *v2);
                    if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v3) > 0) {
                        *v2 = 0;
                        *v1 = false;
                    } else {
                        let v4 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v3);
                        *v2 = v4;
                        if (v4 == 0) {
                            *v1 = false;
                        };
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_stsui<T0>(arg0: &mut Grid, arg1: &0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v1 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v0);
            if (*v1) {
                let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v0);
                if (*v2 == 0) {
                    *v1 = false;
                } else {
                    let v3 = if (arg2) {
                        0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::sui_to_lst_mint_price<T0>(arg1, *v2)
                    } else {
                        0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::lst_to_sui_redemption_price<T0>(arg1, *v2)
                    };
                    *v2 = v3;
                    if (v3 == 0) {
                        *v1 = false;
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_turbos<T0, T1, T2>(arg0: &mut Grid, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: u128) {
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1);
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1);
        let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1);
        let v3 = arg2 && arg3 < v0 && arg3 > 4295048016 || arg3 > v0 && arg3 < 79226673515401279992447579055;
        let v4 = if (!0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1)) {
            true
        } else if (v1 == 0) {
            true
        } else if ((v2 as u256) >= 1000000) {
            true
        } else {
            !v3
        };
        if (v4) {
            mark_all_dead(arg0);
            return
        };
        let v5 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::neg_from(443636);
        let v6 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(443636);
        let v7 = 0;
        while (v7 < 0x1::vector::length<u64>(&arg0.amounts)) {
            let v8 = 0x1::vector::borrow_mut<bool>(&mut arg0.alive, v7);
            if (*v8) {
                let v9 = 0x1::vector::borrow_mut<u64>(&mut arg0.amounts, v7);
                if (*v9 == 0) {
                    *v8 = false;
                } else {
                    let v10 = (*v9 as u128);
                    let v11 = 0;
                    let v12 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_current_index<T0, T1, T2>(arg1);
                    let v13 = v1;
                    let v14 = 0;
                    let v15 = true;
                    while (v10 != 0 && v0 != arg3) {
                        if (v14 >= 128 || v13 == 0) {
                            v15 = false;
                            break
                        };
                        if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v12, v5) || 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v12, v6)) {
                            v15 = false;
                            break
                        };
                        v14 = v14 + 1;
                        let v16 = v0;
                        let (v17, v18) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::next_initialized_tick_within_one_word<T0, T1, T2>(arg1, v12, arg2);
                        let v19 = v18;
                        let v20 = v17;
                        if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v17, v5)) {
                            v20 = v5;
                            v19 = false;
                        } else if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v17, v6)) {
                            v20 = v6;
                            v19 = false;
                        };
                        let v21 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v20);
                        let v22 = if (arg2) {
                            if (v21 < arg3) {
                                arg3
                            } else {
                                v21
                            }
                        } else if (v21 > arg3) {
                            arg3
                        } else {
                            v21
                        };
                        let (v23, v24, v25, v26, v27) = turbos_compute_swap_step(v0, v22, v13, v10, v2);
                        if (!v23) {
                            v15 = false;
                            break
                        };
                        v0 = v24;
                        let v28 = (v25 as u256) + (v27 as u256);
                        if (v28 > (v10 as u256)) {
                            v15 = false;
                            break
                        };
                        v10 = v10 - (v28 as u128);
                        let v29 = (v11 as u256) + (v26 as u256);
                        if (v29 > 18446744073709551615) {
                            v15 = false;
                            break
                        };
                        v11 = (v29 as u128);
                        if (v24 == v21) {
                            if (v19) {
                                let v30 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick_liquidity_net(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick<T0, T1, T2>(arg1, v20));
                                let v31 = v30;
                                if (arg2) {
                                    v31 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::neg(v30);
                                };
                                let (v32, v33) = safe_add_liquidity(v13, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::is_neg(v31), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::abs_u128(v31));
                                if (!v32) {
                                    v15 = false;
                                    break
                                };
                                v13 = v33;
                            };
                            let v34 = if (arg2) {
                                0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::sub(v20, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(1))
                            } else {
                                v20
                            };
                            v12 = v34;
                        } else if (v24 != v16) {
                            v12 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::tick_index_from_sqrt_price(v24);
                        };
                        if (v13 == 0) {
                            v15 = false;
                            break
                        };
                    };
                    let v35 = if (!v15) {
                        true
                    } else if (v10 > 0) {
                        true
                    } else if (v11 == 0) {
                        true
                    } else {
                        v11 > 18446744073709551615
                    };
                    if (v35) {
                        *v9 = 0;
                        *v8 = false;
                    } else {
                        *v9 = (v11 as u64);
                    };
                };
            };
            v7 = v7 + 1;
        };
    }

    fun safe_add_liquidity(arg0: u128, arg1: bool, arg2: u128) : (bool, u128) {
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

    fun turbos_compute_swap_step(arg0: u128, arg1: u128, arg2: u128, arg3: u128, arg4: u32) : (bool, u128, u128, u128, u128) {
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

