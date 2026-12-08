module 0xb9e0ad895ad39125ef02c0080999088251d3f8defef1134de98a664aac2fab1c::clmm {
    public fun quote_b5_clmm<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, v1);
                    if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_specified(&v2) > 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_bluefin<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v1, arg3);
                    if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v2)) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_cetus<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                    if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2)) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_deepbook<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        quote_deepbook_v2<T0, T1>(arg0, arg1, arg2, false, arg3, arg4);
    }

    public fun quote_deepbook_v2<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                let v2 = v1;
                if (arg4 > 0 && (arg4 as u128) < 10000) {
                    v2 = (((v1 as u128) * (10000 - (arg4 as u128)) / 10000) as u64);
                };
                if (v2 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else if (arg2) {
                    let v3 = if (arg3) {
                        let (_, v5, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg1, v2, arg5);
                        v5
                    } else {
                        let (_, v8, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, v2, arg5);
                        v8
                    };
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, v3);
                } else {
                    let v10 = if (arg3) {
                        let (v11, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg1, v2, arg5);
                        v11
                    } else {
                        let (v14, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, v2, arg5);
                        v14
                    };
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, v10);
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_ferra_clmm<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                    if (0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculated_swap_result_is_exceed(&v2)) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::calculated_swap_result_amount_out(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_flowx_v3<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: bool, arg4: u128) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg1, arg2);
        if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::is_locked<T0, T1>(v0)) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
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
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v8 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_tick_bitmap<T0, T1>(v0);
        let v9 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_ticks<T0, T1>(v0);
        let v10 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::min_tick();
        let v11 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::max_tick();
        let v12 = 0;
        while (v12 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v12)) {
                let v13 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v12);
                if (v13 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v12);
                } else {
                    let v14 = v13;
                    let v15 = 0;
                    let v16 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_index_current<T0, T1>(v0);
                    let v17 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v0);
                    let v18 = 0;
                    let v19 = true;
                    while (v14 != 0 && v1 != arg4) {
                        if (v18 >= 128) {
                            v19 = false;
                            break
                        };
                        v18 = v18 + 1;
                        let v20 = v1;
                        let (v21, v22) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_bitmap::next_initialized_tick_within_one_word(v8, v16, v3, arg3);
                        let v23 = v22;
                        let v24 = v21;
                        if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::lt(v21, v10)) {
                            v24 = v10;
                            v23 = false;
                        } else if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::gt(v21, v11)) {
                            v24 = v11;
                            v23 = false;
                        };
                        let v25 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::get_sqrt_price_at_tick(v24);
                        let v26 = if (arg3) {
                            if (v25 > arg4) {
                                v25
                            } else {
                                arg4
                            }
                        } else if (v25 < arg4) {
                            v25
                        } else {
                            arg4
                        };
                        let (v27, v28, v29, v30, v31) = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::flowx_compute_swap_step(v1, v26, v17, v14, v2, v4, v5);
                        if (!v27) {
                            v19 = false;
                            break
                        };
                        v1 = v28;
                        let v32 = (v29 as u128) + (v31 as u128);
                        if (v32 > (v14 as u128)) {
                            v19 = false;
                            break
                        };
                        v14 = v14 - (v32 as u64);
                        let v33 = v15 + (v30 as u128);
                        v15 = v33;
                        if (v33 > 18446744073709551615) {
                            v19 = false;
                            break
                        };
                        if (v28 == v25) {
                            if (v23) {
                                let v34 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick::get_liquidity_net(v9, v24);
                                let v35 = v34;
                                if (arg3) {
                                    v35 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::neg(v34);
                                };
                                let (v36, v37) = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::safe_add_liquidity(v17, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::is_neg(v35), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::abs_u128(v35));
                                if (!v36) {
                                    v19 = false;
                                    break
                                };
                                v17 = v37;
                            };
                            let v38 = if (arg3) {
                                0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::sub(v24, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::from(1))
                            } else {
                                v24
                            };
                            v16 = v38;
                            continue
                        };
                        if (v28 != v20) {
                            v16 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::get_tick_at_sqrt_price(v28);
                        };
                    };
                    let v39 = if (!v19) {
                        true
                    } else if (v14 > 0) {
                        true
                    } else if (v15 == 0) {
                        true
                    } else {
                        v15 > 18446744073709551615
                    };
                    if (v39) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v12);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v12, (v15 as u64));
                    };
                };
            };
            v12 = v12 + 1;
        };
    }

    public fun quote_fullsail<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg2: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: bool) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, v1);
                    if (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_is_exceed(&v2)) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_amount_out(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_kriya_v3<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, v1);
                    if (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::get_state_amount_specified(&v2) > 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::trade::get_state_amount_calculated(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_magma<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: bool) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, v1);
                    if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_is_exceed(&v2)) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_amount_out(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_magma_v2<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::is_pause<T0, T1>(arg1)) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v0 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1);
        let v1 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1);
        let v2 = arg2 && arg3 < v0 && arg3 >= 4295048016 || arg3 > v0 && arg3 <= 79226673515401279992447579055;
        let v3 = if (v0 == 0) {
            true
        } else if ((v1 as u256) >= 1000000) {
            true
        } else {
            !v2
        };
        if (v3) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::tick_manager<T0, T1>(arg1);
        let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::first_score_for_swap(v4, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_tick_index<T0, T1>(arg1), arg2);
        let v6 = 0;
        while (v6 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v6)) {
                let v7 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v6);
                if (v7 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v6);
                } else {
                    let v8 = v7;
                    let v9 = 0;
                    let v10 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg1);
                    let v5 = v5;
                    let v11 = 0;
                    let v12 = true;
                    while (v8 > 0 && v0 != arg3) {
                        if (v11 >= 128 || !0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::is_some(&v5)) {
                            v12 = false;
                            break
                        };
                        v11 = v11 + 1;
                        let (v13, v14) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::borrow_tick_for_swap(v4, 0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::borrow(&v5), arg2);
                        v5 = v14;
                        let v15 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::sqrt_price(v13);
                        let v16 = if (arg2) {
                            if (v15 < arg3) {
                                arg3
                            } else {
                                v15
                            }
                        } else if (v15 > arg3) {
                            arg3
                        } else {
                            v15
                        };
                        let v17 = arg2 && v16 <= v0 || v16 >= v0;
                        if (!v17) {
                            v12 = false;
                            break
                        };
                        let (v18, v19, v20, v21, v22) = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::flowx_compute_swap_step(v0, v16, v10, v8, v1, 4295048016, 79226673515401279992447579055);
                        if (!v18) {
                            v12 = false;
                            break
                        };
                        v0 = v19;
                        let v23 = (v20 as u128) + (v22 as u128);
                        if (v23 > (v8 as u128)) {
                            v12 = false;
                            break
                        };
                        v8 = v8 - (v23 as u64);
                        let v24 = v9 + (v21 as u128);
                        v9 = v24;
                        if (v24 > 18446744073709551615) {
                            v12 = false;
                            break
                        };
                        if (v19 == v15) {
                            let v25 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::liquidity_net(v13);
                            let v26 = v25;
                            if (arg2) {
                                v26 = 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::neg(v25);
                            };
                            let (v27, v28) = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::safe_add_liquidity(v10, 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::is_neg(v26), 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::abs_u128(v26));
                            if (!v27) {
                                v12 = false;
                                break
                            };
                            v10 = v28;
                            continue
                        };
                    };
                    let v29 = if (!v12) {
                        true
                    } else if (v8 > 0) {
                        true
                    } else if (v9 == 0) {
                        true
                    } else {
                        v9 > 18446744073709551615
                    };
                    if (v29) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v6);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v6, (v9 as u64));
                    };
                };
            };
            v6 = v6 + 1;
        };
    }

    public fun quote_mmt<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, v1);
                    if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v2) > 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v2));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_turbos<T0, T1, T2>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: u128) {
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
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v5 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::neg_from(443636);
        let v6 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(443636);
        let v7 = 0;
        while (v7 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v7)) {
                let v8 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v7);
                if (v8 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v7);
                } else {
                    let v9 = (v8 as u128);
                    let v10 = 0;
                    let v11 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_current_index<T0, T1, T2>(arg1);
                    let v12 = v1;
                    let v13 = 0;
                    let v14 = true;
                    while (v9 != 0 && v0 != arg3) {
                        if (v13 >= 128 || v12 == 0) {
                            v14 = false;
                            break
                        };
                        if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v11, v5) || 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v11, v6)) {
                            v14 = false;
                            break
                        };
                        v13 = v13 + 1;
                        let v15 = v0;
                        let (v16, v17) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::next_initialized_tick_within_one_word<T0, T1, T2>(arg1, v11, arg2);
                        let v18 = v17;
                        let v19 = v16;
                        if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v16, v5)) {
                            v19 = v5;
                            v18 = false;
                        } else if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v16, v6)) {
                            v19 = v6;
                            v18 = false;
                        };
                        let v20 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v19);
                        let v21 = if (arg2) {
                            if (v20 < arg3) {
                                arg3
                            } else {
                                v20
                            }
                        } else if (v20 > arg3) {
                            arg3
                        } else {
                            v20
                        };
                        let (v22, v23, v24, v25, v26) = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::turbos_compute_swap_step(v0, v21, v12, v9, v2);
                        if (!v22) {
                            v14 = false;
                            break
                        };
                        v0 = v23;
                        let v27 = (v24 as u256) + (v26 as u256);
                        if (v27 > (v9 as u256)) {
                            v14 = false;
                            break
                        };
                        v9 = v9 - (v27 as u128);
                        let v28 = (v10 as u256) + (v25 as u256);
                        if (v28 > 18446744073709551615) {
                            v14 = false;
                            break
                        };
                        v10 = (v28 as u128);
                        if (v23 == v20) {
                            if (v18) {
                                let v29 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick_liquidity_net(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick<T0, T1, T2>(arg1, v19));
                                let v30 = v29;
                                if (arg2) {
                                    v30 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::neg(v29);
                                };
                                let (v31, v32) = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::safe_add_liquidity(v12, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::is_neg(v30), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::abs_u128(v30));
                                if (!v31) {
                                    v14 = false;
                                    break
                                };
                                v12 = v32;
                            };
                            let v33 = if (arg2) {
                                0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::sub(v19, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(1))
                            } else {
                                v19
                            };
                            v11 = v33;
                        } else if (v23 != v15) {
                            v11 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::tick_index_from_sqrt_price(v23);
                        };
                        if (v12 == 0) {
                            v14 = false;
                            break
                        };
                    };
                    let v34 = if (!v14) {
                        true
                    } else if (v9 > 0) {
                        true
                    } else if (v10 == 0) {
                        true
                    } else {
                        v10 > 18446744073709551615
                    };
                    if (v34) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v7);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v7, (v10 as u64));
                    };
                };
            };
            v7 = v7 + 1;
        };
    }

    // decompiled from Move bytecode v6
}

