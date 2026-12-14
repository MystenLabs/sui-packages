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

    fun validate(arg0: u64, arg1: u64, arg2: &vector<u64>, arg3: u64) {
        assert!(arg0 <= arg1, 101);
        assert!(arg1 - arg0 <= 3000, 102);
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

    // decompiled from Move bytecode v7
}

