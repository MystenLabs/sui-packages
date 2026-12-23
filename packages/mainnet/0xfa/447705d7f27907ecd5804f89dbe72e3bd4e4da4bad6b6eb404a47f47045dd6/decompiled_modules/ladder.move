module 0xfa447705d7f27907ecd5804f89dbe72e3bd4e4da4bad6b6eb404a47f47045dd6::ladder {
    struct Ladder has copy, drop {
        i: vector<u64>,
        a: vector<u64>,
        c: vector<u64>,
    }

    struct Book has drop {
        prices: vector<u64>,
        sizes: vector<u64>,
        at: u64,
        base: u64,
        quote: u64,
        spent: u64,
    }

    public fun aftermath<T0, T1, T2>(arg0: &mut Ladder, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>) {
        let v0 = false;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.a)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.a, v1);
            if (v2 > 0) {
                let v3 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, v2);
                if (v3 > 0) {
                    v0 = true;
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.a, v1) = v3;
            };
            v1 = v1 + 1;
        };
        assert!(v0, 1);
    }

    public fun aftermath_net<T0, T1, T2>(arg0: &mut Ladder, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg2: &0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::ProtocolFeeVault) {
        let v0 = false;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.a)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.a, v1);
            if (v2 > 0) {
                let v3 = part(v2, 0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::total_protocol_fee(arg2));
                let v4 = 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, v2 - part(v3, 0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::treasury_fee(arg2)) - part(v3, 0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::insurance_fund_fee(arg2)) - part(v3, 0x2d9316f1f1a95f6d7c85a4e690ef7c359e6649773ef2c37ad7d9857adb6bef06::vault::dev_wallet_fee(arg2)));
                if (v4 > 0) {
                    v0 = true;
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.a, v1) = v4;
            };
            v1 = v1 + 1;
        };
        assert!(v0, 1);
    }

    fun beyond(arg0: u32, arg1: bool) : u32 {
        if (!arg1) {
            arg0
        } else if (arg0 == 0) {
            4294967295
        } else {
            arg0 - 1
        }
    }

    public fun bluefin<T0, T1>(arg0: &mut Ladder, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_manager<T0, T1>(arg1);
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick::bitmap(v0);
        let (v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::coin_reserves<T0, T1>(arg1);
        let v4 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_tick_index<T0, T1>(arg1));
        let v5 = false;
        let v6 = 0;
        let v7 = v4;
        let v8 = if (arg2) {
            v3
        } else {
            v2
        };
        let v9 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1);
        let v10 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg1);
        let v11 = v10;
        let v12 = v9;
        let v13 = 0;
        let v14 = false;
        let v15 = 0;
        let v16 = 0;
        let v17 = 0;
        let v18 = if (arg2 && arg3 < v9 || arg3 > v9) {
            18446744073709551615
        } else {
            0
        };
        let v19 = false;
        let v20 = 0;
        while (v20 < 0x1::vector::length<u64>(&arg0.a)) {
            let v21 = *0x1::vector::borrow<u64>(&arg0.a, v20);
            let v22 = 0;
            if (v21 > 0 && v21 < v18) {
                if (v21 < v17) {
                    v7 = v4;
                    v12 = v9;
                    v11 = v10;
                    v17 = 0;
                    v16 = 0;
                    v14 = false;
                    v13 = 0;
                };
                loop {
                    let v23 = v21 - v17;
                    if (v23 == 0) {
                        v22 = v16;
                        break
                    };
                    if (!v14) {
                        let (v24, v25) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_bitmap::next_initialized_tick_within_one_word(v1, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v7), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_tick_spacing<T0, T1>(arg1), arg2);
                        let v26 = within(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::as_u32(v24), arg2);
                        v6 = v26;
                        v5 = v25;
                        let v27 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick_math::get_sqrt_price_at_tick(0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v26));
                        let v28 = if (arg2) {
                            if (v27 > arg3) {
                                v27
                            } else {
                                arg3
                            }
                        } else if (v27 < arg3) {
                            v27
                        } else {
                            arg3
                        };
                        v15 = v28;
                        v14 = true;
                    };
                    if (v11 > 0) {
                        let (v29, v30, _, v32) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::clmm_math::compute_swap_step(v12, v15, v11, v23, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1), arg2, true);
                        let v33 = v29 + v32;
                        if (v33 >= v23) {
                            v22 = v16 + v30;
                            break
                        };
                        v17 = v17 + v33;
                        v16 = v16 + v30;
                        v13 = 0;
                    } else {
                        v13 = v13 + 1;
                    };
                    v12 = v15;
                    if (v15 == arg3 || v13 > 64) {
                        break
                    };
                    v7 = beyond(v6, arg2);
                    let v34 = if (v5) {
                        shift(v11, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::as_u128(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick::liquidity_net(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::tick::get_tick_from_manager(v0, 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i32::from_u32(v6)))), arg2)
                    } else {
                        v11
                    };
                    v11 = v34;
                    v14 = false;
                };
                if (v22 > v8) {
                    v22 = 0;
                };
                if (v22 > 0) {
                    v19 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v20) = v22;
            v20 = v20 + 1;
        };
        assert!(v19, 1);
    }

    fun book<T0, T1>(arg0: &mut Ladder, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let (v3, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg1);
        let v6 = if (arg3) {
            0
        } else {
            mul(v3, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::fee_penalty_multiplier())
        };
        let v7 = 0;
        let v8 = false;
        if (arg3) {
            let v9 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order_deep_price<T0, T1>(arg1);
            v8 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::deep_price::asset_is_base(&v9);
            v7 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::deep_price::deep_per_asset(&v9);
        };
        let v10 = 0;
        let v11 = true;
        let v12 = 0x1::option::none<u128>();
        let v13 = Book{
            prices : vector[],
            sizes  : vector[],
            at     : 0,
            base   : 0,
            quote  : 0,
            spent  : 0,
        };
        let v14 = false;
        let v15 = 0;
        while (v15 < 0x1::vector::length<u64>(&arg0.a)) {
            let v16 = *0x1::vector::borrow<u64>(&arg0.a, v15);
            let v17 = 0;
            if (v16 > 0) {
                loop {
                    /* label 9 */
                    let v18 = &mut v13;
                    let (v19, _, _) = fill(v18, v16, arg2, v6, v1);
                    if (v19) {
                        break
                    };
                    if (!v11 || v10 >= 100) {
                        let v22 = 0;
                        let v23 = 0;
                        if (v23 >= v2) {
                            let v24 = if (arg2) {
                                v22
                            } else {
                                v23
                            };
                            v17 = v24;
                            if (v7 > 0 && v24 > 0) {
                                let v25 = if (v8) {
                                    v23
                                } else {
                                    v22
                                };
                                charge(arg0, v15, ((mul(v3, mul(v25, v7)) as u128) * (arg4 as u128) + 999999999) / 1000000000);
                            };
                        };
                        if (v17 > 0) {
                            v14 = true;
                            /* goto 29 */
                        } else {
                            /* goto 29 */
                        };
                    } else {
                        /* goto 30 */
                    };
                };
            };
            /* label 29 */
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v15) = v17;
            v15 = v15 + 1;
            continue;
            /* label 30 */
            let v26 = if (v10 == 0) {
                4
            } else {
                32
            };
            let v27 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_query::iter_orders<T0, T1>(arg1, v12, 0x1::option::none<u128>(), 0x1::option::none<u64>(), v26, arg2);
            v11 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_query::has_next_page(&v27);
            let v28 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_query::orders(&v27);
            let v29 = 0x1::vector::length<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::Order>(v28);
            let v30 = 0;
            while (v30 < v29) {
                let v31 = 0x1::vector::borrow<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::Order>(v28, v30);
                if (0x2::clock::timestamp_ms(arg5) <= 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::expire_timestamp(v31)) {
                    0x1::vector::push_back<u64>(&mut v13.prices, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::price(v31));
                    0x1::vector::push_back<u64>(&mut v13.sizes, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::quantity(v31) - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::filled_quantity(v31));
                };
                v30 = v30 + 1;
            };
            v10 = v10 + v29;
            if (v29 > 0) {
                let v32 = if (arg2) {
                    0
                } else {
                    1
                };
                v12 = 0x1::option::some<u128>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::order_id(0x1::vector::borrow<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::Order>(v28, v29 - 1)) + v32);
                /* goto 9 */
                continue
            };
            /* goto 9 */
        };
        assert!(v14, 1);
    }

    public fun book_deep<T0, T1>(arg0: &mut Ladder, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        book<T0, T1>(arg0, arg1, arg2, true, arg3, arg4);
    }

    public fun book_input<T0, T1>(arg0: &mut Ladder, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        book<T0, T1>(arg0, arg1, arg2, false, 0, arg3);
    }

    public fun cetus<T0, T1>(arg0: &mut Ladder, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_allow_swap<T0, T1>(arg1), 1);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_manager<T0, T1>(arg1);
        let (v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, T1>(arg1);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::first_score_for_swap(v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_tick_index<T0, T1>(arg1), arg2);
        let v4 = 0;
        let v5 = v3;
        let v6 = if (arg2) {
            0x2::balance::value<T1>(v2)
        } else {
            0x2::balance::value<T0>(v1)
        };
        let v7 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg1);
        let v9 = if (arg2) {
            0
        } else {
            340282366920938463463374607431768211455
        };
        let v10 = v8;
        let v11 = v7;
        let v12 = 0;
        let v13 = false;
        let v14 = 0;
        let v15 = 0;
        let v16 = 0;
        let v17 = if (arg2 && v9 < v7 || v9 > v7) {
            18446744073709551615
        } else {
            0
        };
        let v18 = false;
        let v19 = 0;
        while (v19 < 0x1::vector::length<u64>(&arg0.a)) {
            let v20 = *0x1::vector::borrow<u64>(&arg0.a, v19);
            let v21 = 0;
            if (v20 > 0 && v20 < v17) {
                if (v20 < v16) {
                    v5 = v3;
                    v11 = v7;
                    v10 = v8;
                    v16 = 0;
                    v15 = 0;
                    v13 = false;
                    v12 = 0;
                };
                loop {
                    let v22 = v20 - v16;
                    if (v22 == 0) {
                        v21 = v15;
                        break
                    };
                    if (!v13) {
                        let (v23, v24) = if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v5)) {
                            (false, 0)
                        } else {
                            let (v25, v26) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::borrow_tick_for_swap(v0, 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v5), arg2);
                            v5 = v26;
                            v4 = 0x714a63a0dba6da4f017b42d5d0fb78867f18bcde904868e51d951a5a6f5b7f57::i128::as_u128(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::liquidity_net(v25));
                            (true, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::tick::sqrt_price(v25))
                        };
                        if (!v23) {
                            break
                        };
                        let v27 = if (arg2) {
                            if (v24 > v9) {
                                v24
                            } else {
                                v9
                            }
                        } else if (v24 < v9) {
                            v24
                        } else {
                            v9
                        };
                        v14 = v27;
                        v13 = true;
                    };
                    if (v10 > 0) {
                        let (v28, v29, _, v31) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::clmm_math::compute_swap_step(v11, v14, v10, v22, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg1), arg2, true);
                        let v32 = v28 + v31;
                        if (v32 >= v22) {
                            v21 = v15 + v29;
                            break
                        };
                        v16 = v16 + v32;
                        v15 = v15 + v29;
                        v12 = 0;
                    } else {
                        v12 = v12 + 1;
                    };
                    v11 = v14;
                    if (v14 == v9 || v12 > 64) {
                        break
                    };
                    v10 = shift(v10, v4, arg2);
                    v13 = false;
                };
                if (v21 > v6) {
                    v21 = 0;
                };
                if (v21 > 0) {
                    v18 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v19) = v21;
            v19 = v19 + 1;
        };
        assert!(v18, 1);
    }

    fun charge(arg0: &mut Ladder, arg1: u64, arg2: u128) {
        while (0x1::vector::length<u64>(&arg0.c) < 0x1::vector::length<u64>(&arg0.i)) {
            0x1::vector::push_back<u64>(&mut arg0.c, 0);
        };
        let v0 = (*0x1::vector::borrow<u64>(&arg0.c, arg1) as u128) + arg2;
        let v1 = if (v0 > (18446744073709551615 as u128)) {
            18446744073709551615
        } else {
            (v0 as u64)
        };
        *0x1::vector::borrow_mut<u64>(&mut arg0.c, arg1) = v1;
    }

    fun div(arg0: u64, arg1: u64) : u64 {
        let v0 = (arg0 as u128) * 1000000000 / (arg1 as u128);
        if (v0 > (18446744073709551615 as u128)) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    public fun ferra<T0, T1>(arg0: &mut Ladder, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg2: bool) {
        assert!(!0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::is_pause<T0, T1>(arg1), 1);
        let v0 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::tick_manager<T0, T1>(arg1);
        let (v1, v2) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::balances<T0, T1>(arg1);
        let v3 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::first_score_for_swap(v0, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_tick_index<T0, T1>(arg1), arg2);
        let v4 = 0;
        let v5 = v3;
        let v6 = if (arg2) {
            v2
        } else {
            v1
        };
        let v7 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_sqrt_price<T0, T1>(arg1);
        let v8 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::liquidity<T0, T1>(arg1);
        let v9 = if (arg2) {
            0
        } else {
            340282366920938463463374607431768211455
        };
        let v10 = v8;
        let v11 = v7;
        let v12 = 0;
        let v13 = false;
        let v14 = 0;
        let v15 = 0;
        let v16 = 0;
        let v17 = if (arg2 && v9 < v7 || v9 > v7) {
            18446744073709551615
        } else {
            0
        };
        let v18 = false;
        let v19 = 0;
        while (v19 < 0x1::vector::length<u64>(&arg0.a)) {
            let v20 = *0x1::vector::borrow<u64>(&arg0.a, v19);
            let v21 = 0;
            if (v20 > 0 && v20 < v17) {
                if (v20 < v16) {
                    v5 = v3;
                    v11 = v7;
                    v10 = v8;
                    v16 = 0;
                    v15 = 0;
                    v13 = false;
                    v12 = 0;
                };
                loop {
                    let v22 = v20 - v16;
                    if (v22 == 0) {
                        v21 = v15;
                        break
                    };
                    if (!v13) {
                        let (v23, v24) = if (0x2d8a7d4c585f1c20758f9b2c500477e1be35e178e79efb6ddf9d14a0dceff211::option_u64::is_none(&v5)) {
                            (false, 0)
                        } else {
                            let (v25, v26) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::borrow_tick_for_swap(v0, 0x2d8a7d4c585f1c20758f9b2c500477e1be35e178e79efb6ddf9d14a0dceff211::option_u64::borrow(&v5), arg2);
                            v5 = v26;
                            v4 = 0x6b904ae739b2baad330aae14991abcd3b7354d3dc3db72507ed8dabeeb7a36de::i128::as_u128(0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::liquidity_net(v25));
                            (true, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::tick::sqrt_price(v25))
                        };
                        if (!v23) {
                            break
                        };
                        let v27 = if (arg2) {
                            if (v24 > v9) {
                                v24
                            } else {
                                v9
                            }
                        } else if (v24 < v9) {
                            v24
                        } else {
                            v9
                        };
                        v14 = v27;
                        v13 = true;
                    };
                    if (v10 > 0) {
                        let (v28, v29, _, v31) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::clmm_math::compute_swap_step(v11, v14, v10, v22, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::fee_rate<T0, T1>(arg1), arg2, true);
                        let v32 = v28 + v31;
                        if (v32 >= v22) {
                            v21 = v15 + v29;
                            break
                        };
                        v16 = v16 + v32;
                        v15 = v15 + v29;
                        v12 = 0;
                    } else {
                        v12 = v12 + 1;
                    };
                    v11 = v14;
                    if (v14 == v9 || v12 > 64) {
                        break
                    };
                    v10 = shift(v10, v4, arg2);
                    v13 = false;
                };
                if (v21 > v6) {
                    v21 = 0;
                };
                if (v21 > 0) {
                    v18 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v19) = v21;
            v19 = v19 + 1;
        };
        assert!(v18, 1);
    }

    fun fill(arg0: &mut Book, arg1: u64, arg2: bool, arg3: u64, arg4: u64) : (bool, u64, u64) {
        let v0 = 0x1::vector::length<u64>(&arg0.prices);
        if (arg2) {
            let v1 = if (arg3 == 0) {
                arg1
            } else {
                div(arg1, 1000000000 + arg3)
            };
            let v2 = v1 - v1 % arg4;
            if (v2 < arg0.base) {
                reset(arg0);
            };
            loop {
                let v3 = v2 - arg0.base;
                if (v3 == 0) {
                    break
                };
                if (arg0.at == v0) {
                    return (false, 0, 0)
                };
                let v4 = *0x1::vector::borrow<u64>(&arg0.sizes, arg0.at);
                if (v3 < v4) {
                    return (true, v2, arg0.quote + mul(v3, *0x1::vector::borrow<u64>(&arg0.prices, arg0.at)))
                };
                arg0.base = arg0.base + v4;
                arg0.quote = arg0.quote + mul(v4, *0x1::vector::borrow<u64>(&arg0.prices, arg0.at));
                arg0.at = arg0.at + 1;
            };
            return (true, v2, arg0.quote)
        };
        if (arg1 < arg0.spent) {
            reset(arg0);
        };
        let v5 = arg0.spent;
        let v6 = arg0.quote;
        let v7 = arg0.base;
        let v8 = arg0.at;
        let v9 = true;
        loop {
            let v10 = arg1 - v5;
            if (v10 == 0) {
                return (true, v7, v6)
            };
            if (v8 == v0) {
                return (false, 0, 0)
            };
            let v11 = *0x1::vector::borrow<u64>(&arg0.prices, v8);
            let v12 = *0x1::vector::borrow<u64>(&arg0.sizes, v8);
            let v13 = if (arg3 == 0) {
                v10
            } else {
                div(v10, 1000000000 + arg3)
            };
            let v14 = div(v13, v11);
            let v15 = if (v14 < v12) {
                v14
            } else {
                v12
            };
            let v16 = v15 - v15 % arg4;
            if (v16 == 0) {
                break
            };
            let v17 = mul(v16, v11);
            let v18 = v7 + v16;
            v7 = v18;
            let v19 = v6 + v17;
            v6 = v19;
            let v20 = if (arg3 == 0) {
                0
            } else {
                mul(v17, arg3)
            };
            v5 = v5 + v17 + v20;
            v8 = v8 + 1;
            if (v16 < v12) {
                v9 = false;
            };
            if (v9) {
                arg0.at = v8;
                arg0.base = v18;
                arg0.quote = v19;
                arg0.spent = v5;
            };
        };
        (true, v7, v6)
    }

    public fun kriya<T0, T1>(arg0: &mut Ladder, arg1: &0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::borrow_ticks<T0, T1>(arg1);
        let v1 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::borrow_tick_bitmap<T0, T1>(arg1);
        let (v2, v3) = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::reserves<T0, T1>(arg1);
        let v4 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::as_u32(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::tick_index_current<T0, T1>(arg1));
        let v5 = false;
        let v6 = 0;
        let v7 = v4;
        let v8 = if (arg2) {
            v3
        } else {
            v2
        };
        let v9 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::sqrt_price<T0, T1>(arg1);
        let v10 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::liquidity<T0, T1>(arg1);
        let v11 = v10;
        let v12 = v9;
        let v13 = 0;
        let v14 = false;
        let v15 = 0;
        let v16 = 0;
        let v17 = 0;
        let v18 = if (arg2 && arg3 < v9 || arg3 > v9) {
            18446744073709551615
        } else {
            0
        };
        let v19 = false;
        let v20 = 0;
        while (v20 < 0x1::vector::length<u64>(&arg0.a)) {
            let v21 = *0x1::vector::borrow<u64>(&arg0.a, v20);
            let v22 = 0;
            if (v21 > 0 && v21 < v18) {
                if (v21 < v17) {
                    v7 = v4;
                    v12 = v9;
                    v11 = v10;
                    v17 = 0;
                    v16 = 0;
                    v14 = false;
                    v13 = 0;
                };
                loop {
                    let v23 = v21 - v17;
                    if (v23 == 0) {
                        v22 = v16;
                        break
                    };
                    if (!v14) {
                        let (v24, v25) = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_bitmap::next_initialized_tick_within_one_word(v1, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::from_u32(v7), 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::tick_spacing<T0, T1>(arg1), arg2);
                        let v26 = within(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::as_u32(v24), arg2);
                        v6 = v26;
                        v5 = v25;
                        let v27 = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick_math::get_sqrt_price_at_tick(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::from_u32(v26));
                        let v28 = if (arg2) {
                            if (v27 > arg3) {
                                v27
                            } else {
                                arg3
                            }
                        } else if (v27 < arg3) {
                            v27
                        } else {
                            arg3
                        };
                        v15 = v28;
                        v14 = true;
                    };
                    if (v11 > 0) {
                        let (_, v30, v31, v32) = 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::swap_math::compute_swap_step(v12, v15, v11, v23, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::pool::swap_fee_rate<T0, T1>(arg1), true);
                        let v33 = v30 + v32;
                        if (v33 >= v23) {
                            v22 = v16 + v31;
                            break
                        };
                        v17 = v17 + v33;
                        v16 = v16 + v31;
                        v13 = 0;
                    } else {
                        v13 = v13 + 1;
                    };
                    v12 = v15;
                    if (v15 == arg3 || v13 > 64) {
                        break
                    };
                    v7 = beyond(v6, arg2);
                    let v34 = if (v5) {
                        shift(v11, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i128::as_u128(0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::tick::get_liquidity_net(v0, 0xf6c05e2d9301e6e91dc6ab6c3ca918f7d55896e1f1edd64adc0e615cde27ebf1::i32::from_u32(v6))), arg2)
                    } else {
                        v11
                    };
                    v11 = v34;
                    v14 = false;
                };
                if (v22 > v8) {
                    v22 = 0;
                };
                if (v22 > 0) {
                    v19 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v20) = v22;
            v20 = v20 + 1;
        };
        assert!(v19, 1);
    }

    fun lowered(arg0: u32, arg1: u32) : u32 {
        if (arg0 >= arg1) {
            arg0 - arg1
        } else {
            4294967295 - arg1 - arg0 + 1
        }
    }

    public fun magma<T0, T1>(arg0: &mut Ladder, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: bool) {
        assert!(!0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::is_pause<T0, T1>(arg1), 1);
        let v0 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::tick_manager<T0, T1>(arg1);
        let (v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::balances<T0, T1>(arg1);
        let v3 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::first_score_for_swap(v0, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_tick_index<T0, T1>(arg1), arg2);
        let v4 = 0;
        let v5 = v3;
        let v6 = if (arg2) {
            v2
        } else {
            v1
        };
        let v7 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1);
        let v8 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg1);
        let v9 = if (arg2) {
            0
        } else {
            340282366920938463463374607431768211455
        };
        let v10 = v8;
        let v11 = v7;
        let v12 = 0;
        let v13 = false;
        let v14 = 0;
        let v15 = 0;
        let v16 = 0;
        let v17 = if (arg2 && v9 < v7 || v9 > v7) {
            18446744073709551615
        } else {
            0
        };
        let v18 = false;
        let v19 = 0;
        while (v19 < 0x1::vector::length<u64>(&arg0.a)) {
            let v20 = *0x1::vector::borrow<u64>(&arg0.a, v19);
            let v21 = 0;
            if (v20 > 0 && v20 < v17) {
                if (v20 < v16) {
                    v5 = v3;
                    v11 = v7;
                    v10 = v8;
                    v16 = 0;
                    v15 = 0;
                    v13 = false;
                    v12 = 0;
                };
                loop {
                    let v22 = v20 - v16;
                    if (v22 == 0) {
                        v21 = v15;
                        break
                    };
                    if (!v13) {
                        let (v23, v24) = if (0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::is_none(&v5)) {
                            (false, 0)
                        } else {
                            let (v25, v26) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::borrow_tick_for_swap(v0, 0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::borrow(&v5), arg2);
                            v5 = v26;
                            v4 = 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::as_u128(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::liquidity_net(v25));
                            (true, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::sqrt_price(v25))
                        };
                        if (!v23) {
                            break
                        };
                        let v27 = if (arg2) {
                            if (v24 > v9) {
                                v24
                            } else {
                                v9
                            }
                        } else if (v24 < v9) {
                            v24
                        } else {
                            v9
                        };
                        v14 = v27;
                        v13 = true;
                    };
                    if (v10 > 0) {
                        let (v28, v29, _, v31) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::clmm_math::compute_swap_step(v11, v14, v10, v22, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1), arg2, true);
                        let v32 = v28 + v31;
                        if (v32 >= v22) {
                            v21 = v15 + v29;
                            break
                        };
                        v16 = v16 + v32;
                        v15 = v15 + v29;
                        v12 = 0;
                    } else {
                        v12 = v12 + 1;
                    };
                    v11 = v14;
                    if (v14 == v9 || v12 > 64) {
                        break
                    };
                    v10 = shift(v10, v4, arg2);
                    v13 = false;
                };
                if (v21 > v6) {
                    v21 = 0;
                };
                if (v21 > 0) {
                    v18 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v19) = v21;
            v19 = v19 + 1;
        };
        assert!(v18, 1);
    }

    public fun momentum<T0, T1>(arg0: &mut Ladder, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::borrow_ticks<T0, T1>(arg1);
        let v1 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::borrow_tick_bitmap<T0, T1>(arg1);
        let (v2, v3) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::reserves<T0, T1>(arg1);
        let v4 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::as_u32(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::tick_index_current<T0, T1>(arg1));
        let v5 = false;
        let v6 = 0;
        let v7 = v4;
        let v8 = if (arg2) {
            v3
        } else {
            v2
        };
        let v9 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg1);
        let v10 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg1);
        let v11 = v10;
        let v12 = v9;
        let v13 = 0;
        let v14 = false;
        let v15 = 0;
        let v16 = 0;
        let v17 = 0;
        let v18 = if (arg2 && arg3 < v9 || arg3 > v9) {
            18446744073709551615
        } else {
            0
        };
        let v19 = false;
        let v20 = 0;
        while (v20 < 0x1::vector::length<u64>(&arg0.a)) {
            let v21 = *0x1::vector::borrow<u64>(&arg0.a, v20);
            let v22 = 0;
            if (v21 > 0 && v21 < v18) {
                if (v21 < v17) {
                    v7 = v4;
                    v12 = v9;
                    v11 = v10;
                    v17 = 0;
                    v16 = 0;
                    v14 = false;
                    v13 = 0;
                };
                loop {
                    let v23 = v21 - v17;
                    if (v23 == 0) {
                        v22 = v16;
                        break
                    };
                    if (!v14) {
                        let (v24, v25) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_bitmap::next_initialized_tick_within_one_word(v1, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::from_u32(v7), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::tick_spacing<T0, T1>(arg1), arg2);
                        let v26 = within(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::as_u32(v24), arg2);
                        v6 = v26;
                        v5 = v25;
                        let v27 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick_math::get_sqrt_price_at_tick(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::from_u32(v26));
                        let v28 = if (arg2) {
                            if (v27 > arg3) {
                                v27
                            } else {
                                arg3
                            }
                        } else if (v27 < arg3) {
                            v27
                        } else {
                            arg3
                        };
                        v15 = v28;
                        v14 = true;
                    };
                    if (v11 > 0) {
                        let (_, v30, v31, v32) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::swap_math::compute_swap_step(v12, v15, v11, v23, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg1), true);
                        let v33 = v30 + v32;
                        if (v33 >= v23) {
                            v22 = v16 + v31;
                            break
                        };
                        v17 = v17 + v33;
                        v16 = v16 + v31;
                        v13 = 0;
                    } else {
                        v13 = v13 + 1;
                    };
                    v12 = v15;
                    if (v15 == arg3 || v13 > 64) {
                        break
                    };
                    v7 = beyond(v6, arg2);
                    let v34 = if (v5) {
                        shift(v11, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i128::as_u128(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::tick::get_liquidity_net(v0, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::i32::from_u32(v6))), arg2)
                    } else {
                        v11
                    };
                    v11 = v34;
                    v14 = false;
                };
                if (v22 > v8) {
                    v22 = 0;
                };
                if (v22 > 0) {
                    v19 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v20) = v22;
            v20 = v20 + 1;
        };
        assert!(v19, 1);
    }

    fun mul(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / 1000000000) as u64)
    }

    fun next_tick(arg0: &vector<u32>, arg1: u64, arg2: u32, arg3: u32, arg4: u32, arg5: u32, arg6: bool) : (bool, u32, bool, u64) {
        let v0 = arg3 / arg4;
        let (v1, v2, v3) = if (arg6) {
            let v4 = (v0 - v0 % 256) * arg4;
            while (arg1 < 0x1::vector::length<u32>(arg0)) {
                let v5 = raised(*0x1::vector::borrow<u32>(arg0, arg1), arg2);
                if (v5 <= arg3) {
                    if (v5 < v4) {
                        break
                    };
                    return (true, v5, true, arg1)
                };
                arg1 = arg1 + 1;
            };
            (v4 >= arg5, v4, false)
        } else {
            let v6 = v0 + 1;
            let v7 = (v6 + 255 - v6 % 256) * arg4;
            while (arg1 < 0x1::vector::length<u32>(arg0)) {
                let v8 = raised(*0x1::vector::borrow<u32>(arg0, arg1), arg2);
                if (v8 > arg3) {
                    if (v8 > v7) {
                        break
                    };
                    return (true, v8, true, arg1)
                };
                arg1 = arg1 + 1;
            };
            (v7 <= arg5, v7, false)
        };
        (v1, v2, v3, arg1)
    }

    fun origin(arg0: u32) : u32 {
        let v0 = arg0 * 256;
        (443636 / v0 + 2) * v0
    }

    fun part(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / 1000000000000000000) as u64)
    }

    public fun pick(arg0: &Ladder, arg1: u64) : u64 {
        let v0 = false;
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.i)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.i, v3);
            let v5 = *0x1::vector::borrow<u64>(&arg0.a, v3);
            if (v5 >= v4) {
                let v6 = v5 - v4;
                let v7 = if (!0x1::vector::is_empty<u64>(&arg0.c)) {
                    *0x1::vector::borrow<u64>(&arg0.c, v3)
                } else {
                    0
                };
                if (v6 >= v7 && (!v0 || v6 - v7 > v2)) {
                    v0 = true;
                    v2 = v6 - v7;
                    v1 = v4;
                };
            };
            v3 = v3 + 1;
        };
        assert!(v0 && v2 >= arg1, 0);
        v1
    }

    fun raised(arg0: u32, arg1: u32) : u32 {
        if (arg0 < 2147483648) {
            arg1 + arg0
        } else {
            arg1 - 4294967295 - arg0 + 1
        }
    }

    public fun read(arg0: &Ladder) : (vector<u64>, vector<u64>, vector<u64>) {
        let v0 = arg0.c;
        while (0x1::vector::length<u64>(&v0) < 0x1::vector::length<u64>(&arg0.i)) {
            0x1::vector::push_back<u64>(&mut v0, 0);
        };
        (arg0.i, arg0.a, v0)
    }

    fun reset(arg0: &mut Book) {
        arg0.at = 0;
        arg0.base = 0;
        arg0.quote = 0;
        arg0.spent = 0;
    }

    fun shift(arg0: u128, arg1: u128, arg2: bool) : u128 {
        if (arg1 < 170141183460469231731687303715884105728) {
            if (arg2) {
                arg0 - arg1
            } else {
                arg0 + arg1
            }
        } else if (arg2) {
            arg0 + (arg1 ^ 340282366920938463463374607431768211455) + 1
        } else {
            arg0 - (arg1 ^ 340282366920938463463374607431768211455) + 1
        }
    }

    public fun start(arg0: vector<u64>) : Ladder {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 > 0 && v0 <= 16, 2);
        Ladder{
            i : arg0,
            a : arg0,
            c : vector[],
        }
    }

    public fun suidexv3<T0, T1>(arg0: &mut Ladder, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::borrow_ticks<T0, T1>(arg1);
        let v1 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::borrow_tick_bitmap<T0, T1>(arg1);
        let (v2, v3) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::reserves<T0, T1>(arg1);
        let v4 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::as_u32(0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::tick_index_current<T0, T1>(arg1));
        let v5 = false;
        let v6 = 0;
        let v7 = v4;
        let v8 = if (arg2) {
            v3
        } else {
            v2
        };
        let v9 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg1);
        let v10 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg1);
        let v11 = v10;
        let v12 = v9;
        let v13 = 0;
        let v14 = false;
        let v15 = 0;
        let v16 = 0;
        let v17 = 0;
        let v18 = if (arg2 && arg3 < v9 || arg3 > v9) {
            18446744073709551615
        } else {
            0
        };
        let v19 = false;
        let v20 = 0;
        while (v20 < 0x1::vector::length<u64>(&arg0.a)) {
            let v21 = *0x1::vector::borrow<u64>(&arg0.a, v20);
            let v22 = 0;
            if (v21 > 0 && v21 < v18) {
                if (v21 < v17) {
                    v7 = v4;
                    v12 = v9;
                    v11 = v10;
                    v17 = 0;
                    v16 = 0;
                    v14 = false;
                    v13 = 0;
                };
                loop {
                    let v23 = v21 - v17;
                    if (v23 == 0) {
                        v22 = v16;
                        break
                    };
                    if (!v14) {
                        let (v24, v25) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick_bitmap::next_initialized_tick_within_one_word(v1, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::from_u32(v7), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::tick_spacing<T0, T1>(arg1), arg2);
                        let v26 = within(0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::as_u32(v24), arg2);
                        v6 = v26;
                        v5 = v25;
                        let v27 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick_math::get_sqrt_price_at_tick(0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::from_u32(v26));
                        let v28 = if (arg2) {
                            if (v27 > arg3) {
                                v27
                            } else {
                                arg3
                            }
                        } else if (v27 < arg3) {
                            v27
                        } else {
                            arg3
                        };
                        v15 = v28;
                        v14 = true;
                    };
                    if (v11 > 0) {
                        let (_, v30, v31, v32) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::swap_math::compute_swap_step(v12, v15, v11, v23, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::swap_fee_rate<T0, T1>(arg1), true);
                        let v33 = v30 + v32;
                        if (v33 >= v23) {
                            v22 = v16 + v31;
                            break
                        };
                        v17 = v17 + v33;
                        v16 = v16 + v31;
                        v13 = 0;
                    } else {
                        v13 = v13 + 1;
                    };
                    v12 = v15;
                    if (v15 == arg3 || v13 > 64) {
                        break
                    };
                    v7 = beyond(v6, arg2);
                    let v34 = if (v5) {
                        shift(v11, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i128::as_u128(0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::tick::get_liquidity_net(v0, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::i32::from_u32(v6))), arg2)
                    } else {
                        v11
                    };
                    v11 = v34;
                    v14 = false;
                };
                if (v22 > v8) {
                    v22 = 0;
                };
                if (v22 > 0) {
                    v19 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v20) = v22;
            v20 = v20 + 1;
        };
        assert!(v19, 1);
    }

    public fun turbos<T0, T1, T2>(arg0: &mut Ladder, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: u128, arg4: vector<u32>, arg5: u32) {
        assert!(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1), 1);
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_tick_spacing<T0, T1, T2>(arg1);
        let (v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_balance<T0, T1, T2>(arg1);
        let v3 = origin(v0);
        let v4 = raised(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::as_u32(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_current_index<T0, T1, T2>(arg1)), v3);
        let v5 = 0;
        let v6 = 0;
        let v7 = false;
        let v8 = 0;
        let v9 = v4;
        let v10 = if (arg2) {
            v2
        } else {
            v1
        };
        let v11 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1);
        let v12 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1);
        let v13 = v12;
        let v14 = v11;
        let v15 = 0;
        let v16 = false;
        let v17 = 0;
        let v18 = 0;
        let v19 = 0;
        let v20 = if (arg2 && arg3 < v11 || arg3 > v11) {
            18446744073709551615
        } else {
            0
        };
        let v21 = false;
        let v22 = 0;
        while (v22 < 0x1::vector::length<u64>(&arg0.a)) {
            let v23 = *0x1::vector::borrow<u64>(&arg0.a, v22);
            let v24 = 0;
            if (v23 > 0 && v23 < v20) {
                if (v23 < v19) {
                    v9 = v4;
                    v6 = 0;
                    v14 = v11;
                    v13 = v12;
                    v19 = 0;
                    v18 = 0;
                    v16 = false;
                    v15 = 0;
                };
                loop {
                    let v25 = v23 - v19;
                    if (v25 == 0) {
                        v24 = v18;
                        break
                    };
                    if (!v16) {
                        let v26;
                        let v27;
                        loop {
                            let (v26, v27, v28, v29) = next_tick(&arg4, v6, v3, v9, v0, raised(arg5, v3), arg2);
                            v6 = v29;
                            v7 = v28;
                            v8 = v27;
                            if (!v28) {
                                break
                            };
                            let v30 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick<T0, T1, T2>(arg1, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from_u32(lowered(v27, v3)));
                            if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick_initialized(v30)) {
                                v5 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::as_u128(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick_liquidity_net(v30));
                                break
                            };
                            v6 = v29 + 1;
                        };
                        let (v31, v32) = if (v26) {
                            (true, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from_u32(within(lowered(v27, v3), arg2))))
                        } else {
                            (false, 0)
                        };
                        if (!v31) {
                            break
                        };
                        let v33 = if (arg2) {
                            if (v32 > arg3) {
                                v32
                            } else {
                                arg3
                            }
                        } else if (v32 < arg3) {
                            v32
                        } else {
                            arg3
                        };
                        v17 = v33;
                        v16 = true;
                    };
                    if (v13 > 0) {
                        let (_, v35, v36, v37) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_swap::compute_swap(v14, v17, v13, (v25 as u128), true, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1));
                        let v38 = ((v35 + v37) as u64);
                        let v39 = (v36 as u64);
                        if (v38 >= v25) {
                            v24 = v18 + v39;
                            break
                        };
                        v19 = v19 + v38;
                        v18 = v18 + v39;
                        v15 = 0;
                    } else {
                        v15 = v15 + 1;
                    };
                    v14 = v17;
                    if (v17 == arg3 || v15 > 64) {
                        break
                    };
                    let v40 = if (arg2) {
                        v8 - 1
                    } else {
                        v8
                    };
                    v9 = v40;
                    let v41 = if (v7) {
                        v6 = v6 + 1;
                        shift(v13, v5, arg2)
                    } else {
                        v13
                    };
                    v13 = v41;
                    if (v41 == 0) {
                        break
                    };
                    v16 = false;
                };
                if (v24 > v10) {
                    v24 = 0;
                };
                if (v24 > 0) {
                    v21 = true;
                };
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.a, v22) = v24;
            v22 = v22 + 1;
        };
        assert!(v21, 1);
    }

    fun within(arg0: u32, arg1: bool) : u32 {
        if (arg1) {
            if (arg0 >= 2147483648 && arg0 < 4294523660) {
                4294523660
            } else {
                arg0
            }
        } else if (arg0 < 2147483648 && arg0 > 443636) {
            443636
        } else {
            arg0
        }
    }

    // decompiled from Move bytecode v7
}

