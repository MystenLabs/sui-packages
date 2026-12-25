module 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::grid {
    struct GridCtx {
        sizes: vector<u64>,
        cur: vector<u64>,
        deep_cost_in_start: vector<u64>,
        hops_done: u8,
        expected_hops: u8,
        selected: bool,
        best_idx: u8,
        best_in: u64,
        best_profit: u64,
        best_deep_cost: u64,
        min_profit: u64,
    }

    fun begin_hop(arg0: &mut GridCtx) {
        assert!(!arg0.selected, 4005);
        assert!(arg0.hops_done < arg0.expected_hops, 4003);
        arg0.hops_done = arg0.hops_done + 1;
    }

    public fun best_deep_cost(arg0: &GridCtx) : u64 {
        arg0.best_deep_cost
    }

    public fun best_idx(arg0: &GridCtx) : u8 {
        arg0.best_idx
    }

    public fun best_in(arg0: &GridCtx) : u64 {
        arg0.best_in
    }

    public fun best_profit(arg0: &GridCtx) : u64 {
        arg0.best_profit
    }

    fun bolt_fees_safe(arg0: u64, arg1: u64, arg2: u128, arg3: u128, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u256) : bool {
        let v0 = 1000;
        let v1 = arg8 * v0;
        let v2 = (arg6 as u256) * v0;
        if (v2 > 18446744073709551615) {
            return false
        };
        let v3 = if (arg2 == 0) {
            0
        } else if ((arg1 as u128) <= arg2) {
            let v4 = (arg4 as u256) * v0;
            if (v4 > 18446744073709551615) {
                return false
            };
            let v5 = v4 * (arg1 as u256) / (arg2 as u256);
            if (v5 > 18446744073709551615) {
                return false
            };
            v5
        } else if (arg3 == 0) {
            let v6 = (arg4 as u256) * v0;
            if (v6 > 18446744073709551615) {
                return false
            };
            v6
        } else {
            let v7 = (arg4 as u256) * v0;
            let v8 = (arg5 as u256) * v0;
            if (v7 > 18446744073709551615 || v8 > 18446744073709551615) {
                return false
            };
            let v9 = v8 * (arg1 as u256) / (arg3 as u256);
            if (v9 > 18446744073709551615 || v7 + v9 > 18446744073709551615) {
                return false
            };
            v7 + v9
        };
        let v10 = v3 + v2;
        if (v10 > 18446744073709551615 || v10 >= v1) {
            return false
        };
        let v11 = (arg0 as u256) - (arg0 as u256) * (v1 - v10) / v1;
        if (v11 == 0) {
            return false
        };
        let v12 = v11 * (arg7 as u256) / arg8;
        let v13 = if (v12 > 1) {
            v12
        } else {
            1
        };
        if (v13 > v11 || v13 > 18446744073709551615) {
            return false
        };
        let v14 = v11 - v13;
        let v15 = if (v14 > 1) {
            v14
        } else {
            1
        };
        v13 + v15 <= (arg0 as u256)
    }

    public fun bucket_at(arg0: &GridCtx, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.cur, arg1)
    }

    public fun choose_best_pair_or_abort(arg0: GridCtx, arg1: GridCtx) : (GridCtx, u8, u64, u64) {
        let (v0, v1) = if (arg0.selected) {
            (arg0.best_in, arg0.best_profit)
        } else {
            let v2 = &mut arg0;
            select_best(v2)
        };
        let (v3, v4) = if (arg1.selected) {
            (arg1.best_in, arg1.best_profit)
        } else {
            let v5 = &mut arg1;
            select_best(v5)
        };
        let v6 = v0 > 0 && v1 >= arg0.min_profit;
        let v7 = v3 > 0 && v4 >= arg1.min_profit;
        assert!(v6 || v7, 4007);
        if (v6 && (!v7 || v1 >= v4)) {
            destroy_loser(arg1);
            (arg0, 0, v0, v1)
        } else {
            destroy_loser(arg0);
            (arg1, 1, v3, v4)
        }
    }

    public fun deep_cost_at(arg0: &GridCtx, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.deep_cost_in_start, arg1)
    }

    fun default_sqrt_limit(arg0: bool) : u128 {
        if (arg0) {
            4295048017
        } else {
            79226673515401279992447579054
        }
    }

    fun destroy_loser(arg0: GridCtx) {
        let GridCtx {
            sizes              : _,
            cur                : _,
            deep_cost_in_start : _,
            hops_done          : _,
            expected_hops      : _,
            selected           : _,
            best_idx           : _,
            best_in            : _,
            best_profit        : _,
            best_deep_cost     : _,
            min_profit         : _,
        } = arg0;
    }

    public fun finalize_grid_and_settle_cold<T0>(arg0: GridCtx, arg1: 0x2::balance::Balance<T0>, arg2: u64) : 0x2::balance::Balance<T0> {
        let GridCtx {
            sizes              : _,
            cur                : _,
            deep_cost_in_start : _,
            hops_done          : v3,
            expected_hops      : v4,
            selected           : v5,
            best_idx           : _,
            best_in            : v7,
            best_profit        : _,
            best_deep_cost     : v9,
            min_profit         : v10,
        } = arg0;
        assert!(v5 && v3 == v4, 4006);
        assert!(v7 > 0, 4007);
        let v11 = (v10 as u128) + (v9 as u128);
        assert!(v11 <= 18446744073709551615, 4010);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::exact_pay_refund_cold<T0>(arg1, arg2, (v11 as u64))
    }

    public fun finalize_grid_surplus_cold<T0>(arg0: GridCtx, arg1: 0x2::balance::Balance<T0>) {
        let GridCtx {
            sizes              : _,
            cur                : _,
            deep_cost_in_start : _,
            hops_done          : v3,
            expected_hops      : v4,
            selected           : v5,
            best_idx           : _,
            best_in            : v7,
            best_profit        : _,
            best_deep_cost     : v9,
            min_profit         : v10,
        } = arg0;
        assert!(v5 && v3 == v4, 4006);
        assert!(v7 > 0, 4007);
        let v11 = (v10 as u128) + (v9 as u128);
        assert!(v11 <= 18446744073709551615, 4010);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::settle_surplus_cold<T0>(arg1, (v11 as u64));
    }

    public fun finalize_quoted_and_settle_cold<T0>(arg0: GridCtx, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>, arg3: u64) : 0x2::balance::Balance<T0> {
        let GridCtx {
            sizes              : _,
            cur                : _,
            deep_cost_in_start : _,
            hops_done          : v3,
            expected_hops      : v4,
            selected           : v5,
            best_idx           : _,
            best_in            : v7,
            best_profit        : _,
            best_deep_cost     : v9,
            min_profit         : v10,
        } = arg0;
        assert!(v5 && v3 == v4, 4006);
        assert!(v7 > 0, 4007);
        let v11 = (v10 as u128) + (v9 as u128);
        assert!(v11 <= 18446744073709551615, 4010);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::settle_with_rem_and_split_repay_cold<T0>(arg1, arg2, arg3, (v11 as u64))
    }

    public fun hops_done(arg0: &GridCtx) : u8 {
        arg0.hops_done
    }

    public fun new_grid(arg0: vector<u64>, arg1: u8, arg2: u64, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64, arg6: &0x2::tx_context::TxContext) : GridCtx {
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate::assert_deadline_and_epoch(arg3, arg4, arg5, arg6);
        assert!(arg2 > 0, 4008);
        assert!(arg1 >= 2 && arg1 <= 6, 4002);
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 >= 1 && v0 <= 8, 4001);
        let v1 = 0;
        let v2 = vector[];
        let v3 = vector[];
        while (v1 < v0) {
            let v4 = *0x1::vector::borrow<u64>(&arg0, v1);
            assert!(v4 > 0, 4001);
            0x1::vector::push_back<u64>(&mut v2, v4);
            0x1::vector::push_back<u64>(&mut v3, 0);
            v1 = v1 + 1;
        };
        GridCtx{
            sizes              : arg0,
            cur                : v2,
            deep_cost_in_start : v3,
            hops_done          : 0,
            expected_hops      : arg1,
            selected           : false,
            best_idx           : 0,
            best_in            : 0,
            best_profit        : 0,
            best_deep_cost     : 0,
            min_profit         : arg2,
        }
    }

    public fun quote_bluefin<T0, T1>(arg0: &mut GridCtx, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool) {
        begin_hop(arg0);
        let v0 = default_sqrt_limit(arg2);
        let v1 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1);
        let v2 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg1) == 0) {
            true
        } else if (arg2 && v1 <= v0) {
            true
        } else {
            !arg2 && v1 >= v0
        };
        if (v2) {
            zero_all_buckets(arg0);
            return
        };
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.cur, v3);
            if (v4 > 0) {
                let v5 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v4, v0);
                let v6 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v5) || 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_specified_remaining(&v5) != 0) {
                    0
                } else {
                    0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v5)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v3) = v6;
            };
            v3 = v3 + 1;
        };
    }

    public fun quote_bolt<T0, T1>(arg0: &mut GridCtx, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::GlobalConfig, arg2: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg3: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg4: bool, arg5: u64, arg6: &0x2::clock::Clock) {
        begin_hop(arg0);
        if (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::is_protocol_paused(arg1)) {
            zero_all_buckets(arg0);
            return
        };
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_info<T0>(arg2);
        let (_, _, _, _, _, _, v7) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_info_inner(&v0);
        if (v7) {
            zero_all_buckets(arg0);
            return
        };
        let (v8, v9, v10, v11, v12, v13, v14, v15) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::quote_asset_info_inner(0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_asset_info<T0, T1>(arg2));
        let v16 = v13;
        let v17 = v12;
        if (!v15) {
            zero_all_buckets(arg0);
            return
        };
        let v18 = if (arg4) {
            try_bolt_price<T0, T1>(arg3, arg6)
        } else {
            try_bolt_price<T1, T0>(arg3, arg6)
        };
        if (v18 == 0) {
            zero_all_buckets(arg0);
            return
        };
        let v19 = (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_precision() as u256);
        let v20 = (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_basis_points() as u256);
        let v21 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_config<T0>(arg2);
        let (v22, _, v24, _, v26, v27) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_config_inner(&v21);
        let v28 = if (arg5 == 0) {
            true
        } else if (v22 == 0) {
            true
        } else {
            (v22 as u256) >= v20
        };
        if (v28) {
            zero_all_buckets(arg0);
            return
        };
        let (v29, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_base_liquidity_inner<T0>(arg2);
        let v31 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_balance<T0, T1>(arg2);
        let v32 = if (arg4) {
            (v18 as u256)
        } else {
            v19 * v19 / (v18 as u256)
        };
        let v33 = (arg5 as u256) * v32 / v19;
        let v34 = v33 * (v8 as u256) / v20;
        let v35 = v33 * (v9 as u256) / v20;
        let v36 = v33 * (0x1::option::get_with_default<u64>(&v17, v26) as u256) / v20;
        let v37 = if (v33 > 340282366920938463463374607431768211455) {
            true
        } else if (v34 > 340282366920938463463374607431768211455) {
            true
        } else if (v35 > 340282366920938463463374607431768211455) {
            true
        } else {
            v36 > 18446744073709551615
        };
        if (v37) {
            zero_all_buckets(arg0);
            return
        };
        let v38 = (v36 as u64);
        let v39 = 0x1::option::get_with_default<u64>(&v16, 18446744073709551615);
        let v40 = if (v38 < v39) {
            v38
        } else {
            v39
        };
        let v41 = 0;
        while (v41 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v42 = *0x1::vector::borrow<u64>(&arg0.cur, v41);
            if (v42 > 0) {
                if (arg4) {
                    let v43 = (v42 as u256) * v19 / (v18 as u256);
                    let v44 = if (v43 >= 2) {
                        if (v43 >= (v27 as u256)) {
                            if (v43 <= (v29 as u256)) {
                                v43 <= 18446744073709551615
                            } else {
                                false
                            }
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    let v45 = (v31 as u128) + (v42 as u128) <= (v40 as u128) && v44 && bolt_fees_safe((v43 as u64), v31 + v42, (v34 as u128), (v35 as u128), v10, v11, v22, v24, v20);
                    if (!v45) {
                        *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v41) = 0;
                    } else {
                        let v46 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulate_buy_swap<T0, T1>(arg2, arg3, arg6, v42);
                        let (v47, _, _, _, _, _, _, _, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulation_result_inner(&v46);
                        let v56 = if (v47 >= v27 && v47 <= v29) {
                            v47
                        } else {
                            0
                        };
                        *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v41) = v56;
                    };
                } else {
                    let v57 = (v42 as u256) * v19 / (v18 as u256);
                    let v58 = if (v42 >= 2) {
                        if (v57 > 0) {
                            if (v57 >= (v14 as u256)) {
                                if (v57 <= (v31 as u256)) {
                                    v57 <= 18446744073709551615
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
                    let v59 = v58 && bolt_fees_safe(v42, v31 - (v57 as u64), (v34 as u128), (v35 as u128), v10, v11, v22, v24, v20);
                    if (!v59) {
                        *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v41) = 0;
                    } else {
                        let v60 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulate_sell_swap<T0, T1>(arg2, arg3, arg6, v42);
                        let (_, v62, _, _, _, _, _, _, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulation_result_inner(&v60);
                        let v70 = if (v62 >= v14 && v62 <= v31) {
                            v62
                        } else {
                            0
                        };
                        *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v41) = v70;
                    };
                };
            };
            v41 = v41 + 1;
        };
    }

    public fun quote_cetus<T0, T1>(arg0: &mut GridCtx, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        begin_hop(arg0);
        if (!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_allow_swap<T0, T1>(arg1) || 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg1) == 0) {
            zero_all_buckets(arg0);
            return
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                let v3 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2) || (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v2) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v2) as u128) != (v1 as u128)) {
                    0
                } else {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_db3<T0, T1>(arg0: &mut GridCtx, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        begin_hop(arg0);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg1);
        let v1 = if (v0) {
            true
        } else if (arg3) {
            let v2 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order_deep_price<T0, T1>(arg1);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::deep_price::deep_per_asset(&v2) > 0
        } else {
            false
        };
        let v3 = v1 && !v0;
        if (v3) {
            assert!(arg4 > 0, 4009);
        };
        let v4 = 0;
        while (v4 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v5 = *0x1::vector::borrow<u64>(&arg0.cur, v4);
            if (v5 > 0) {
                let (v6, v7) = if (arg2) {
                    if (v1) {
                        let (v8, _, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg1, v5, arg5);
                        (v8, v10)
                    } else {
                        let (v11, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg1, v5, arg5);
                        (v11, 0)
                    }
                } else if (v1) {
                    let (_, v15, v16) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg1, v5, arg5);
                    (v15, v16)
                } else {
                    let (_, v18, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg1, v5, arg5);
                    (v18, 0)
                };
                if (v6 == 0) {
                    *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v4) = 0;
                } else if (v3 && v7 > 0) {
                    let v20 = (*0x1::vector::borrow<u64>(&arg0.deep_cost_in_start, v4) as u128) + ((v7 as u128) * (arg4 as u128) + 1000000000 - 1) / 1000000000;
                    if (v20 > 18446744073709551615) {
                        *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v4) = 0;
                    } else {
                        *0x1::vector::borrow_mut<u64>(&mut arg0.deep_cost_in_start, v4) = (v20 as u64);
                        *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v4) = v6;
                    };
                } else {
                    *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v4) = v6;
                };
            };
            v4 = v4 + 1;
        };
    }

    public fun quote_fullsail_v2<T0, T1>(arg0: &mut GridCtx, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg2: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg3: bool) {
        begin_hop(arg0);
        if (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::is_pause<T0, T1>(arg2) || 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::liquidity<T0, T1>(arg2) == 0) {
            zero_all_buckets(arg0);
            return
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, v1);
                let (v3, _, _, _) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_fees_amount(&v2);
                let v7 = if (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_is_exceed(&v2) || (0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_amount_in(&v2) as u128) + (v3 as u128) != (v1 as u128)) {
                    0
                } else {
                    0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::calculated_swap_result_amount_out(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v7;
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_magma<T0, T1>(arg0: &mut GridCtx, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: bool) {
        begin_hop(arg0);
        if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::is_pause<T0, T1>(arg2) || 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg2) == 0) {
            zero_all_buckets(arg0);
            return
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v1 > 0) {
                let v2 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculate_swap_result<T0, T1>(arg1, arg2, arg3, true, v1);
                let (v3, _, _, _) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_fees_amount(&v2);
                let v7 = if (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_is_exceed(&v2) || (0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_amount_in(&v2) as u128) + (v3 as u128) != (v1 as u128)) {
                    0
                } else {
                    0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::calculated_swap_result_amount_out(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = v7;
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_momentum<T0, T1>(arg0: &mut GridCtx, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool) {
        begin_hop(arg0);
        let v0 = default_sqrt_limit(arg2);
        let v1 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg1);
        let v2 = if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg1) == 0) {
            true
        } else if (arg2 && v1 <= v0) {
            true
        } else {
            !arg2 && v1 >= v0
        };
        if (v2) {
            zero_all_buckets(arg0);
            return
        };
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.cur, v3);
            if (v4 > 0) {
                let v5 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, v0, v4);
                let v6 = if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v5) == 0) {
                    0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v5)
                } else {
                    0
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v3) = v6;
            };
            v3 = v3 + 1;
        };
    }

    public fun quote_turbos<T0, T1, T2>(arg0: &mut GridCtx, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: &0x2::clock::Clock, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x2::tx_context::TxContext) {
        begin_hop(arg0);
        let v0 = default_sqrt_limit(arg2);
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1);
        let v2 = if (!0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg1)) {
            true
        } else if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1) == 0) {
            true
        } else if (arg2 && v1 <= v0) {
            true
        } else {
            !arg2 && v1 >= v0
        };
        if (v2) {
            zero_all_buckets(arg0);
            return
        };
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.cur)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.cur, v3);
            if (v4 > 0) {
                let v5 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool_fetcher::compute_swap_result<T0, T1, T2>(arg1, arg2, (v4 as u128), true, v0, arg3, arg4, arg5);
                let v6 = 0x2::bcs::new(0x2::bcs::to_bytes<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::ComputeSwapState>(&v5));
                0x2::bcs::peel_u128(&mut v6);
                0x2::bcs::peel_u128(&mut v6);
                let v7 = 0x2::bcs::peel_u128(&mut v6);
                let v8 = if (0x2::bcs::peel_u128(&mut v6) == 0 && v7 <= 18446744073709551615) {
                    (v7 as u64)
                } else {
                    0
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v3) = v8;
            };
            v3 = v3 + 1;
        };
    }

    public fun select_best(arg0: &mut GridCtx) : (u64, u64) {
        assert!(!arg0.selected, 4005);
        assert!(arg0.hops_done == arg0.expected_hops, 4004);
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        let v4 = v3;
        let v5 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.sizes)) {
            let v6 = *0x1::vector::borrow<u64>(&arg0.sizes, v0);
            let v7 = *0x1::vector::borrow<u64>(&arg0.cur, v0);
            if (v7 > v6) {
                let v8 = v7 - v6;
                let v9 = *0x1::vector::borrow<u64>(&arg0.deep_cost_in_start, v0);
                if (v8 > v9) {
                    let v10 = v8 - v9;
                    if (v10 >= arg0.min_profit && v10 > v3) {
                        v1 = (v0 as u8);
                        v2 = v6;
                        v4 = v10;
                        v5 = v9;
                    };
                };
            };
            v0 = v0 + 1;
        };
        arg0.selected = true;
        arg0.best_idx = v1;
        arg0.best_in = v2;
        arg0.best_profit = v4;
        arg0.best_deep_cost = v5;
        (v2, v4)
    }

    public fun select_best_or_abort(arg0: &mut GridCtx) : (u64, u64) {
        let (v0, v1) = select_best(arg0);
        assert!(v0 > 0 && v1 >= arg0.min_profit, 4007);
        (v0, v1)
    }

    fun try_bolt_price<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg1: &0x2::clock::Clock) : u128 {
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::get_price<T0, T1>(arg0);
        let v1 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_response_pair_data(&v0);
        if (0x1::option::is_none<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v1)) {
            return 0
        };
        let v2 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_data_price<T0, T1>(0x1::option::borrow<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v1));
        if (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::is_expired<T0, T1>(&v2, arg1)) {
            return 0
        };
        0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::get_price<T0, T1>(&v2)
    }

    fun zero_all_buckets(arg0: &mut GridCtx) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.cur)) {
            *0x1::vector::borrow_mut<u64>(&mut arg0.cur, v0) = 0;
            v0 = v0 + 1;
        };
    }

    // decompiled from Move bytecode v7
}

