module 0x34b86b3dd467e38aa1744bd2836d5818feb50bcea960e1d4c23a11a04da3f4c5::clmm_b {
    fun clamp_max_segs(arg0: u64) : u64 {
        if (arg0 == 0) {
            1
        } else if (arg0 > 16) {
            16
        } else {
            arg0
        }
    }

    public fun curve_b5_clmm<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg1);
        let v2 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::tick_index_current<T0, T1>(arg1);
        let v3 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg1);
        let v4 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::swap_fee_rate<T0, T1>(arg1);
        let v5 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::tick_spacing<T0, T1>(arg1);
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
        let v9 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::borrow_tick_bitmap<T0, T1>(arg1);
        let v10 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::borrow_ticks<T0, T1>(arg1);
        let v11 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick_math::min_tick();
        let v12 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick_math::max_tick();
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
                let (v15, v16) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick_bitmap::next_initialized_tick_within_one_word(v9, v2, v5, arg2);
                let v17 = v16;
                let v18 = v15;
                let v19 = false;
                if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::lt(v15, v11)) {
                    v18 = v11;
                    v17 = false;
                    v19 = true;
                } else if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::gt(v15, v12)) {
                    v18 = v12;
                    v17 = false;
                    v19 = true;
                };
                let v20 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick_math::get_sqrt_price_at_tick(v18);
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
                        let v23 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick::get_liquidity_net(v10, v18);
                        let v24 = v23;
                        if (arg2) {
                            v24 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i128::neg(v23);
                        };
                        let (v25, v26) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v3, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i128::is_neg(v24), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i128::abs_u128(v24));
                        if (!v25) {
                            break
                        };
                        v3 = v26;
                    };
                    let v27 = if (arg2) {
                        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::sub(v18, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::from(1))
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

    public fun curve_ferra<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::liquidity<T0, T1>(arg1);
        let v3 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::fee_rate<T0, T1>(arg1);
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
        let v7 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::tick_manager<T0, T1>(arg1);
        let v8 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::tick::first_score_for_swap(v7, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::current_tick_index<T0, T1>(arg1), arg2);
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
                if (!0xec79d3636f0dc48e0aa8977322f62370cf39d0894642f4c1ceceab372ffb11c7::option_u64::is_some(&v8)) {
                    break
                };
                v9 = v9 + 1;
                let (v11, v12) = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::tick::borrow_tick_for_swap(v7, 0xec79d3636f0dc48e0aa8977322f62370cf39d0894642f4c1ceceab372ffb11c7::option_u64::borrow(&v8), arg2);
                v8 = v12;
                let v13 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::tick::sqrt_price(v11);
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
                    let v16 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::tick::liquidity_net(v11);
                    let v17 = v16;
                    if (arg2) {
                        v17 = 0x7817e0a3dfcbf204d0bebe98b8853771bcff308982c2af4e3ff4f5730ae926a7::i128::neg(v16);
                    };
                    let (v18, v19) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v2, 0x7817e0a3dfcbf204d0bebe98b8853771bcff308982c2af4e3ff4f5730ae926a7::i128::is_neg(v17), 0x7817e0a3dfcbf204d0bebe98b8853771bcff308982c2af4e3ff4f5730ae926a7::i128::abs_u128(v17));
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

    public fun curve_flowx_v3<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: bool, arg4: u128, arg5: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg1, arg2);
        if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::is_locked<T0, T1>(v1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v2 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v1);
        let v3 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_index_current<T0, T1>(v1);
        let v4 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v1);
        let v5 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_fee_rate<T0, T1>(v1);
        let v6 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_spacing<T0, T1>(v1);
        let v7 = normalize_limit(arg3, arg4);
        let v8 = arg3 && v2 > v7 || v2 < v7;
        let v9 = if (v2 == 0) {
            true
        } else if (v6 == 0) {
            true
        } else if (v5 >= 1000000) {
            true
        } else {
            !v8
        };
        if (v9) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v10 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_tick_bitmap<T0, T1>(v1);
        let v11 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_ticks<T0, T1>(v1);
        let v12 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::min_tick();
        let v13 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::max_tick();
        let v14 = 0;
        loop {
            let v15 = if (v14 < 32) {
                if (0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::curve_len(&v0) < clamp_max_segs(arg5)) {
                    v2 != v7
                } else {
                    false
                }
            } else {
                false
            };
            if (v15) {
                v14 = v14 + 1;
                let (v16, v17) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_bitmap::next_initialized_tick_within_one_word(v10, v3, v6, arg3);
                let v18 = v17;
                let v19 = v16;
                let v20 = false;
                if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::lt(v16, v12)) {
                    v19 = v12;
                    v18 = false;
                    v20 = true;
                } else if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::gt(v16, v13)) {
                    v19 = v13;
                    v18 = false;
                    v20 = true;
                };
                let v21 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::get_sqrt_price_at_tick(v19);
                let v22 = if (arg3) {
                    if (v21 < v7) {
                        v7
                    } else {
                        v21
                    }
                } else if (v21 > v7) {
                    v7
                } else {
                    v21
                };
                let v23 = arg3 && v22 <= v2 || v22 >= v2;
                if (!v23) {
                    break
                };
                if (v4 > 0 && v22 != v2) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_clmm_segment(&mut v0, v4, v2, v22, v5, arg3);
                };
                v2 = v22;
                if (v20 || v22 == v7 && v22 != v21) {
                    break
                };
                if (v22 == v21) {
                    if (v18) {
                        let v24 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick::get_liquidity_net(v11, v19);
                        let v25 = v24;
                        if (arg3) {
                            v25 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::neg(v24);
                        };
                        let (v26, v27) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v4, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::is_neg(v25), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::abs_u128(v25));
                        if (!v26) {
                            break
                        };
                        v4 = v27;
                    };
                    let v28 = if (arg3) {
                        0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::sub(v19, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::from(1))
                    } else {
                        v19
                    };
                    v3 = v28;
                } else {
                    break
                };
            } else {
                break
            };
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun curve_fullsail<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::liquidity<T0, T1>(arg1);
        let v3 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::fee_rate<T0, T1>(arg1);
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
        let v7 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::tick_manager<T0, T1>(arg1);
        let v8 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::first_score_for_swap(v7, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_tick_index<T0, T1>(arg1), arg2);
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
                if (!0x2d8a7d4c585f1c20758f9b2c500477e1be35e178e79efb6ddf9d14a0dceff211::option_u64::is_some(&v8)) {
                    break
                };
                v9 = v9 + 1;
                let (v11, v12) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::borrow_tick_for_swap(v7, 0x2d8a7d4c585f1c20758f9b2c500477e1be35e178e79efb6ddf9d14a0dceff211::option_u64::borrow(&v8), arg2);
                v8 = v12;
                let v13 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::sqrt_price(v11);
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
                    let v16 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::liquidity_net(v11);
                    let v17 = v16;
                    if (arg2) {
                        v17 = 0x6b904ae739b2baad330aae14991abcd3b7354d3dc3db72507ed8dabeeb7a36de::i128::neg(v16);
                    };
                    let (v18, v19) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v2, 0x6b904ae739b2baad330aae14991abcd3b7354d3dc3db72507ed8dabeeb7a36de::i128::is_neg(v17), 0x6b904ae739b2baad330aae14991abcd3b7354d3dc3db72507ed8dabeeb7a36de::i128::abs_u128(v17));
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

    public fun curve_kriya_v3<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::sqrt_price<T0, T1>(arg1);
        let v2 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::tick_index_current<T0, T1>(arg1);
        let v3 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::liquidity<T0, T1>(arg1);
        let v4 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::swap_fee_rate<T0, T1>(arg1);
        let v5 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::tick_spacing<T0, T1>(arg1);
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
        let v9 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::borrow_tick_bitmap<T0, T1>(arg1);
        let v10 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::borrow_ticks<T0, T1>(arg1);
        let v11 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_math::min_tick();
        let v12 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_math::max_tick();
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
                let (v15, v16) = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_bitmap::next_initialized_tick_within_one_word(v9, v2, v5, arg2);
                let v17 = v16;
                let v18 = v15;
                let v19 = false;
                if (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::lt(v15, v11)) {
                    v18 = v11;
                    v17 = false;
                    v19 = true;
                } else if (0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::gt(v15, v12)) {
                    v18 = v12;
                    v17 = false;
                    v19 = true;
                };
                let v20 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_math::get_sqrt_price_at_tick(v18);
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
                        let v23 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick::get_liquidity_net(v10, v18);
                        let v24 = v23;
                        if (arg2) {
                            v24 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i128::neg(v23);
                        };
                        let (v25, v26) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v3, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i128::is_neg(v24), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i128::abs_u128(v24));
                        if (!v25) {
                            break
                        };
                        v3 = v26;
                    };
                    let v27 = if (arg2) {
                        0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::sub(v18, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::from(1))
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

    public fun curve_magma<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg1);
        let v3 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1);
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
        let v7 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::tick_manager<T0, T1>(arg1);
        let v8 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::first_score_for_swap(v7, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_tick_index<T0, T1>(arg1), arg2);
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
                if (!0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::is_some(&v8)) {
                    break
                };
                v9 = v9 + 1;
                let (v11, v12) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::borrow_tick_for_swap(v7, 0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::borrow(&v8), arg2);
                v8 = v12;
                let v13 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::sqrt_price(v11);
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
                    let v16 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::liquidity_net(v11);
                    let v17 = v16;
                    if (arg2) {
                        v17 = 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::neg(v16);
                    };
                    let (v18, v19) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v2, 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::is_neg(v17), 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::abs_u128(v17));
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

    public fun curve_turbos<T0, T1, T2>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (!0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1);
        let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_current_index<T0, T1, T2>(arg1);
        let v3 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1);
        let v4 = (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1) as u64);
        let v5 = normalize_limit(arg2, arg3);
        let v6 = arg2 && v1 > v5 || v1 < v5;
        let v7 = if (v1 == 0) {
            true
        } else if (v4 >= 1000000) {
            true
        } else {
            !v6
        };
        if (v7) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v8 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::neg_from(443636);
        let v9 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(443636);
        let v10 = 0;
        loop {
            let v11 = if (v10 < 32) {
                if (0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::curve_len(&v0) < clamp_max_segs(arg4)) {
                    v1 != v5
                } else {
                    false
                }
            } else {
                false
            };
            if (v11) {
                if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v2, v8) || 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v2, v9)) {
                    break
                };
                v10 = v10 + 1;
                let (v12, v13) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::next_initialized_tick_within_one_word<T0, T1, T2>(arg1, v2, arg2);
                let v14 = v13;
                let v15 = v12;
                let v16 = false;
                if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v12, v8)) {
                    v15 = v8;
                    v14 = false;
                    v16 = true;
                } else if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v12, v9)) {
                    v15 = v9;
                    v14 = false;
                    v16 = true;
                };
                let v17 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v15);
                let v18 = if (arg2) {
                    if (v17 < v5) {
                        v5
                    } else {
                        v17
                    }
                } else if (v17 > v5) {
                    v5
                } else {
                    v17
                };
                let v19 = arg2 && v18 <= v1 || v18 >= v1;
                if (!v19) {
                    break
                };
                if (v3 > 0 && v18 != v1) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_clmm_segment(&mut v0, v3, v1, v18, v4, arg2);
                };
                v1 = v18;
                if (v16 || v18 == v5 && v18 != v17) {
                    break
                };
                if (v18 == v17) {
                    if (v14) {
                        let v20 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick_liquidity_net(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick<T0, T1, T2>(arg1, v15));
                        let v21 = v20;
                        if (arg2) {
                            v21 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::neg(v20);
                        };
                        let (v22, v23) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::safe_add_liquidity(v3, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::is_neg(v21), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::abs_u128(v21));
                        if (!v22) {
                            break
                        };
                        v3 = v23;
                    };
                    let v24 = if (arg2) {
                        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::sub(v15, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(1))
                    } else {
                        v15
                    };
                    v2 = v24;
                } else {
                    break
                };
            } else {
                break
            };
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun gate_b5_clmm<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool) {
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg1), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::swap_fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_ferra<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg2: bool) {
        if (0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::current_sqrt_price<T0, T1>(arg1), 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_flowx_v3<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: bool) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg1, arg2);
        if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::is_locked<T0, T1>(v0)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v0), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_fee_rate<T0, T1>(v0), arg3);
    }

    public fun gate_fullsail<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg2: bool) {
        if (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_sqrt_price<T0, T1>(arg1), 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_kriya_v3<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: bool) {
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::sqrt_price<T0, T1>(arg1), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::swap_fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_magma<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: bool) {
        if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::is_pause<T0, T1>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1), arg2);
    }

    public fun gate_turbos<T0, T1, T2>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool) {
        if (!0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1), (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1) as u64), arg2);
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

