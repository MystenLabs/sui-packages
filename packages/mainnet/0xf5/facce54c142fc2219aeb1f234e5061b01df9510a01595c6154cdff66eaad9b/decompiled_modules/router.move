module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::router {
    struct CalculatedRouterSwapResult has copy, drop, store {
        amount_in: u64,
        amount_medium: u64,
        amount_out: u64,
        is_exceed: bool,
        current_sqrt_price_ab: u128,
        current_sqrt_price_cd: u128,
        target_sqrt_price_ab: u128,
        target_sqrt_price_cd: u128,
    }

    struct CalculatedRouterSwapResultEvent has copy, drop {
        data: CalculatedRouterSwapResult,
    }

    public fun swap<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: bool, arg5: bool, arg6: u64, arg7: u128, arg8: bool, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1) = swap_internal<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg10, arg11);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5) = if (arg4) {
            (0x2::coin::value<T0>(&arg2) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T1>(&v2) - 0x2::coin::value<T1>(&arg3))
        } else {
            (0x2::coin::value<T1>(&arg3) - 0x2::coin::value<T1>(&v2), 0x2::coin::value<T0>(&v3) - 0x2::coin::value<T0>(&arg2))
        };
        check_amount_limit(arg5, v4, v5, arg9);
        (v3, v2)
    }

    public fun calculate_router_swap_result<T0, T1, T2, T3>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T3>, arg2: bool, arg3: bool, arg4: bool, arg5: u64) {
        assert!(0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>>(arg0) != 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T3>>(arg1), 8);
        let v0 = if (arg2) {
            0x1::type_name::with_defining_ids<T1>()
        } else {
            0x1::type_name::with_defining_ids<T0>()
        };
        let v1 = if (arg3) {
            0x1::type_name::with_defining_ids<T2>()
        } else {
            0x1::type_name::with_defining_ids<T3>()
        };
        assert!(v0 == v1, 9);
        if (arg4) {
            let v2 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap<T0, T1>(arg0, arg2, arg4, arg5);
            let v3 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_amount_out(&v2);
            if (0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_is_exceed(&v2) || v3 > 18446744073709551615) {
                emit_failed_router_swap_result();
                return
            };
            let v4 = (v3 as u64);
            let v5 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap<T2, T3>(arg1, arg3, arg4, v4);
            let v6 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_amount_out(&v5);
            if (0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_is_exceed(&v5) || v6 > 18446744073709551615) {
                emit_failed_router_swap_result();
                return
            };
            let v7 = CalculatedRouterSwapResult{
                amount_in             : arg5,
                amount_medium         : v4,
                amount_out            : (v6 as u64),
                is_exceed             : false,
                current_sqrt_price_ab : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T0, T1>(arg0),
                current_sqrt_price_cd : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T2, T3>(arg1),
                target_sqrt_price_ab  : 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_after_sqrt_price(&v2),
                target_sqrt_price_cd  : 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_after_sqrt_price(&v5),
            };
            let v8 = CalculatedRouterSwapResultEvent{data: v7};
            0x2::event::emit<CalculatedRouterSwapResultEvent>(v8);
        } else {
            let v9 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap<T2, T3>(arg1, arg3, arg4, arg5);
            let v10 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_amount_in(&v9) + 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_fee_amount(&v9);
            if (0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_is_exceed(&v9) || v10 > 18446744073709551615) {
                emit_failed_router_swap_result();
                return
            };
            let v11 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap<T0, T1>(arg0, arg2, arg4, (v10 as u64));
            let v12 = 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_amount_in(&v11) + 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_fee_amount(&v11);
            if (0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_is_exceed(&v11) || v12 > 18446744073709551615) {
                emit_failed_router_swap_result();
                return
            };
            let v13 = CalculatedRouterSwapResult{
                amount_in             : (v12 as u64),
                amount_medium         : (v10 as u64),
                amount_out            : arg5,
                is_exceed             : false,
                current_sqrt_price_ab : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T0, T1>(arg0),
                current_sqrt_price_cd : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::current_sqrt_price<T2, T3>(arg1),
                target_sqrt_price_ab  : 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_after_sqrt_price(&v11),
                target_sqrt_price_cd  : 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::expect_swap::expect_swap_result_after_sqrt_price(&v9),
            };
            let v14 = CalculatedRouterSwapResultEvent{data: v13};
            0x2::event::emit<CalculatedRouterSwapResultEvent>(v14);
        };
    }

    fun check_amount_limit(arg0: bool, arg1: u64, arg2: u64, arg3: u64) {
        if (arg0) {
            assert!(arg2 >= arg3, 6);
        } else {
            assert!(arg1 <= arg3, 6);
        };
    }

    public fun check_coin_threshold<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(arg0) >= arg1, 4);
    }

    fun check_quote_price_limit(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::CalculatedSwapResult, arg1: bool, arg2: u128) {
        assert!(arg1 && 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_after_sqrt_price(arg0) >= arg2 || 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_after_sqrt_price(arg0) <= arg2, 7);
    }

    fun emit_failed_router_swap_result() {
        let v0 = CalculatedRouterSwapResult{
            amount_in             : 0,
            amount_medium         : 0,
            amount_out            : 0,
            is_exceed             : true,
            current_sqrt_price_ab : 0,
            current_sqrt_price_cd : 0,
            target_sqrt_price_ab  : 0,
            target_sqrt_price_cd  : 0,
        };
        let v1 = CalculatedRouterSwapResultEvent{data: v0};
        0x2::event::emit<CalculatedRouterSwapResultEvent>(v1);
    }

    public fun swap_ab_bc<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ab_bc_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg11, arg12);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg5, 0x2::coin::value<T0>(&arg3) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg4), arg10);
        (v3, v2)
    }

    fun swap_ab_bc_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg5) {
            let v2 = 0x2::coin::zero<T1>(arg11);
            let (v3, v4) = swap_internal<T0, T1>(arg0, arg1, arg3, v2, true, true, arg6, arg8, false, arg10, arg11);
            let v5 = v4;
            let (v6, v7) = swap_internal<T1, T2>(arg0, arg2, v5, arg4, true, true, 0x2::coin::value<T1>(&v5), arg9, false, arg10, arg11);
            let v8 = v6;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v3, v7)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T1, T2>(arg0, arg2, true, false, arg7);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, true, arg9);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg11);
            let (v14, v15) = swap_internal<T0, T1>(arg0, arg1, arg3, v13, true, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg8, false, arg10, arg11);
            let (v16, v17) = swap_internal<T1, T2>(arg0, arg2, v15, arg4, true, false, arg7, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_sqrt_price(), false, arg10, arg11);
            let v18 = v16;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v14, v17)
        }
    }

    public fun swap_ab_cb<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ab_cb_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg11, arg12);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg5, 0x2::coin::value<T0>(&arg3) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg4), arg10);
        (v3, v2)
    }

    fun swap_ab_cb_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg5) {
            let v2 = 0x2::coin::zero<T1>(arg11);
            let (v3, v4) = swap_internal<T0, T1>(arg0, arg1, arg3, v2, true, true, arg6, arg8, false, arg10, arg11);
            let v5 = v4;
            let (v6, v7) = swap_internal<T2, T1>(arg0, arg2, arg4, v5, false, true, 0x2::coin::value<T1>(&v5), arg9, false, arg10, arg11);
            let v8 = v7;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v3, v6)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T2, T1>(arg0, arg2, false, false, arg7);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, false, arg9);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg11);
            let (v14, v15) = swap_internal<T0, T1>(arg0, arg1, arg3, v13, true, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg8, false, arg10, arg11);
            let (v16, v17) = swap_internal<T2, T1>(arg0, arg2, arg4, v15, false, false, arg7, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price(), false, arg10, arg11);
            let v18 = v17;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v14, v16)
        }
    }

    public fun swap_ba_bc<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ba_bc_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg11, arg12);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg5, 0x2::coin::value<T0>(&arg3) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg4), arg10);
        (v3, v2)
    }

    fun swap_ba_bc_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T2>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg5) {
            let v2 = 0x2::coin::zero<T1>(arg11);
            let (v3, v4) = swap_internal<T1, T0>(arg0, arg1, v2, arg3, false, true, arg6, arg8, false, arg10, arg11);
            let v5 = v3;
            let (v6, v7) = swap_internal<T1, T2>(arg0, arg2, v5, arg4, true, true, 0x2::coin::value<T1>(&v5), arg9, false, arg10, arg11);
            let v8 = v6;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v4, v7)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T1, T2>(arg0, arg2, true, false, arg7);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, true, arg9);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg11);
            let (v14, v15) = swap_internal<T1, T0>(arg0, arg1, v13, arg3, false, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg8, false, arg10, arg11);
            let (v16, v17) = swap_internal<T1, T2>(arg0, arg2, v14, arg4, true, false, arg7, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_sqrt_price(), false, arg10, arg11);
            let v18 = v16;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v15, v17)
        }
    }

    public fun swap_ba_cb<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        let (v0, v1) = swap_ba_cb_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg11, arg12);
        let v2 = v1;
        let v3 = v0;
        check_amount_limit(arg5, 0x2::coin::value<T0>(&arg3) - 0x2::coin::value<T0>(&v3), 0x2::coin::value<T2>(&v2) - 0x2::coin::value<T2>(&arg4), arg10);
        (v3, v2)
    }

    fun swap_ba_cb_internal<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T1, T0>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T2, T1>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T2>, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: u128, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T2>) {
        if (arg5) {
            let v2 = 0x2::coin::zero<T1>(arg11);
            let (v3, v4) = swap_internal<T1, T0>(arg0, arg1, v2, arg3, false, true, arg6, arg8, false, arg10, arg11);
            let v5 = v3;
            let (v6, v7) = swap_internal<T2, T1>(arg0, arg2, arg4, v5, false, true, 0x2::coin::value<T1>(&v5), arg9, false, arg10, arg11);
            let v8 = v7;
            assert!(0x2::coin::value<T1>(&v8) == 0, 5);
            0x2::coin::destroy_zero<T1>(v8);
            (v4, v6)
        } else {
            let v9 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculate_swap_result<T2, T1>(arg0, arg2, false, false, arg7);
            assert!(!0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_is_exceed(&v9), 4);
            check_quote_price_limit(&v9, false, arg9);
            let (v10, _, _) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_fees_amount(&v9);
            let v13 = 0x2::coin::zero<T1>(arg11);
            let (v14, v15) = swap_internal<T1, T0>(arg0, arg1, v13, arg3, false, false, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::calculated_swap_result_amount_in(&v9) + v10, arg8, false, arg10, arg11);
            let (v16, v17) = swap_internal<T2, T1>(arg0, arg2, arg4, v14, false, false, arg7, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price(), false, arg10, arg11);
            let v18 = v17;
            assert!(0x2::coin::value<T1>(&v18) == 0, 5);
            0x2::coin::destroy_zero<T1>(v18);
            (v15, v16)
        }
    }

    fun swap_internal<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: bool, arg5: bool, arg6: u64, arg7: u128, arg8: bool, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = arg6;
        if (arg5 && arg8) {
            let v1 = if (arg4) {
                0x2::coin::value<T0>(&arg2)
            } else {
                0x2::coin::value<T1>(&arg3)
            };
            v0 = v1;
        };
        let v2 = if (arg4) {
            0x2::coin::value<T0>(&arg2)
        } else {
            0x2::coin::value<T1>(&arg3)
        };
        let v3 = if (arg5) {
            0
        } else {
            18446744073709551615
        };
        let (v4, v5) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::swap<T0, T1>(arg0, arg1, 0x2::coin::into_balance<T0>(arg2), 0x2::coin::into_balance<T1>(arg3), arg4, arg5, v0, v3, arg7, arg9);
        let v6 = 0x2::coin::from_balance<T0>(v4, arg10);
        let v7 = 0x2::coin::from_balance<T1>(v5, arg10);
        if (arg5) {
            let v8 = if (arg4) {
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

