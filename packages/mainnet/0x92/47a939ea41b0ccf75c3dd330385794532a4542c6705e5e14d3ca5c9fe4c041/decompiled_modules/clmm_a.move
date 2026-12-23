module 0x9247a939ea41b0ccf75c3dd330385794532a4542c6705e5e14d3ca5c9fe4c041::clmm_a {
    public fun build_deepbook_l2_curve(arg0: &vector<u64>, arg1: &vector<u64>, arg2: bool, arg3: bool, arg4: u64, arg5: u64) : 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::HopCurve {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = 0x1::vector::length<u64>(arg0);
        let v2 = if (v1 == 0) {
            true
        } else if (v1 != 0x1::vector::length<u64>(arg1)) {
            true
        } else {
            arg5 >= 1000000
        };
        if (v2) {
            return v0
        };
        let v3 = if (arg3) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((arg4 as u256), 1250000000, 1000000000)
        } else {
            0
        };
        let v4 = if (arg3) {
            (1000000 as u256)
        } else {
            ((1000000 - arg5) as u256)
        };
        let v5 = v1 >= 2 && (arg2 && *0x1::vector::borrow<u64>(arg0, 0) < *0x1::vector::borrow<u64>(arg0, v1 - 1) || *0x1::vector::borrow<u64>(arg0, 0) > *0x1::vector::borrow<u64>(arg0, v1 - 1));
        let v6 = 0;
        while (v6 < v1) {
            let v7 = if (v5) {
                v1 - 1 - v6
            } else {
                v6
            };
            let v8 = (*0x1::vector::borrow<u64>(arg0, v7) as u256);
            let v9 = (*0x1::vector::borrow<u64>(arg1, v7) as u256);
            if (v8 > 0 && v9 > 0) {
                let (v10, v11) = if (arg2) {
                    let v12 = if (arg3) {
                        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up(v9, 1000000000 + v3, 1000000000)
                    } else {
                        v9
                    };
                    (v12, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v9, v8, 1000000000), v4, (1000000 as u256)))
                } else {
                    let v13 = if (arg3) {
                        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up(0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v9, v8, 1000000000), 1000000000 + v3, 1000000000)
                    } else {
                        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v9, v8, 1000000000)
                    };
                    (v13, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v9, v4, (1000000 as u256)))
                };
                let v14 = if (v10 > 0) {
                    if (v11 > 0) {
                        if (v10 <= 18446744073709551615) {
                            v11 <= 18446744073709551615
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                };
                if (v14) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_segment(&mut v0, (v10 as u64), (v11 as u64));
                };
            };
            v6 = v6 + 1;
        };
        v0
    }

    fun clamp_max_segs(arg0: u64) : u64 {
        if (arg0 == 0) {
            1
        } else if (arg0 > 16) {
            16
        } else {
            arg0
        }
    }

    public fun curve_bluefin<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1);
        let v3 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg1);
        let v4 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1);
        let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_spacing<T0, T1>(arg1);
        let v6 = normalize_limit(arg2, arg3);
        let v7 = arg2 && v1 > v6 || v1 < v6;
        let v8 = if (v1 == 0) {
            true
        } else if (v5 == 0) {
            true
        } else if (v4 >= 1000000) {
            true
        } else {
            !v7
        };
        if (v8) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v9 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_manager<T0, T1>(arg1);
        let v10 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick::bitmap(v9);
        let v11 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::min_tick();
        let v12 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::max_tick();
        let v13 = 0;
        loop {
            let v14 = if (v13 < 32) {
                if (0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::curve_len(&v0) < clamp_max_segs(arg4)) {
                    v1 != v6
                } else {
                    false
                }
            } else {
                false
            };
            if (v14) {
                v13 = v13 + 1;
                let (v15, v16) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_bitmap::next_initialized_tick_within_one_word(v10, v2, v5, arg2);
                let v17 = v16;
                let v18 = v15;
                let v19 = false;
                if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::lt(v15, v11)) {
                    v18 = v11;
                    v17 = false;
                    v19 = true;
                } else if (0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::gt(v15, v12)) {
                    v18 = v12;
                    v17 = false;
                    v19 = true;
                };
                let v20 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::get_sqrt_price_at_tick(v18);
                let v21 = if (arg2) {
                    if (v20 < v6) {
                        v6
                    } else {
                        v20
                    }
                } else if (v20 > v6) {
                    v6
                } else {
                    v20
                };
                let v22 = arg2 && v21 <= v1 || v21 >= v1;
                if (!v22) {
                    break
                };
                if (v3 > 0 && v21 != v1) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_clmm_segment(&mut v0, v3, v1, v21, v4, arg2);
                };
                v1 = v21;
                if (v19 || v21 == v6 && v21 != v20) {
                    break
                };
                if (v21 == v20) {
                    if (v17) {
                        let v23 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick::liquidity_net(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick::get_tick_from_manager(v9, v18));
                        let v24 = v23;
                        if (arg2) {
                            v24 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::neg(v23);
                        };
                        let (v25, v26) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v3, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::is_neg(v24), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::abs_u128(v24));
                        if (!v25) {
                            break
                        };
                        v3 = v26;
                    };
                    let v27 = if (arg2) {
                        0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::sub(v18, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from(1))
                    } else {
                        v18
                    };
                    v2 = v27;
                } else {
                    break
                };
            } else {
                break
            };
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun curve_cetus<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg1);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg1);
        let v4 = normalize_limit(arg2, arg3);
        let v5 = arg2 && v1 > v4 || v1 < v4;
        let v6 = if (v1 == 0) {
            true
        } else if (v3 >= 1000000) {
            true
        } else {
            !v5
        };
        if (v6) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v7 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_manager<T0, T1>(arg1);
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::first_score_for_swap(v7, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg1), arg2);
        let v9 = 0;
        loop {
            let v10 = if (v9 < 32) {
                if (0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::curve_len(&v0) < clamp_max_segs(arg4)) {
                    v1 != v4
                } else {
                    false
                }
            } else {
                false
            };
            if (v10) {
                if (!0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_some(&v8)) {
                    break
                };
                v9 = v9 + 1;
                let (v11, v12) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::borrow_tick_for_swap(v7, 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v8), arg2);
                v8 = v12;
                let v13 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::sqrt_price(v11);
                let v14 = if (arg2) {
                    if (v13 < v4) {
                        v4
                    } else {
                        v13
                    }
                } else if (v13 > v4) {
                    v4
                } else {
                    v13
                };
                let v15 = arg2 && v14 <= v1 || v14 >= v1;
                if (!v15) {
                    break
                };
                if (v2 > 0 && v14 != v1) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_clmm_segment(&mut v0, v2, v1, v14, v3, arg2);
                };
                v1 = v14;
                if (v14 == v4 && v14 != v13) {
                    break
                };
                if (v14 == v13) {
                    let v16 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::liquidity_net(v11);
                    let v17 = v16;
                    if (arg2) {
                        v17 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::neg(v16);
                    };
                    let (v18, v19) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v2, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::is_neg(v17), 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::abs_u128(v17));
                    if (!v18) {
                        break
                    };
                    v2 = v19;
                    continue
                };
            } else {
                break
            };
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun curve_deepbook<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        let (v0, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg1);
        let (v3, v4, v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg1, clamp_max_segs(arg5), arg6);
        let v7 = v6;
        let v8 = v5;
        let v9 = v4;
        let v10 = v3;
        let v11 = if (arg2) {
            build_deepbook_l2_curve(&v10, &v9, true, arg3, v0, arg4)
        } else {
            build_deepbook_l2_curve(&v8, &v7, false, arg3, v0, arg4)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v11);
    }

    public fun curve_mmt<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg1);
        let v2 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::tick_index_current<T0, T1>(arg1);
        let v3 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg1);
        let v4 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg1);
        let v5 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::tick_spacing<T0, T1>(arg1);
        let v6 = normalize_limit(arg2, arg3);
        let v7 = arg2 && v1 > v6 || v1 < v6;
        let v8 = if (v1 == 0) {
            true
        } else if (v5 == 0) {
            true
        } else if (v4 >= 1000000) {
            true
        } else {
            !v7
        };
        if (v8) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v9 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::borrow_tick_bitmap<T0, T1>(arg1);
        let v10 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::borrow_ticks<T0, T1>(arg1);
        let v11 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_math::min_tick();
        let v12 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_math::max_tick();
        let v13 = 0;
        loop {
            let v14 = if (v13 < 32) {
                if (0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::curve_len(&v0) < clamp_max_segs(arg4)) {
                    v1 != v6
                } else {
                    false
                }
            } else {
                false
            };
            if (v14) {
                v13 = v13 + 1;
                let (v15, v16) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_bitmap::next_initialized_tick_within_one_word(v9, v2, v5, arg2);
                let v17 = v16;
                let v18 = v15;
                let v19 = false;
                if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::lt(v15, v11)) {
                    v18 = v11;
                    v17 = false;
                    v19 = true;
                } else if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::gt(v15, v12)) {
                    v18 = v12;
                    v17 = false;
                    v19 = true;
                };
                let v20 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_math::get_sqrt_price_at_tick(v18);
                let v21 = if (arg2) {
                    if (v20 < v6) {
                        v6
                    } else {
                        v20
                    }
                } else if (v20 > v6) {
                    v6
                } else {
                    v20
                };
                let v22 = arg2 && v21 <= v1 || v21 >= v1;
                if (!v22) {
                    break
                };
                if (v3 > 0 && v21 != v1) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_clmm_segment(&mut v0, v3, v1, v21, v4, arg2);
                };
                v1 = v21;
                if (v19 || v21 == v6 && v21 != v20) {
                    break
                };
                if (v21 == v20) {
                    if (v17) {
                        let v23 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick::get_liquidity_net(v10, v18);
                        let v24 = v23;
                        if (arg2) {
                            v24 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i128::neg(v23);
                        };
                        let (v25, v26) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v3, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i128::is_neg(v24), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i128::abs_u128(v24));
                        if (!v25) {
                            break
                        };
                        v3 = v26;
                    };
                    let v27 = if (arg2) {
                        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::sub(v18, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::from(1))
                    } else {
                        v18
                    };
                    v2 = v27;
                } else {
                    break
                };
            } else {
                break
            };
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun gate_bluefin<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool) {
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_cetus<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_deepbook<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        if (arg5 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        if (arg2) {
            let (v0, v1) = if (arg3) {
                let (v2, v3, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg1, arg5, arg6);
                (v2, v3)
            } else {
                let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, arg5, arg6);
                (v5, v6)
            };
            if (v0 >= arg5 || v1 == 0) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            } else {
                let v8 = if (arg3) {
                    0
                } else {
                    arg4
                };
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg5 - v0, v1, v8);
            };
        } else {
            let (v9, v10) = if (arg3) {
                let (v11, v12, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg1, arg5, arg6);
                (v11, v12)
            } else {
                let (v14, v15, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, arg5, arg6);
                (v14, v15)
            };
            if (v10 >= arg5 || v9 == 0) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            } else {
                let v17 = if (arg3) {
                    0
                } else {
                    arg4
                };
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg5 - v10, v9, v17);
            };
        };
    }

    public fun gate_mmt<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool) {
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg1), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg1), arg2);
    }

    fun normalize_limit(arg0: bool, arg1: u128) : u128 {
        if (arg1 == 0) {
            if (arg0) {
                4295048016
            } else {
                79226673515401279992447579055
            }
        } else {
            arg1
        }
    }

    // decompiled from Move bytecode v6
}

