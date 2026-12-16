module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::router_with_partner {
    public fun swap_with_partner<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: bool, arg6: bool, arg7: u64, arg8: u128, arg9: bool, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1) = swap_with_partner_internal<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg11, arg12);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5) = if (arg5) {
            (0x2::coin::value<T0>(&arg3) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T1>(&v2) - 0x2::coin::value<T1>(&arg4))
        } else {
            (0x2::coin::value<T1>(&arg4) - 0x2::coin::value<T1>(&v2), 0x2::coin::value<T0>(&v3) - 0x2::coin::value<T0>(&arg3))
        };
        check_amount_limit(arg6, v4, v5, arg10);
        (v3, v2)
    }

    fun check_amount_limit(arg0: bool, arg1: u64, arg2: u64, arg3: u64) {
        if (arg0) {
            assert!(arg2 >= arg3, 6);
        } else {
            assert!(arg1 <= arg3, 6);
        };
    }

    fun check_quote_price_limit(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::CalculatedSwapResult, arg1: bool, arg2: u128) {
        assert!(arg1 && 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_after_sqrt_price(arg0) >= arg2 || 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_after_sqrt_price(arg0) <= arg2, 7);
    }

    public fun swap_ab_bc_with_partner<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ab_bc_with_partner_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg12, arg13);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg6, 0x2::coin::value<T0>(&arg4) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg5), arg11);
        (v3, v2)
    }

    fun swap_ab_bc_with_partner_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg6) {
            let v2 = 0x2::coin::zero<T1>(arg12);
            let (v3, v4) = swap_with_partner_internal<T0, T1>(arg0, arg1, arg3, arg4, v2, true, true, arg7, arg9, false, arg11, arg12);
            let v5 = v4;
            let (v6, v7) = swap_with_partner_internal<T1, T2>(arg0, arg2, arg3, v5, arg5, true, true, 0x2::coin::value<T1>(&v5), arg10, false, arg11, arg12);
            let v8 = v6;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v3, v7)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T1, T2>(arg0, arg2, true, false, arg8);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, true, arg10);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg12);
            let (v14, v15) = swap_with_partner_internal<T0, T1>(arg0, arg1, arg3, arg4, v13, true, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg9, false, arg11, arg12);
            let (v16, v17) = swap_with_partner_internal<T1, T2>(arg0, arg2, arg3, v15, arg5, true, false, arg8, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_sqrt_price(), false, arg11, arg12);
            let v18 = v16;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v14, v17)
        }
    }

    public fun swap_ab_cb_with_partner<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ab_cb_with_partner_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg12, arg13);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg6, 0x2::coin::value<T0>(&arg4) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg5), arg11);
        (v3, v2)
    }

    fun swap_ab_cb_with_partner_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg6) {
            let v2 = 0x2::coin::zero<T1>(arg12);
            let (v3, v4) = swap_with_partner_internal<T0, T1>(arg0, arg1, arg3, arg4, v2, true, true, arg7, arg9, false, arg11, arg12);
            let v5 = v4;
            let (v6, v7) = swap_with_partner_internal<T2, T1>(arg0, arg2, arg3, arg5, v5, false, true, 0x2::coin::value<T1>(&v5), arg10, false, arg11, arg12);
            let v8 = v7;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v3, v6)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T2, T1>(arg0, arg2, false, false, arg8);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, false, arg10);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg12);
            let (v14, v15) = swap_with_partner_internal<T0, T1>(arg0, arg1, arg3, arg4, v13, true, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg9, false, arg11, arg12);
            let (v16, v17) = swap_with_partner_internal<T2, T1>(arg0, arg2, arg3, arg5, v15, false, false, arg8, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price(), false, arg11, arg12);
            let v18 = v17;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v14, v16)
        }
    }

    public fun swap_ba_bc_with_partner<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ba_bc_with_partner_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg12, arg13);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg6, 0x2::coin::value<T0>(&arg4) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg5), arg11);
        (v3, v2)
    }

    fun swap_ba_bc_with_partner_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg6) {
            let v2 = 0x2::coin::zero<T1>(arg12);
            let (v3, v4) = swap_with_partner_internal<T1, T0>(arg0, arg1, arg3, v2, arg4, false, true, arg7, arg9, false, arg11, arg12);
            let v5 = v3;
            let (v6, v7) = swap_with_partner_internal<T1, T2>(arg0, arg2, arg3, v5, arg5, true, true, 0x2::coin::value<T1>(&v5), arg10, false, arg11, arg12);
            let v8 = v6;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v4, v7)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T1, T2>(arg0, arg2, true, false, arg8);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, true, arg10);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg12);
            let (v14, v15) = swap_with_partner_internal<T1, T0>(arg0, arg1, arg3, v13, arg4, false, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg9, false, arg11, arg12);
            let (v16, v17) = swap_with_partner_internal<T1, T2>(arg0, arg2, arg3, v14, arg5, true, false, arg8, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_sqrt_price(), false, arg11, arg12);
            let v18 = v16;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v15, v17)
        }
    }

    public fun swap_ba_cb_with_partner<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ba_cb_with_partner_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg12, arg13);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg6, 0x2::coin::value<T0>(&arg4) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg5), arg11);
        (v3, v2)
    }

    fun swap_ba_cb_with_partner_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T2>, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg6) {
            let v2 = 0x2::coin::zero<T1>(arg12);
            let (v3, v4) = swap_with_partner_internal<T1, T0>(arg0, arg1, arg3, v2, arg4, false, true, arg7, arg9, false, arg11, arg12);
            let v5 = v3;
            let (v6, v7) = swap_with_partner_internal<T2, T1>(arg0, arg2, arg3, arg5, v5, false, true, 0x2::coin::value<T1>(&v5), arg10, false, arg11, arg12);
            let v8 = v7;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v4, v6)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T2, T1>(arg0, arg2, false, false, arg8);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, false, arg10);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg12);
            let (v14, v15) = swap_with_partner_internal<T1, T0>(arg0, arg1, arg3, v13, arg4, false, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg9, false, arg11, arg12);
            let (v16, v17) = swap_with_partner_internal<T2, T1>(arg0, arg2, arg3, arg5, v14, false, false, arg8, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price(), false, arg11, arg12);
            let v18 = v17;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v15, v16)
        }
    }

    fun swap_with_partner_internal<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: bool, arg6: bool, arg7: u64, arg8: u128, arg9: bool, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = arg7;
        if (arg6 && arg9) {
            let v1 = if (arg5) {
                0x2::coin::value<T0>(&arg3)
            } else {
                0x2::coin::value<T1>(&arg4)
            };
            v0 = v1;
        };
        let v2 = if (arg5) {
            0x2::coin::value<T0>(&arg3)
        } else {
            0x2::coin::value<T1>(&arg4)
        };
        let v3 = if (arg6) {
            0
        } else {
            18446744073709551615
        };
        let (v4, v5) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::swap_with_partner<T0, T1>(arg0, arg1, arg2, 0x2::coin::into_balance<T0>(arg3), 0x2::coin::into_balance<T1>(arg4), arg5, arg6, v0, v3, arg8, arg10);
        let v6 = 0x2::coin::from_balance<T0>(v4, arg11);
        let v7 = 0x2::coin::from_balance<T1>(v5, arg11);
        if (arg6) {
            let v8 = if (arg5) {
                0x2::coin::value<T0>(&v6)
            } else {
                0x2::coin::value<T1>(&v7)
            };
            assert!(v2 - v8 == v0, 1);
        };
        (v6, v7)
    }

    // decompiled from Move bytecode v7
}

