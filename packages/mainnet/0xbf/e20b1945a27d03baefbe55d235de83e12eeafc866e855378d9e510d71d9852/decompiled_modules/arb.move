module 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb {
    struct Desk has key {
        id: 0x2::object::UID,
        book: 0x2::object::ID,
        manager: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager,
    }

    struct Selected has copy, drop {
        book: 0x2::object::ID,
        manager: 0x2::object::ID,
        sell_base: bool,
        principal: u64,
        projected_profit: u64,
        minimum: u64,
        candidates: u64,
    }

    fun add_candidate(arg0: &mut vector<u64>, arg1: u256, arg2: u64) {
        if (arg1 == 0 || arg1 > (arg2 as u256)) {
            return
        };
        let v0 = (arg1 as u64);
        let v1 = 0x1::vector::length<u64>(arg0);
        while (v1 > 0 && *0x1::vector::borrow<u64>(arg0, v1 - 1) > v0) {
            v1 = v1 - 1;
        };
        if (v1 == 0 || *0x1::vector::borrow<u64>(arg0, v1 - 1) != v0) {
            0x1::vector::insert<u64>(arg0, v0, v1);
        };
    }

    public entry fun blue_bq<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut Desk, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(arg8 > 4295048016 && arg8 < 79226673515401279992447579055, 105);
        let v0 = &mut arg5;
        let (v1, v2, _) = prepare<T0, T1>(arg2, arg9, arg3, arg4, v0, arg6, arg10, arg7, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg1), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1), arg11);
        let v4 = 0;
        let v5 = 0;
        let v6 = 0;
        let v7 = &arg5;
        while (v6 < 0x1::vector::length<u64>(v7)) {
            let v8 = *0x1::vector::borrow<u64>(v7, v6);
            if (v8 > v1) {
                break
            };
            v6 = v6 + 1;
            let (v9, v10) = preview<T0, T1>(arg2, arg3, arg4, v8);
            if (v9 == 0 || v10 <= v2) {
                continue
            };
            let v11 = blue_cost<T0, T1>(arg1, !arg4, v9, arg8);
            if (v11 > 0) {
                let (v12, v13) = consider(v8, net(v10, v11, 0), v4, v5);
                v5 = v13;
                v4 = v12;
            };
        };
        selected(arg9, arg4, v4, v5, v2, 0x1::vector::length<u64>(v7));
        let v14 = &mut arg9.manager;
        let (v15, v16, v17) = execute<T0, T1>(arg2, v14, arg3, !arg4, v4, arg11);
        let v18 = v16;
        let v19 = v15;
        let v20 = if (arg4) {
            0x2::coin::value<T0>(&v19)
        } else {
            0x2::coin::value<T1>(&v18)
        };
        let v21 = v4 - v20;
        let (v22, v23, v24) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, !arg4, false, v21, arg8);
        let v25 = v24;
        let v26 = v23;
        let v27 = v22;
        if (arg4) {
            assert!(0x2::balance::value<T0>(&v27) == v21, 108);
            0x2::balance::destroy_zero<T1>(v26);
            0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(&mut v19), v27);
            let v28 = &mut v18;
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), payment<T1>(v28, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v25), v2), v25);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v19, v17);
            pay<T1>(v18, v2, arg11);
        } else {
            assert!(0x2::balance::value<T1>(&v26) == v21, 108);
            0x2::balance::destroy_zero<T0>(v27);
            0x2::balance::join<T1>(0x2::coin::balance_mut<T1>(&mut v18), v26);
            let v29 = &mut v19;
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, payment<T0>(v29, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v25), v2), 0x2::balance::zero<T1>(), v25);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v18, v17);
            pay<T0>(v19, v2, arg11);
        };
    }

    fun blue_cost<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: u64, arg3: u128) : u64 {
        if (arg2 == 0) {
            return 0
        };
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg0, arg1, false, arg2, arg3);
        if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v0) || 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_specified_remaining(&v0) != 0) {
            return 0
        };
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v0)
    }

    public entry fun blue_triangle<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut Desk, arg10: u64, arg11: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg12: &mut Desk, arg13: &mut 0x2::tx_context::TxContext) {
        assert!(arg8 > 4295048016 && arg8 < 79226673515401279992447579055, 105);
        verify<T0, T2>(arg9, arg2, arg13);
        verify<T1, T2>(arg12, arg11, arg13);
        let v0 = if (arg4) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T2>(arg2, arg3)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T1, T2>(arg11, arg3)
        };
        let v1 = v0;
        let v2 = if (arg4) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T1, T2>(arg11, arg3)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T2>(arg2, arg3)
        };
        let v3 = v2;
        assert!(0x1::option::is_some<u64>(&v1) && 0x1::option::is_some<u64>(&v3), 106);
        let v4 = (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1) as u256);
        let v5 = if (arg4) {
            340282366920938463463374607431768211456
        } else {
            v4 * v4
        };
        let v6 = (0x1::option::destroy_some<u64>(v1) as u256) * v5;
        let v7 = if (arg4) {
            v4 * v4
        } else {
            340282366920938463463374607431768211456
        };
        let v8 = (0x1::option::destroy_some<u64>(v3) as u256) * v7;
        assert!(v6 > v8, 106);
        assert!(fee_bound(v6, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg1)) > v8, 112);
        let v9 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_exists<T0, T2>(arg2, &arg9.manager) && 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_exists<T1, T2>(arg11, &arg12.manager)) {
            arg10
        } else {
            arg6
        };
        assert!(arg6 >= arg10 && arg10 > 0, 104);
        if (arg4) {
            let v10 = &mut arg5;
            let (v11, _, _) = prepare<T0, T2>(arg2, arg9, arg3, true, v10, arg6, v9, arg7, 0, 0, 0, arg13);
            let v14 = &arg5;
            let v15 = 0;
            let v16 = 0;
            let v17 = 0;
            let v18 = 0;
            let v19 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T1, T2>(arg11, arg3);
            assert!(0x1::option::is_some<u64>(&v19), 106);
            while (v15 < 0x1::vector::length<u64>(v14)) {
                let v20 = *0x1::vector::borrow<u64>(v14, v15);
                if (v20 > v11) {
                    break
                };
                v15 = v15 + 1;
                let (v21, v22) = preview<T0, T2>(arg2, arg3, true, v20);
                if (v21 == 0 || v22 <= v9) {
                    continue
                };
                let (v23, v24) = bridge_size<T0, T1, T2>(arg1, arg11, v21, arg8, arg3, v22);
                let v25 = if (v23 > 0) {
                    if (v24 > 0) {
                        if (v22 > v24) {
                            v22 - v24 > v17
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                };
                if (v25) {
                    v16 = v20;
                    v17 = v22 - v24;
                    v18 = v23;
                };
            };
            selected(arg9, true, v16, v17, v9, 0x1::vector::length<u64>(v14));
            let v26 = &mut arg9.manager;
            let (v27, v28, v29) = execute<T0, T2>(arg2, v26, arg3, false, v16, arg13);
            let v30 = v28;
            let v31 = v27;
            let v32 = v16 - 0x2::coin::value<T0>(&v31);
            let (v33, v34, v35) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, false, false, v32, arg8);
            let v36 = v35;
            let v37 = v33;
            assert!(0x2::balance::value<T0>(&v37) == v32 && 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v36) == v18, 108);
            0x2::balance::destroy_zero<T1>(v34);
            let v38 = &mut arg12.manager;
            let v39 = &mut v30;
            let v40 = buy_exact<T1, T2>(arg11, v38, v39, v18, arg3, arg13);
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::coin::into_balance<T1>(v40), v36);
            0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(&mut v31), v37);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T2>(arg2, v31, v29);
            pay<T2>(v30, v9, arg13);
        } else {
            let v41 = &mut arg5;
            let (v42, _, _) = prepare<T1, T2>(arg11, arg12, arg3, true, v41, arg6, v9, arg7, 0, 0, 0, arg13);
            let v45 = &arg5;
            let v46 = 0;
            let v47 = 0;
            let v48 = 0;
            let v49 = 0;
            let v50 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T2>(arg2, arg3);
            assert!(0x1::option::is_some<u64>(&v50), 106);
            while (v46 < 0x1::vector::length<u64>(v45)) {
                let v51 = *0x1::vector::borrow<u64>(v45, v46);
                if (v51 > v42) {
                    break
                };
                v46 = v46 + 1;
                let (v52, v53) = preview<T1, T2>(arg11, arg3, true, v51);
                if (v52 == 0 || v53 <= v9) {
                    continue
                };
                let (v54, v55) = buy_cost<T0, T2>(arg2, arg3, blue_cost<T0, T1>(arg1, true, v52, arg8), v53);
                let v56 = if (v54 > 0) {
                    if (v55 > 0) {
                        if (v53 > v55) {
                            v53 - v55 > v48
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                };
                if (v56) {
                    v47 = v51;
                    v48 = v53 - v55;
                    v49 = v54;
                };
            };
            selected(arg12, true, v47, v48, v9, 0x1::vector::length<u64>(v45));
            let v57 = &mut arg12.manager;
            let (v58, v59, v60) = execute<T1, T2>(arg11, v57, arg3, false, v47, arg13);
            let v61 = v59;
            let v62 = v58;
            let v63 = v47 - 0x2::coin::value<T1>(&v62);
            let (v64, v65, v66) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, true, false, v63, arg8);
            let v67 = v66;
            let v68 = v65;
            assert!(0x2::balance::value<T1>(&v68) == v63 && 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v67) == v49, 108);
            0x2::balance::destroy_zero<T0>(v64);
            let v69 = &mut arg9.manager;
            let v70 = &mut v61;
            let v71 = buy_exact<T0, T2>(arg2, v69, v70, v49, arg3, arg13);
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::coin::into_balance<T0>(v71), 0x2::balance::zero<T1>(), v67);
            0x2::balance::join<T1>(0x2::coin::balance_mut<T1>(&mut v62), v68);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T1, T2>(arg11, v62, v60);
            pay<T2>(v61, v9, arg13);
        };
    }

    fun bridge_size<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock, arg5: u64) : (u64, u64) {
        buy_cost<T1, T2>(arg1, arg4, blue_cost<T0, T1>(arg0, false, arg2, arg3), arg5)
    }

    fun buy_cost<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: u64) : (u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        let v3 = if (arg2 == 0) {
            true
        } else if (arg2 < v2) {
            true
        } else {
            arg2 % v1 != 0
        };
        if (v3) {
            return (0, 0)
        };
        let (_, _, v6, v7) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg0, 16, arg1);
        let v8 = v7;
        let v9 = v6;
        let v10 = arg2;
        let v11 = 0;
        let v12 = 0;
        while (v10 > 0 && v12 < 0x1::vector::length<u64>(&v9)) {
            let v13 = 0x1::u64::min(v10, *0x1::vector::borrow<u64>(&v8, v12));
            v11 = v11 + ((v13 as u256) * (*0x1::vector::borrow<u64>(&v9, v12) as u256) + 1000000000 - 1) / 1000000000;
            v10 = v10 - v13;
            v12 = v12 + 1;
        };
        if (v10 > 0 || v11 == 0) {
            return (0, 0)
        };
        let v14 = (v11 * (1000000000 + (input_fee<T0, T1>(arg0) as u256)) + 1000000000 - 1) / 1000000000;
        if (v14 >= (arg3 as u256)) {
            return (0, 0)
        };
        let (v15, v16, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg0, (v14 as u64), arg1);
        if (v15 != arg2) {
            return (0, 0)
        };
        (arg2, (v14 as u64) - v16)
    }

    fun buy_exact<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &mut 0x2::coin::Coin<T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1) == 0 && 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg1) == 0, 111);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg1, arg5);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T1>(arg1, 0x2::coin::split<T1>(arg2, 0x2::coin::value<T1>(arg2), arg5), arg5);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg1, &v0, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), arg3, true, false, arg4, arg5);
        0x2::coin::join<T1>(arg2, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T1>(arg1, arg5));
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T0>(arg1, arg5);
        assert!(0x2::coin::value<T0>(&v1) == arg3, 108);
        v1
    }

    fun cetus_due<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: u64) : u64 {
        if (arg2 == 0) {
            return 0
        };
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, T1>(arg0);
        let v2 = if (arg1) {
            0x2::balance::value<T1>(v1)
        } else {
            0x2::balance::value<T0>(v0)
        };
        if (arg2 > v2) {
            return 0
        };
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, arg1, false, arg2);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v3) || 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3) != arg2) {
            return 0
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v3) + 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v3)
    }

    public entry fun cetus_triangle<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut Desk, arg10: u64, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg12: &mut 0x2::tx_context::TxContext) {
        assert!(arg8 == 79226673515401279992447579055, 105);
        let v0 = &mut arg5;
        let (v1, v2, v3) = prepare<T0, T1>(arg2, arg9, arg3, arg4, v0, arg6, arg10, arg7, 0, 0, 0, arg12);
        let v4 = (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T2>(arg1) as u256);
        let v5 = (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T2>(arg11) as u256);
        let v6 = (v3 as u256) * v5 * v5;
        let v7 = 1000000000 * v4 * v4;
        assert!(arg4 && v6 > v7 || v6 < v7, 106);
        let (v8, v9) = if (arg4) {
            (v6, v7)
        } else {
            (v7, v6)
        };
        assert!(fee_bound(fee_bound(v8, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T2>(arg1)), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T1, T2>(arg11)) > v9, 112);
        let v10 = 0;
        let v11 = 0;
        let v12 = 0;
        let v13 = &arg5;
        while (v12 < 0x1::vector::length<u64>(v13)) {
            let v14 = *0x1::vector::borrow<u64>(v13, v12);
            if (v14 > v1) {
                break
            };
            v12 = v12 + 1;
            let (v15, v16) = preview<T0, T1>(arg2, arg3, arg4, v14);
            if (v15 == 0 || v16 <= v2) {
                continue
            };
            let v17 = if (arg4) {
                via_cost<T1, T0, T2>(arg11, arg1, v15)
            } else {
                via_cost<T0, T1, T2>(arg1, arg11, v15)
            };
            if (v17 > 0) {
                let (v18, v19) = consider(v14, net(v16, v17, 0), v10, v11);
                v11 = v19;
                v10 = v18;
            };
        };
        selected(arg9, arg4, v10, v11, v2, 0x1::vector::length<u64>(v13));
        let v20 = &mut arg9.manager;
        let (v21, v22, v23) = execute<T0, T1>(arg2, v20, arg3, !arg4, v10, arg12);
        let v24 = v22;
        let v25 = v21;
        if (arg4) {
            let v26 = &mut v24;
            let v27 = &mut v25;
            via_pay<T1, T0, T2>(arg0, arg11, arg1, arg3, v26, v27, v10, v2);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v25, v23);
            pay<T1>(v24, v2, arg12);
        } else {
            let v28 = &mut v25;
            let v29 = &mut v24;
            via_pay<T0, T1, T2>(arg0, arg1, arg11, arg3, v28, v29, v10, v2);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v24, v23);
            pay<T0>(v25, v2, arg12);
        };
    }

    fun choose<T0, T1, T2, T3>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg2: &Desk, arg3: &0x2::clock::Clock, arg4: bool, arg5: bool, arg6: &vector<u64>, arg7: u64, arg8: u64, arg9: u64, arg10: u128) : (u64, u64) {
        validate(0x2::clock::timestamp_ms(arg3), arg9, arg6, arg8);
        assert!(arg7 >= arg8, 104);
        let v0 = arg4 == arg5;
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0);
        let v2 = if (arg10 >= 4295048016) {
            if (arg10 <= 79226673515401279992447579055) {
                v0 && v1 > arg10 || v1 < arg10
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 105);
        let v3 = if (arg5) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T2, T3>(arg1, arg3)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T2, T3>(arg1, arg3)
        };
        let v4 = v3;
        assert!(0x1::option::is_some<u64>(&v4) && crosses(arg4, arg5, v1, *0x1::option::borrow<u64>(&v4)), 106);
        let v5 = *0x1::option::borrow<u64>(&v4);
        let v6 = input_fee<T2, T3>(arg1);
        let v7 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg0);
        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T2, T3>(arg1);
        assert!(crosses_after_fees(v0, arg5, v1, v5, v9, v6, v7), 112);
        let v11 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_exists<T2, T3>(arg1, &arg2.manager)) {
            arg8
        } else {
            arg7
        };
        let (v12, v13, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::vault_balances<T2, T3>(arg1);
        let v15 = if (arg5) {
            v12
        } else {
            v13
        };
        let (v16, v17) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, T1>(arg0);
        let v18 = if (v0) {
            0x2::balance::value<T1>(v17)
        } else {
            0x2::balance::value<T0>(v16)
        };
        let v19 = *arg6;
        let v20 = &mut v19;
        live_sizes<T2, T3>(arg1, arg3, arg5, v5, marginal_spend(v0, arg5, v1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg0), v5, v6, v7), v6, v15, v9, v10, v20);
        let v21 = 0;
        let v22 = 0;
        let v23 = 0;
        while (v23 < 0x1::vector::length<u64>(&v19)) {
            let v24 = *0x1::vector::borrow<u64>(&v19, v23);
            v23 = v23 + 1;
            if (v24 > v15) {
                break
            };
            let (v25, v26) = if (arg5) {
                let (v27, v28, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T2, T3>(arg1, v24, arg3);
                (v27, v28)
            } else {
                let (v30, v31, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T2, T3>(arg1, v24, arg3);
                (v30, v31)
            };
            let (v33, v34) = if (arg5) {
                (v25, v26)
            } else {
                (v26, v25)
            };
            if (v33 >= v24 || v34 <= v11) {
                continue
            };
            let v35 = v24 - v33;
            if (v35 > v18) {
                continue
            };
            let v36 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, v0, false, v35);
            let v37 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v36)) {
                true
            } else if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v36) != v35) {
                true
            } else {
                !in_limit(v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_after_sqrt_price(&v36), arg10)
            };
            if (v37) {
                continue
            };
            let (v38, v39) = consider(v24, net(v34, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v36), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v36)), v21, v22);
            v22 = v39;
            v21 = v38;
            if (!crosses(arg4, arg5, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_after_sqrt_price(&v36), v5)) {
                break
            };
        };
        assert!(v22 >= v11, 107);
        let v40 = Selected{
            book             : arg2.book,
            manager          : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(&arg2.manager),
            sell_base        : arg5,
            principal        : v21,
            projected_profit : v22,
            minimum          : v11,
            candidates       : 0x1::vector::length<u64>(&v19),
        };
        0x2::event::emit<Selected>(v40);
        (v21, v11)
    }

    fun consider(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (u64, u64) {
        if (arg1 > arg3 || arg1 == arg3 && arg0 < arg2) {
            (arg0, arg1)
        } else {
            (arg2, arg3)
        }
    }

    fun crosses(arg0: bool, arg1: bool, arg2: u128, arg3: u64) : bool {
        let (v0, v1) = if (arg0) {
            ((arg3 as u256) * (arg2 as u256) * (arg2 as u256), 1000000000 * 340282366920938463463374607431768211456)
        } else {
            ((arg3 as u256) * 340282366920938463463374607431768211456, 1000000000 * (arg2 as u256) * (arg2 as u256))
        };
        arg3 > 0 && (arg1 && v0 > v1 || v0 < v1)
    }

    fun crosses_after_fees(arg0: bool, arg1: bool, arg2: u128, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : bool {
        let v0 = if (arg6 >= 1000000) {
            true
        } else if (arg3 == 0) {
            true
        } else {
            arg4 == 0
        };
        if (v0) {
            return false
        };
        let v1 = (arg4 as u256);
        let (v2, v3) = if (arg1) {
            (v1, (v1 * (arg3 as u256) + 1000000000 - 1) / 1000000000)
        } else {
            (v1 * (arg3 as u256) / 1000000000, v1)
        };
        if (v2 == 0) {
            return true
        };
        if (v2 > 18446744073709551615) {
            return false
        };
        arg0 && (arg2 as u256) * (arg2 as u256) > (v2 + v2 * (arg5 as u256) / 1000000000) * 1000000 * 340282366920938463463374607431768211456 / v3 * ((1000000 - arg6) as u256) || (arg2 as u256) * (arg2 as u256) <= (v3 * ((1000000 - arg6) as u256) * 340282366920938463463374607431768211456 - 1) / (v2 + v2 * (arg5 as u256) / 1000000000) * 1000000
    }

    fun execute<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &0x2::clock::Clock, arg3: bool, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg1) == 0 && 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg1) == 0, 111);
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        let v3 = if (arg3) {
            let (v4, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg0, arg4, arg2);
            v4
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::math::div(arg4, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::float_scaling() + input_fee<T0, T1>(arg0))
        };
        let v7 = v3 - v3 % v1;
        assert!(v7 >= v2, 108);
        let v8 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg1, arg5);
        let v9 = if (arg3) {
            let (v10, v11) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg4, arg5);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T1>(arg1, v10, arg5);
            v11
        } else {
            let (v12, v13) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg4, arg5);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T0>(arg1, v12, arg5);
            v13
        };
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg1, &v8, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), v7, arg3, false, arg2, arg5);
        (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T0>(arg1, arg5), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_all<T1>(arg1, arg5), v9)
    }

    fun fee_bound(arg0: u256, arg1: u64) : u256 {
        assert!(arg1 < 1000000, 112);
        arg0 - arg0 / 1000000 * (arg1 as u256) + arg0 % 1000000 * (arg1 as u256) / 1000000
    }

    fun in_limit(arg0: bool, arg1: u128, arg2: u128) : bool {
        arg0 && arg1 >= arg2 || arg1 <= arg2
    }

    fun input_fee<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>) : u64 {
        let (v0, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg0);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::math::mul(v0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::fee_penalty_multiplier())
    }

    fun live_sizes<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64, arg4: u256, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &mut vector<u64>) {
        let v0 = (arg7 as u256);
        let v1 = (arg3 as u256);
        let v2 = 1000000000 + (arg5 as u256);
        let v3 = if (arg2) {
            0x1::u256::min(arg4, (arg6 as u256)) * 1000000000 / v2
        } else {
            0x1::u256::min(arg4, (arg6 as u256)) * 1000000000 / v2 * 1000000000 / v1
        };
        let (v4, v5) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg0, arg3, arg3, arg2, arg1);
        let v6 = v5;
        let v7 = v4;
        let v8 = if (0x1::vector::is_empty<u64>(&v7)) {
            0
        } else {
            (*0x1::vector::borrow<u64>(&v6, 0) as u256)
        };
        let v9 = v3 / v0 * v0;
        let v10 = 0x1::vector::empty<u256>();
        let v11 = &mut v10;
        0x1::vector::push_back<u256>(v11, v9);
        0x1::vector::push_back<u256>(v11, v9 + v0);
        0x1::vector::push_back<u256>(v11, v8);
        while (!0x1::vector::is_empty<u256>(&v10)) {
            let v12 = 0x1::vector::pop_back<u256>(&mut v10);
            if (v12 < (arg8 as u256) || v12 > 18446744073709551615) {
                continue
            };
            let v13 = if (arg2) {
                v12
            } else {
                (v12 * v1 + 1000000000 - 1) / 1000000000
            };
            if (v13 > (arg6 as u256)) {
                continue
            };
            add_candidate(arg9, (v13 * v2 + 1000000000 - 1) / 1000000000, arg6);
        };
    }

    public entry fun managed_bq<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut Desk, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        verify<T0, T1>(arg9, arg2, arg11);
        let (v0, v1) = choose<T0, T1, T0, T1>(arg1, arg2, arg9, arg3, false, arg4, &arg5, arg6, arg10, arg7, arg8);
        if (arg4) {
            let v2 = &mut arg9.manager;
            let (v3, v4, v5) = execute<T0, T1>(arg2, v2, arg3, false, v0, arg11);
            let v6 = v4;
            let v7 = v3;
            let v8 = &mut v7;
            let v9 = &mut v6;
            replenish_a<T0, T1>(arg0, arg1, arg3, v8, v9, v0, v1, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v7, v5);
            pay<T1>(v6, v1, arg11);
        } else {
            let v10 = &mut arg9.manager;
            let (v11, v12, v13) = execute<T0, T1>(arg2, v10, arg3, true, v0, arg11);
            let v14 = v12;
            let v15 = v11;
            let v16 = &mut v15;
            let v17 = &mut v14;
            replenish_b<T0, T1>(arg0, arg1, arg3, v16, v17, v0, v1, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v14, v13);
            pay<T0>(v15, v1, arg11);
        };
    }

    public entry fun managed_qb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut Desk, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        verify<T0, T1>(arg9, arg2, arg11);
        let (v0, v1) = choose<T1, T0, T0, T1>(arg1, arg2, arg9, arg3, true, arg4, &arg5, arg6, arg10, arg7, arg8);
        if (arg4) {
            let v2 = &mut arg9.manager;
            let (v3, v4, v5) = execute<T0, T1>(arg2, v2, arg3, false, v0, arg11);
            let v6 = v4;
            let v7 = v3;
            let v8 = &mut v6;
            let v9 = &mut v7;
            replenish_b<T1, T0>(arg0, arg1, arg3, v8, v9, v0, v1, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v7, v5);
            pay<T1>(v6, v1, arg11);
        } else {
            let v10 = &mut arg9.manager;
            let (v11, v12, v13) = execute<T0, T1>(arg2, v10, arg3, true, v0, arg11);
            let v14 = v12;
            let v15 = v11;
            let v16 = &mut v14;
            let v17 = &mut v15;
            replenish_a<T1, T0>(arg0, arg1, arg3, v16, v17, v0, v1, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v14, v13);
            pay<T0>(v15, v1, arg11);
        };
    }

    fun marginal_spend(arg0: bool, arg1: bool, arg2: u128, arg3: u128, arg4: u64, arg5: u64, arg6: u64) : u256 {
        let v0 = if (arg6 >= 1000000) {
            true
        } else if (arg4 == 0) {
            true
        } else {
            arg3 == 0
        };
        if (v0) {
            return 0
        };
        let (v1, v2) = if (arg1) {
            ((arg4 as u256), 1000000000)
        } else {
            (1000000000, (arg4 as u256))
        };
        let v3 = if (arg0) {
            (v2 * (1000000000 + (arg5 as u256)) * 1000000 << 96) / v1 * 1000000000 * ((1000000 - arg6) as u256)
        } else {
            (v1 * 1000000000 * ((1000000 - arg6) as u256) << 96) / v2 * (1000000000 + (arg5 as u256)) * 1000000
        };
        if (v3 == 0 || v3 > 340282366920938463463374607431768211455) {
            return 0
        };
        let v4 = (0x1::u128::sqrt((v3 as u128)) as u256) << 16;
        let v5 = (arg2 as u256);
        if (arg0) {
            if (v5 <= v4) {
                return 0
            };
            (arg3 as u256) * (v5 - v4) >> 64
        } else {
            if (v5 >= v4) {
                return 0
            };
            ((arg3 as u256) * (v4 - v5) / v4 << 64) / v5
        }
    }

    fun net(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg0 <= arg1 || arg0 - arg1 <= arg2) {
            0
        } else {
            arg0 - arg1 - arg2
        }
    }

    fun new_desk(arg0: 0x2::object::ID, arg1: &mut 0x2::tx_context::TxContext) : Desk {
        Desk{
            id      : 0x2::object::new(arg1),
            book    : arg0,
            manager : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::new(arg1),
        }
    }

    public fun open<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::share_object<Desk>(new_desk(0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg0), arg1));
    }

    fun pay<T0>(arg0: 0x2::coin::Coin<T0>, arg1: u64, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::coin::value<T0>(&arg0) >= arg1, 109);
        0x2::coin::send_funds<T0>(arg0, 0x2::tx_context::sender(arg2));
    }

    fun payment<T0>(arg0: &mut 0x2::coin::Coin<T0>, arg1: u64, arg2: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0 && net(0x2::coin::value<T0>(arg0), arg1, 0) >= arg2, 109);
        0x2::balance::split<T0>(0x2::coin::balance_mut<T0>(arg0), arg1)
    }

    fun prepare<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &Desk, arg2: &0x2::clock::Clock, arg3: bool, arg4: &mut vector<u64>, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: &0x2::tx_context::TxContext) : (u64, u64, u64) {
        verify<T0, T1>(arg1, arg0, arg11);
        validate(0x2::clock::timestamp_ms(arg2), arg7, arg4, arg6);
        assert!(arg5 >= arg6, 104);
        let v0 = if (arg3) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T1>(arg0, arg2)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T1>(arg0, arg2)
        };
        let v1 = v0;
        assert!(0x1::option::is_some<u64>(&v1), 106);
        let v2 = 0x1::option::destroy_some<u64>(v1);
        let (v3, v4, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::vault_balances<T0, T1>(arg0);
        let v6 = if (arg3) {
            v3
        } else {
            v4
        };
        let v7 = input_fee<T0, T1>(arg0);
        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        let v11 = if (arg8 == 0) {
            0
        } else {
            assert!(crosses(false, arg3, arg8, v2), 106);
            assert!(crosses_after_fees(!arg3, arg3, arg8, v2, v9, v7, arg10), 112);
            marginal_spend(!arg3, arg3, arg8, arg9, v2, v7, arg10)
        };
        live_sizes<T0, T1>(arg0, arg2, arg3, v2, v11, v7, v6, v9, v10, arg4);
        let v12 = if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_exists<T0, T1>(arg0, &arg1.manager)) {
            arg6
        } else {
            arg5
        };
        (v6, v12, v2)
    }

    fun preview<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64) : (u64, u64) {
        let (v0, v1) = if (arg2) {
            let (v2, v3, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg0, arg3, arg1);
            (v2, v3)
        } else {
            let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg0, arg3, arg1);
            (v5, v6)
        };
        let (v8, v9) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        if (v8 >= arg3) {
            (0, 0)
        } else {
            (arg3 - v8, v9)
        }
    }

    fun replenish_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::coin::Coin<T0>, arg4: &mut 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: u128) {
        assert!(arg5 > 0x2::coin::value<T0>(arg3), 108);
        let v0 = arg5 - 0x2::coin::value<T0>(arg3);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, false, v0, arg7, arg2);
        let v4 = v3;
        let v5 = v1;
        assert!(0x2::balance::value<T0>(&v5) == v0, 108);
        0x2::balance::destroy_zero<T1>(v2);
        0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(arg3), v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), payment<T1>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4), arg6), v4);
    }

    fun replenish_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::coin::Coin<T0>, arg4: &mut 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: u128) {
        assert!(arg5 > 0x2::coin::value<T1>(arg4), 108);
        let v0 = arg5 - 0x2::coin::value<T1>(arg4);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, false, v0, arg7, arg2);
        let v4 = v3;
        let v5 = v2;
        assert!(0x2::balance::value<T1>(&v5) == v0, 108);
        0x2::balance::destroy_zero<T0>(v1);
        0x2::balance::join<T1>(0x2::coin::balance_mut<T1>(arg4), v5);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, payment<T0>(arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4), arg6), 0x2::balance::zero<T1>(), v4);
    }

    fun selected(arg0: &Desk, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        assert!(arg2 > 0 && arg3 >= arg4, 107);
        let v0 = Selected{
            book             : arg0.book,
            manager          : 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(&arg0.manager),
            sell_base        : arg1,
            principal        : arg2,
            projected_profit : arg3,
            minimum          : arg4,
            candidates       : arg5,
        };
        0x2::event::emit<Selected>(v0);
    }

    public entry fun turbo_bq<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut Desk, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(arg8 > 4295048016 && arg8 < 79226673515401279992447579055, 105);
        let v0 = &mut arg5;
        let (v1, v2, _) = prepare<T0, T1>(arg2, arg9, arg3, arg4, v0, arg6, arg10, arg7, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1), (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1) as u64), arg11);
        let v4 = 0;
        let v5 = 0;
        let v6 = 0;
        let v7 = &arg5;
        while (v6 < 0x1::vector::length<u64>(v7)) {
            let v8 = *0x1::vector::borrow<u64>(v7, v6);
            if (v8 > v1) {
                break
            };
            v6 = v6 + 1;
            let (v9, v10) = preview<T0, T1>(arg2, arg3, arg4, v8);
            if (v9 == 0 || v10 <= v2) {
                continue
            };
            let v11 = turbo_cost<T0, T1, T2>(arg0, arg1, arg3, !arg4, v9, arg8, arg11);
            if (v11 > 0) {
                let (v12, v13) = consider(v8, net(v10, v11, 0), v4, v5);
                v5 = v13;
                v4 = v12;
            };
        };
        selected(arg9, arg4, v4, v5, v2, 0x1::vector::length<u64>(v7));
        let v14 = &mut arg9.manager;
        let (v15, v16, v17) = execute<T0, T1>(arg2, v14, arg3, !arg4, v4, arg11);
        let v18 = v16;
        let v19 = v15;
        let v20 = if (arg4) {
            0x2::coin::value<T0>(&v19)
        } else {
            0x2::coin::value<T1>(&v18)
        };
        let v21 = v4 - v20;
        let (v22, v23, v24) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg11), !arg4, (v21 as u128), false, arg8, arg3, arg0, arg11);
        let v25 = v24;
        let v26 = v23;
        let v27 = v22;
        let (_, v29, v30) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v25);
        assert!(v29 != arg4 && v30 > 0, 108);
        if (arg4) {
            assert!(0x2::coin::value<T0>(&v27) == v21 && 0x2::coin::value<T1>(&v26) == 0, 108);
            assert!(net(0x2::coin::value<T1>(&v18), v30, 0) >= v2, 109);
            0x2::coin::join<T0>(&mut v19, v27);
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::zero<T0>(arg11), 0x2::coin::split<T1>(&mut v18, v30, arg11), v25, arg0);
            0x2::coin::destroy_zero<T1>(v26);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v19, v17);
            pay<T1>(v18, v2, arg11);
        } else {
            assert!(0x2::coin::value<T1>(&v26) == v21 && 0x2::coin::value<T0>(&v27) == 0, 108);
            assert!(net(0x2::coin::value<T0>(&v19), v30, 0) >= v2, 109);
            0x2::coin::join<T1>(&mut v18, v26);
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::split<T0>(&mut v19, v30, arg11), 0x2::coin::zero<T1>(arg11), v25, arg0);
            0x2::coin::destroy_zero<T0>(v27);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v18, v17);
            pay<T0>(v19, v2, arg11);
        };
    }

    fun turbo_cost<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &0x2::clock::Clock, arg3: bool, arg4: u64, arg5: u128, arg6: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool_fetcher::compute_swap_result<T0, T1, T2>(arg1, arg3, (arg4 as u128), false, arg5, arg2, arg0, arg6);
        let v1 = 0x2::bcs::new(0x1::bcs::to_bytes<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::ComputeSwapState>(&v0));
        let (v2, v3) = if (arg3) {
            (0x2::bcs::peel_u128(&mut v1), 0x2::bcs::peel_u128(&mut v1))
        } else {
            (0x2::bcs::peel_u128(&mut v1), 0x2::bcs::peel_u128(&mut v1))
        };
        let v4 = if (0x2::bcs::peel_u128(&mut v1) != 0) {
            true
        } else if (v3 != (arg4 as u128)) {
            true
        } else {
            v2 > 18446744073709551615
        };
        if (v4) {
            0
        } else {
            (v2 as u64)
        }
    }

    public(friend) fun unlock<T0, T1>(arg0: &mut Desk, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::tx_context::TxContext) : &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager {
        verify<T0, T1>(arg0, arg1, arg2);
        &mut arg0.manager
    }

    fun validate(arg0: u64, arg1: u64, arg2: &vector<u64>, arg3: u64) {
        assert!(arg0 <= arg1, 101);
        assert!(arg1 - arg0 <= 15000, 102);
        assert!(arg3 > 0, 104);
        assert!(0x1::vector::length<u64>(arg2) > 0 && 0x1::vector::length<u64>(arg2) <= 16, 103);
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(arg2)) {
            assert!(*0x1::vector::borrow<u64>(arg2, v1) > v0, 103);
            v0 = *0x1::vector::borrow<u64>(arg2, v1);
            v1 = v1 + 1;
        };
    }

    fun verify<T0, T1>(arg0: &Desk, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.book == 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1) && 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::owner(&arg0.manager) == 0x2::tx_context::sender(arg2), 110);
    }

    fun via_cost<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg2: u64) : u64 {
        cetus_due<T0, T2>(arg0, true, cetus_due<T1, T2>(arg1, false, arg2))
    }

    fun via_pay<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::coin::Coin<T0>, arg5: &mut 0x2::coin::Coin<T1>, arg6: u64, arg7: u64) {
        assert!(arg6 > 0x2::coin::value<T1>(arg5), 108);
        let v0 = arg6 - 0x2::coin::value<T1>(arg5);
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg0, arg2, false, false, v0, 79226673515401279992447579055, arg3);
        let v4 = v3;
        let v5 = v1;
        assert!(0x2::balance::value<T1>(&v5) == v0, 108);
        0x2::balance::destroy_zero<T2>(v2);
        let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T2>(&v4);
        let (v7, v8, v9) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T2>(arg0, arg1, true, false, v6, 4295048016, arg3);
        let v10 = v9;
        let v11 = v8;
        assert!(0x2::balance::value<T2>(&v11) == v6, 108);
        0x2::balance::destroy_zero<T0>(v7);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T2>(arg0, arg1, payment<T0>(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T2>(&v10), arg7), 0x2::balance::zero<T2>(), v10);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg0, arg2, 0x2::balance::zero<T1>(), v11, v4);
        0x2::balance::join<T1>(0x2::coin::balance_mut<T1>(arg5), v5);
    }

    // decompiled from Move bytecode v7
}

