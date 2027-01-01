module 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::fast {
    public fun withdraw<T0, T1, T2>(arg0: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0x2::coin::send_funds<T2>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T2>(0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg0, arg1, arg3), arg2, arg3), 0x2::tx_context::sender(arg3));
    }

    public fun stake<T0, T1>(arg0: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg0, arg1, arg3);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(v0, arg3);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::stake<T0, T1>(arg1, v0, &v1, arg2, arg3);
    }

    public fun unstake<T0, T1>(arg0: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg0, arg1, arg2);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(v0, arg2);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::unstake<T0, T1>(arg1, v0, &v1, arg2);
    }

    public(friend) entry fun blue_bq<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg11: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, !arg4, !arg4, arg5, arg8);
        let v3 = v2;
        let v4 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg10, arg2, arg11);
        let (v5, v6) = pair_managed<T0, T1>(v4, arg2, arg4, v0, v1, arg5, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg11);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, v5, v6, v3);
    }

    public(friend) entry fun blue_bq_sponsored<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, !arg4, !arg4, arg5, arg8);
        let v3 = v2;
        let (v4, v5) = pair_sponsored<T0, T1>(arg10, arg2, arg4, v0, v1, arg5, arg11, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg12);
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, v4, v5, v3);
    }

    public(friend) entry fun blue_triangle<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg11: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg12: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg13: u64, arg14: u64, arg15: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg8);
        if (arg4) {
            quoted<T0, T2>(arg2, arg3, true, arg9);
            quoted<T1, T2>(arg11, arg3, false, arg14);
        } else {
            quoted<T1, T2>(arg11, arg3, true, arg9);
            quoted<T0, T2>(arg2, arg3, false, arg14);
        };
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, !arg4, false, arg5, arg8);
        let v3 = v2;
        let v4 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T2>(arg10, arg2, arg15);
        let v5 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T1, T2>(arg12, arg11, arg15);
        let (v6, v7) = if (arg4) {
            0x2::balance::destroy_zero<T1>(v1);
            (0x2::balance::zero<T0>(), cross_managed<T0, T1, T2>(v4, arg2, v5, arg11, v0, arg5, arg13, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg15))
        } else {
            0x2::balance::destroy_zero<T0>(v0);
            (cross_managed<T1, T0, T2>(v5, arg11, v4, arg2, v1, arg5, arg13, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg15), 0x2::balance::zero<T1>())
        };
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, v6, v7, v3);
    }

    public(friend) entry fun blue_triangle_sponsored<T0, T1, T2>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg11: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg12: u64, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg1), arg8);
        if (arg4) {
            quoted<T0, T2>(arg2, arg3, true, arg9);
            quoted<T1, T2>(arg11, arg3, false, arg13);
        } else {
            quoted<T1, T2>(arg11, arg3, true, arg9);
            quoted<T0, T2>(arg2, arg3, false, arg13);
        };
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg3, arg0, arg1, !arg4, false, arg5, arg8);
        let v3 = v2;
        let (v4, v5) = if (arg4) {
            0x2::balance::destroy_zero<T1>(v1);
            (0x2::balance::zero<T0>(), cross_sponsored<T0, T1, T2>(arg10, arg2, arg11, v0, arg5, arg12, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg14))
        } else {
            0x2::balance::destroy_zero<T0>(v0);
            (cross_sponsored<T1, T0, T2>(arg10, arg11, arg2, v1, arg5, arg12, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg14), 0x2::balance::zero<T1>())
        };
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, v4, v5, v3);
    }

    fun borrow_via<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg3: u64, arg4: u128, arg5: u128, arg6: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T1, T2>, u64) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T2>(arg0, arg1, false, false, arg3, arg4, arg6);
        let v3 = v2;
        let v4 = v0;
        0x2::balance::destroy_zero<T2>(v1);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T2>(&v3);
        let (v6, v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg0, arg2, true, false, v5, arg5, arg6);
        let v9 = v8;
        let v10 = v7;
        0x2::balance::destroy_zero<T1>(v6);
        assert!(0x2::balance::value<T0>(&v4) == arg3 && 0x2::balance::value<T2>(&v10) == v5, 206);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T2>(arg0, arg1, 0x2::balance::zero<T0>(), v10, v3);
        (v4, v9, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T2>(&v9))
    }

    fun buy_managed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T1>(arg0, 0x2::coin::from_balance<T1>(arg2, arg5), arg5);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg0, arg5);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg1, arg0, &v0, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), arg3, true, true, arg4, arg5);
        let v2 = take<T0>(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v1), arg5);
        (v2, take<T1>(arg0, 0x2::balance::value<T1>(&arg2) - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v1), arg5))
    }

    fun buy_sponsored<T0, T1>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        assert!(arg3 > 0 && 0x2::balance::value<T1>(&arg2) >= arg3, 207);
        let (v0, v1, v2) = 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::deepbook_v3::swap_b2a_<T0, T1>(arg0, arg1, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg2, arg3), arg5), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg5), arg4, arg5);
        sweep<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2), 0x2::tx_context::sender(arg5));
        0x2::balance::join<T1>(&mut arg2, 0x2::coin::into_balance<T1>(v1));
        (0x2::coin::into_balance<T0>(v0), arg2)
    }

    public(friend) entry fun cetus_bq<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg11: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, !arg4, !arg4, arg5, arg8, arg3);
        let v3 = v2;
        let v4 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg10, arg2, arg11);
        let (v5, v6) = pair_managed<T0, T1>(v4, arg2, arg4, v0, v1, arg5, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg11);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, v5, v6, v3);
    }

    public(friend) entry fun cetus_bq_sponsored<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, !arg4, !arg4, arg5, arg8, arg3);
        let v3 = v2;
        let (v4, v5) = pair_sponsored<T0, T1>(arg10, arg2, arg4, v0, v1, arg5, arg11, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3), arg6, arg3, arg12);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, v4, v5, v3);
    }

    public(friend) entry fun cetus_qb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg11: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg0, arg1, arg4, !arg4, arg5, arg8, arg3);
        let v3 = v2;
        let v4 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg10, arg2, arg11);
        let (v5, v6) = pair_managed<T0, T1>(v4, arg2, arg4, v1, v0, arg5, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v3), arg6, arg3, arg11);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg0, arg1, v6, v5, v3);
    }

    public(friend) entry fun cetus_qb_sponsored<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T0>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg0, arg1, arg4, !arg4, arg5, arg8, arg3);
        let v3 = v2;
        let (v4, v5) = pair_sponsored<T0, T1>(arg10, arg2, arg4, v1, v0, arg5, arg11, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v3), arg6, arg3, arg12);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg0, arg1, v5, v4, v3);
    }

    public(friend) entry fun cetus_triangle<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg12: u128, arg13: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T2>(arg11), arg12);
        within(!arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T2>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let v0 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg10, arg2, arg13);
        if (arg4) {
            let (v1, v2, v3) = borrow_via<T0, T1, T2>(arg0, arg1, arg11, arg5, arg8, arg12, arg3);
            let (v4, v5) = pair_managed<T0, T1>(v0, arg2, true, v1, 0x2::balance::zero<T1>(), arg5, v3, arg6, arg3, arg13);
            0x2::balance::destroy_zero<T0>(v4);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg0, arg11, v5, 0x2::balance::zero<T2>(), v2);
        } else {
            let (v6, v7, v8) = lend_via<T0, T1, T2>(arg0, arg1, arg11, arg5, arg8, arg12, arg3, 0x2::tx_context::sender(arg13));
            let (v9, v10) = pair_managed<T0, T1>(v0, arg2, false, 0x2::balance::zero<T0>(), v6, arg5, v8, arg6, arg3, arg13);
            0x2::balance::destroy_zero<T1>(v10);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T2>(arg0, arg1, v9, 0x2::balance::zero<T2>(), v7);
        };
    }

    public(friend) entry fun cetus_triangle_sponsored<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg11: u64, arg12: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg13: u128, arg14: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T2>(arg12), arg13);
        within(!arg4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T2>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        if (arg4) {
            let (v0, v1, v2) = borrow_via<T0, T1, T2>(arg0, arg1, arg12, arg5, arg8, arg13, arg3);
            let (v3, v4) = pair_sponsored<T0, T1>(arg10, arg2, true, v0, 0x2::balance::zero<T1>(), arg5, arg11, v2, arg6, arg3, arg14);
            0x2::balance::destroy_zero<T0>(v3);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg0, arg12, v4, 0x2::balance::zero<T2>(), v1);
        } else {
            let (v5, v6, v7) = lend_via<T0, T1, T2>(arg0, arg1, arg12, arg5, arg8, arg13, arg3, 0x2::tx_context::sender(arg14));
            let (v8, v9) = pair_sponsored<T0, T1>(arg10, arg2, false, 0x2::balance::zero<T0>(), v5, arg5, arg11, v7, arg6, arg3, arg14);
            0x2::balance::destroy_zero<T1>(v9);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T2>(arg0, arg1, v8, 0x2::balance::zero<T2>(), v6);
        };
    }

    fun close<T0, T1>(arg0: bool, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>, arg3: u64, arg4: u64, arg5: address) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = if (arg0) {
            let v2 = &mut arg2;
            (0x2::balance::zero<T0>(), owe<T1>(v2, arg3))
        } else {
            let v3 = &mut arg1;
            (owe<T0>(v3, arg3), 0x2::balance::zero<T1>())
        };
        payout<T1>(arg2, arg4, arg5);
        sweep<T0>(arg1, arg5);
        (v0, v1)
    }

    fun cross_managed<T0, T1, T2>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg4: 0x2::balance::Balance<T0>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        assert!(0x2::balance::value<T0>(&arg4) == arg5, 206);
        let v0 = 0x2::tx_context::sender(arg10);
        let (v1, v2) = sell_managed<T0, T2>(arg0, arg1, arg4, arg9, arg10);
        let (v3, v4) = buy_managed<T1, T2>(arg2, arg3, v2, arg6, arg9, arg10);
        let v5 = v3;
        let v6 = &mut v5;
        payout<T2>(v4, arg8, v0);
        sweep<T0>(v1, v0);
        sweep<T1>(v5, v0);
        owe<T1>(v6, arg7)
    }

    fun cross_sponsored<T0, T1, T2>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T2>, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        assert!(0x2::balance::value<T0>(&arg3) == arg4, 206);
        let v0 = 0x2::tx_context::sender(arg9);
        let (v1, v2) = sell_sponsored<T0, T2>(arg0, arg1, arg3, arg8, arg9);
        let (v3, v4) = buy_sponsored<T1, T2>(arg0, arg2, v2, arg5, arg8, arg9);
        let v5 = v3;
        let v6 = &mut v5;
        payout<T2>(v4, arg7, v0);
        sweep<T0>(v1, v0);
        sweep<T1>(v5, v0);
        owe<T1>(v6, arg6)
    }

    public fun fund<T0, T1>(arg0: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>, arg3: &mut 0x2::tx_context::TxContext) {
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg0, arg1, arg3), arg2, arg3);
    }

    fun lend_via<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg3: u64, arg4: u128, arg5: u128, arg6: &0x2::clock::Clock, arg7: address) : (0x2::balance::Balance<T1>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T2>, u64) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T2>(arg0, arg1, true, true, arg3, arg4, arg6);
        let v3 = v2;
        let v4 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg0, arg2, false, true, 0x2::balance::value<T2>(&v4), arg5, arg6);
        let v8 = v7;
        0x2::balance::destroy_zero<T2>(v6);
        let v9 = &mut v4;
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg0, arg2, 0x2::balance::zero<T1>(), owe<T2>(v9, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T2>(&v8)), v8);
        sweep<T2>(v4, arg7);
        (v5, v3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T2>(&v3))
    }

    fun owe<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0 && 0x2::balance::value<T0>(arg0) >= arg1, 208);
        0x2::balance::split<T0>(arg0, arg1)
    }

    fun pair_managed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = if (arg2) {
            0x2::balance::destroy_zero<T1>(arg4);
            assert!(0x2::balance::value<T0>(&arg3) == arg5, 206);
            sell_managed<T0, T1>(arg0, arg1, arg3, arg8, arg9)
        } else {
            0x2::balance::destroy_zero<T0>(arg3);
            buy_managed<T0, T1>(arg0, arg1, arg4, arg5, arg8, arg9)
        };
        close<T0, T1>(arg2, v0, v1, arg6, arg7, 0x2::tx_context::sender(arg9))
    }

    fun pair_sponsored<T0, T1>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = if (arg2) {
            0x2::balance::destroy_zero<T1>(arg4);
            assert!(0x2::balance::value<T0>(&arg3) == arg5, 206);
            sell_sponsored<T0, T1>(arg0, arg1, arg3, arg9, arg10)
        } else {
            0x2::balance::destroy_zero<T0>(arg3);
            buy_sponsored<T0, T1>(arg0, arg1, arg4, arg6, arg9, arg10)
        };
        close<T0, T1>(arg2, v0, v1, arg7, arg8, 0x2::tx_context::sender(arg10))
    }

    fun payout<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) {
        assert!(0x2::balance::value<T0>(&arg0) >= arg1, 209);
        0x2::balance::send_funds<T0>(arg0, arg2);
    }

    fun quoted<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64) {
        let v0 = if (arg2) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T1>(arg0, arg1)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T1>(arg0, arg1)
        };
        let v1 = v0;
        assert!(0x1::option::is_some<u64>(&v1), 205);
        assert!(arg2 && 0x1::option::destroy_some<u64>(v1) >= arg3 || 0x1::option::destroy_some<u64>(v1) <= arg3, 205);
    }

    fun sell_managed<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T0>(arg0, 0x2::coin::from_balance<T0>(arg2, arg4), arg4);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg0, arg4);
        let v2 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg1, arg0, &v1, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), v0, false, true, arg3, arg4);
        let v3 = take<T0>(arg0, v0 - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v2), arg4);
        (v3, take<T1>(arg0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v2), arg4))
    }

    fun sell_sponsored<T0, T1>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, v2) = 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::deepbook_v3::swap_a2b_<T0, T1>(arg0, arg1, 0x2::coin::from_balance<T0>(arg2, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg3, arg4);
        sweep<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2), 0x2::tx_context::sender(arg4));
        (0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1))
    }

    fun sweep<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    fun take<T0>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg1 == 0) {
            0x2::balance::zero<T0>()
        } else {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T0>(arg0, arg1, arg2))
        }
    }

    fun timely(arg0: &0x2::clock::Clock, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        assert!(v0 <= arg1, 201);
        assert!(arg1 - v0 <= 15000, 202);
        assert!(arg2 > 0 && arg3 > 0, 203);
    }

    public(friend) entry fun turbo_bq<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg11: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg11), !arg4, (arg5 as u128), !arg4, arg8, arg3, arg0, arg11);
        let v3 = v2;
        let (_, _, v6) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v3);
        let v7 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg10, arg2, arg11);
        let (v8, v9) = pair_managed<T0, T1>(v7, arg2, arg4, 0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1), arg5, v6, arg6, arg3, arg11);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::from_balance<T0>(v8, arg11), 0x2::coin::from_balance<T1>(v9, arg11), v3, arg0);
    }

    public(friend) entry fun turbo_bq_sponsored<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: u128, arg9: u64, arg10: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        timely(arg3, arg7, arg5, arg6);
        within(!arg4, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1), arg8);
        quoted<T0, T1>(arg2, arg3, arg4, arg9);
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg1, 0x2::tx_context::sender(arg12), !arg4, (arg5 as u128), !arg4, arg8, arg3, arg0, arg12);
        let v3 = v2;
        let (_, _, v6) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v3);
        let (v7, v8) = pair_sponsored<T0, T1>(arg10, arg2, arg4, 0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1), arg5, arg11, v6, arg6, arg3, arg12);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg1, 0x2::coin::from_balance<T0>(v7, arg12), 0x2::coin::from_balance<T1>(v8, arg12), v3, arg0);
    }

    fun within(arg0: bool, arg1: u128, arg2: u128) {
        assert!(arg0 && arg1 > arg2 || arg1 < arg2, 204);
    }

    // decompiled from Move bytecode v7
}

