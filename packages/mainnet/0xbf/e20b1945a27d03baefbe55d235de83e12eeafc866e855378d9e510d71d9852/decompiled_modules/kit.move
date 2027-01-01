module 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::kit {
    struct Plan has drop {
        start: vector<u64>,
        now: vector<u64>,
        cost: vector<u64>,
    }

    fun above(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    public fun at_least<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 310);
    }

    public fun best(arg0: &Plan) : (u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&arg0.start)) {
            let v3 = (*0x1::vector::borrow<u64>(&arg0.start, v2) as u128) + (*0x1::vector::borrow<u64>(&arg0.cost, v2) as u128);
            let v4 = (*0x1::vector::borrow<u64>(&arg0.now, v2) as u128);
            if (v4 > v3 && v4 - v3 > v0) {
                v1 = *0x1::vector::borrow<u64>(&arg0.start, v2);
                v0 = v4 - v3;
            };
            v2 = v2 + 1;
        };
        (v1, (v0 as u64))
    }

    fun best_price<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool) : 0x1::option::Option<u64> {
        if (arg2) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T1>(arg0, arg1)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T1>(arg0, arg1)
        }
    }

    public fun blue_at<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128) {
        held(arg1, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun blue_cross<T0, T1, T2, T3>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg2: &0x2::clock::Clock, arg3: bool, arg4: bool, arg5: u64) {
        crossed(best_price<T2, T3>(arg1, arg2, arg3), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), arg3, arg4, arg5);
    }

    public fun blue_flash_a2b<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128) : (0x2::balance::Balance<T1>, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg2, arg0, arg1, true, arg4, arg3, arg5);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    public fun blue_flash_b2a<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128) : (0x2::balance::Balance<T0>, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg2, arg0, arg1, false, arg4, arg3, arg5);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    public fun blue_repay_a<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>) : 0x2::balance::Balance<T0> {
        let v0 = &mut arg2;
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, owe<T0>(v0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&arg3)), 0x2::balance::zero<T1>(), arg3);
        arg2
    }

    public fun blue_repay_b<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::FlashSwapReceipt<T0, T1>) : 0x2::balance::Balance<T1> {
        let v0 = &mut arg2;
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), owe<T1>(v0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&arg3)), arg3);
        arg2
    }

    public fun blue_swap_a2b<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg3) == 0) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let (v0, v1) = blue_flash_a2b<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T0>(&arg3), true, arg4);
        (v0, blue_repay_a<T0, T1>(arg0, arg1, arg3, v1))
    }

    public fun blue_swap_b2a<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg3) == 0) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let (v0, v1) = blue_flash_b2a<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T1>(&arg3), true, arg4);
        (v0, blue_repay_b<T0, T1>(arg0, arg1, arg3, v1))
    }

    public fun book_at<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64) {
        let v0 = best_price<T0, T1>(arg0, arg1, arg2);
        assert!(0x1::option::is_some<u64>(&v0), 305);
        assert!(arg2 && 0x1::option::destroy_some<u64>(v0) >= arg3 || 0x1::option::destroy_some<u64>(v0) <= arg3, 305);
    }

    public fun book_buy<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg1) == 0) {
            return (0x2::balance::zero<T0>(), arg1)
        };
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, 0x2::coin::from_balance<T1>(arg1, arg3), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3), 0, arg2, arg3);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2);
        (0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1))
    }

    public fun book_buy_desk<T0, T1>(arg0: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg0, arg1, arg4);
        let v1 = 0x2::balance::value<T1>(&arg2);
        if (v1 == 0) {
            return (0x2::balance::zero<T0>(), arg2)
        };
        let (_, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let (v5, _, v7) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, 0, v1, arg3);
        let v8 = if (v7 > 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0) >= v7
        } else {
            false
        };
        let v9 = if (v8) {
            v5
        } else {
            let (v10, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, 0, v1, arg3);
            v10
        };
        let v13 = v9 - v9 % v3;
        if (v13 < v4) {
            return (0x2::balance::zero<T0>(), arg2)
        };
        trade<T0, T1, T1, T0>(v0, arg1, arg2, v13, true, v8, arg3, arg4)
    }

    public fun book_buy_sponsored<T0, T1>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg2) == 0) {
            return (0x2::balance::zero<T0>(), arg2)
        };
        let (v0, v1, v2) = 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::deepbook_v3::swap_b2a_<T0, T1>(arg0, arg1, 0x2::coin::from_balance<T1>(arg2, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg3, arg4);
        dust<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2), 0x2::tx_context::sender(arg4));
        (0x2::coin::into_balance<T0>(v0), 0x2::coin::into_balance<T1>(v1))
    }

    public fun book_mid<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64) {
        assert!(arg2 && 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::mid_price<T0, T1>(arg0, arg1) >= arg3 || 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::mid_price<T0, T1>(arg0, arg1) <= arg3, 305);
    }

    public fun book_sell<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg1) == 0) {
            return (0x2::balance::zero<T1>(), arg1)
        };
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg1, arg3), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3), 0, arg2, arg3);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2);
        (0x2::coin::into_balance<T1>(v1), 0x2::coin::into_balance<T0>(v0))
    }

    public fun book_sell_desk<T0, T1>(arg0: &mut 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::Desk, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x68591a945279959138ad4df77ce4804750aac0f709f03a2ad4173b14033060d3::arb::unlock<T0, T1>(arg0, arg1, arg4);
        let v1 = 0x2::balance::value<T0>(&arg2);
        let (_, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v5 = if (v1 >= v4) {
            let (v6, v7, v8) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v1, 0, arg3);
            let _ = v7;
            let _ = v6;
            v8
        } else {
            let _ = 0;
            let _ = 0;
            0
        };
        let v11 = if (v5 > 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0) >= v5
        } else {
            false
        };
        let v12 = if (v11) {
            v1
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::math::div(v1, input_fee_scale<T0, T1>(arg1))
        };
        let v13 = v12 - v12 % v3;
        if (v13 < v4) {
            return (0x2::balance::zero<T1>(), arg2)
        };
        trade<T0, T1, T0, T1>(v0, arg1, arg2, v13, false, v11, arg3, arg4)
    }

    public fun book_sell_sponsored<T0, T1>(arg0: &mut 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::global_config::GlobalConfig, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg2) == 0) {
            return (0x2::balance::zero<T1>(), arg2)
        };
        let (v0, v1, v2) = 0x79bd71317665179f4f6025df6c478d9ed47fd281c9335c4c51e1ba0996010519::deepbook_v3::swap_a2b_<T0, T1>(arg0, arg1, 0x2::coin::from_balance<T0>(arg2, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg3, arg4);
        dust<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2), 0x2::tx_context::sender(arg4));
        (0x2::coin::into_balance<T1>(v1), 0x2::coin::into_balance<T0>(v0))
    }

    public fun borrow_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg1, arg2);
        (0x2::coin::into_balance<T0>(v0), v1)
    }

    public fun borrow_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg1, arg2);
        (0x2::coin::into_balance<T1>(v0), v1)
    }

    fun ceil_q(arg0: u256, arg1: u256) : u256 {
        if (arg0 == 0) {
            0
        } else {
            (arg0 - 1) / arg1 + 1
        }
    }

    public fun cetus_at<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128) {
        held(arg1, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun cetus_cross<T0, T1, T2, T3>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg2: &0x2::clock::Clock, arg3: bool, arg4: bool, arg5: u64) {
        crossed(best_price<T2, T3>(arg1, arg2, arg3), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), arg3, arg4, arg5);
    }

    public fun cetus_flash_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128) : (0x2::balance::Balance<T1>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, arg4, arg3, arg5, arg2);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    public fun cetus_flash_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128) : (0x2::balance::Balance<T0>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, arg4, arg3, arg5, arg2);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    public fun cetus_repay_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) : 0x2::balance::Balance<T0> {
        let v0 = &mut arg2;
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, owe<T0>(v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg3)), 0x2::balance::zero<T1>(), arg3);
        arg2
    }

    public fun cetus_repay_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) : 0x2::balance::Balance<T1> {
        let v0 = &mut arg2;
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), owe<T1>(v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg3)), arg3);
        arg2
    }

    public fun cetus_swap_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg3) == 0) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let (v0, v1) = cetus_flash_a2b<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T0>(&arg3), true, arg4);
        (v0, cetus_repay_a<T0, T1>(arg0, arg1, arg3, v1))
    }

    public fun cetus_swap_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg3) == 0) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let (v0, v1) = cetus_flash_b2a<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T1>(&arg3), true, arg4);
        (v0, cetus_repay_b<T0, T1>(arg0, arg1, arg3, v1))
    }

    public fun clmm_b5_at<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128) {
        held(arg1, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg0), arg2, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun clmm_b5_flash_a2b<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg1, true, arg4, arg3, arg5, arg2, arg0, arg6);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    fun trade<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T2>, arg3: u64, arg4: bool, arg5: bool, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T3>, 0x2::balance::Balance<T2>) {
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T2>(arg0, 0x2::coin::from_balance<T2>(arg2, arg7), arg7);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg0, arg7);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg1, arg0, &v0, 0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::self_matching_allowed(), arg3, arg4, arg5, arg6, arg7);
        let v1 = above(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T3>(arg0), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T3>(arg0));
        let v2 = above(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T2>(arg0), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T2>(arg0));
        let v3 = take<T3>(arg0, v1, arg7);
        (v3, take<T2>(arg0, v2, arg7))
    }

    public fun clmm_b5_flash_b2a<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg1, false, arg4, arg3, arg5, arg2, arg0, arg6);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    public fun clmm_b5_repay_a<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&arg3);
        assert!(v1 == 0, 308);
        let v2 = &mut arg2;
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg1, arg3, owe<T0>(v2, v0), 0x2::balance::zero<T1>(), arg0, arg4);
        arg2
    }

    public fun clmm_b5_repay_b<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::FlashSwapReceipt, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&arg3);
        assert!(v0 == 0, 308);
        let v2 = &mut arg2;
        0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg1, arg3, 0x2::balance::zero<T0>(), owe<T1>(v2, v1), arg0, arg4);
        arg2
    }

    public fun clmm_b5_swap_a2b<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1) = clmm_b5_flash_a2b<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T0>(&arg3), true, arg4, arg5);
        (v0, clmm_b5_repay_a<T0, T1>(arg0, arg1, arg3, v1, arg5))
    }

    public fun clmm_b5_swap_b2a<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg1: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = clmm_b5_flash_b2a<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T1>(&arg3), true, arg4, arg5);
        (v0, clmm_b5_repay_b<T0, T1>(arg0, arg1, arg3, v1, arg5))
    }

    fun coin_bound(arg0: u256) : u64 {
        if (arg0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (arg0 as u64)
        }
    }

    fun crossed(arg0: 0x1::option::Option<u64>, arg1: u128, arg2: bool, arg3: bool, arg4: u64) {
        assert!(0x1::option::is_some<u64>(&arg0) && (arg4 as u256) < 1000000, 311);
        assert!(arg2 && (arg3 && (0x1::option::destroy_some<u64>(arg0) as u256) * (1000000 - (arg4 as u256)) * 79228162514264337593543950336 >= ((arg1 as u256) * (arg1 as u256) >> 32) * (1000000000 as u256) * 1000000 || (0x1::option::destroy_some<u64>(arg0) as u256) * (1000000 - (arg4 as u256)) * ((arg1 as u256) * (arg1 as u256) >> 32) >= 79228162514264337593543950336 * (1000000000 as u256) * 1000000) || arg3 && ((arg1 as u256) * (arg1 as u256) >> 32) * (1000000000 as u256) * (1000000 - (arg4 as u256)) >= (0x1::option::destroy_some<u64>(arg0) as u256) * 1000000 * 79228162514264337593543950336 || 79228162514264337593543950336 * (1000000000 as u256) * (1000000 - (arg4 as u256)) >= (0x1::option::destroy_some<u64>(arg0) as u256) * 1000000 * ((arg1 as u256) * (arg1 as u256) >> 32), 311);
    }

    public fun dust<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    public fun flowx_at<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg1: u64, arg2: bool, arg3: u128, arg4: u128) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg0, arg1);
        held(arg2, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v0), arg3, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v0), arg4);
    }

    public fun flowx_flash_a2b<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg1: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: u64, arg5: bool, arg6: u128, arg7: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::SwapReceipt) {
        let (v0, v1, v2) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap<T0, T1>(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg1, arg2), true, arg5, arg4, arg6, arg0, arg3, arg7);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    public fun flowx_flash_b2a<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg1: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: u64, arg5: bool, arg6: u128, arg7: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::SwapReceipt) {
        let (v0, v1, v2) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap<T0, T1>(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg1, arg2), false, arg5, arg4, arg6, arg0, arg3, arg7);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    fun flowx_out<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u64) : u64 {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(arg0);
        let v1 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_index_current<T0, T1>(arg0);
        let v2 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(arg0);
        let v3 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_tick_bitmap<T0, T1>(arg0);
        let v4 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::borrow_ticks<T0, T1>(arg0);
        let v5 = 0;
        while (arg3 > 0) {
            if (arg1 && v0 <= arg2 || v0 >= arg2) {
                return 0
            };
            let (v6, v7) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_bitmap::next_initialized_tick_within_one_word(v3, v1, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::tick_spacing<T0, T1>(arg0), arg1);
            let v8 = if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::lt(v6, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::min_tick())) {
                0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::min_tick()
            } else if (0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::gt(v6, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::max_tick())) {
                0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::max_tick()
            } else {
                v6
            };
            let v9 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick_math::get_sqrt_price_at_tick(v8);
            let v10 = if (arg1) {
                0x1::u128::max(v9, arg2)
            } else {
                0x1::u128::min(v9, arg2)
            };
            let (v11, v12, v13, v14) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::swap_math::compute_swap_step(v0, v10, v2, arg3, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_fee_rate<T0, T1>(arg0), true);
            let v15 = arg3 - v12 - v14;
            arg3 = v15;
            v5 = v5 + v13;
            if (v15 == 0) {
                break
            };
            if (v11 != v9 || v11 == arg2) {
                return 0
            };
            if (v7) {
                let v16 = if (arg1) {
                    0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i128::neg(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick::get_liquidity_net(v4, v8))
                } else {
                    0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::tick::get_liquidity_net(v4, v8)
                };
                v2 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::liquidity_math::add_delta(v2, v16);
            };
            let v17 = if (arg1) {
                0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::sub(v8, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::i32::from_u32(1))
            } else {
                v8
            };
            if (v17 == v1 && v11 == v0) {
                return 0
            };
            v1 = v17;
            v0 = v11;
        };
        v5
    }

    public fun flowx_repay_a<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg1: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: 0x2::balance::Balance<T0>, arg4: 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::SwapReceipt, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg1, arg2);
        let (v1, v2) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_receipt_debts(&arg4);
        assert!(v2 == 0, 308);
        let v3 = &mut arg3;
        0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::pay<T0, T1>(v0, arg4, owe<T0>(v3, v1), 0x2::balance::zero<T1>(), arg0, arg5);
        arg3
    }

    public fun flowx_repay_b<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg1: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: 0x2::balance::Balance<T1>, arg4: 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::SwapReceipt, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg1, arg2);
        let (v1, v2) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_receipt_debts(&arg4);
        assert!(v1 == 0, 308);
        let v3 = &mut arg3;
        0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::pay<T0, T1>(v0, arg4, 0x2::balance::zero<T0>(), owe<T1>(v3, v2), arg0, arg5);
        arg3
    }

    public fun flowx_swap_a2b<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg1: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: 0x2::balance::Balance<T0>, arg5: u128, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1) = flowx_flash_a2b<T0, T1>(arg0, arg1, arg2, arg3, 0x2::balance::value<T0>(&arg4), true, arg5, arg6);
        (v0, flowx_repay_a<T0, T1>(arg0, arg1, arg2, arg4, v1, arg6))
    }

    public fun flowx_swap_b2a<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg1: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: &0x2::clock::Clock, arg4: 0x2::balance::Balance<T1>, arg5: u128, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = flowx_flash_b2a<T0, T1>(arg0, arg1, arg2, arg3, 0x2::balance::value<T1>(&arg4), true, arg5, arg6);
        (v0, flowx_repay_b<T0, T1>(arg0, arg1, arg2, arg4, v1, arg6))
    }

    public fun fresh(arg0: &0x2::clock::Clock, arg1: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        assert!(v0 <= arg1, 301);
        assert!(arg1 - v0 <= 15000, 302);
    }

    fun held(arg0: bool, arg1: u128, arg2: u128, arg3: u128, arg4: u128) {
        assert!(arg0 && arg1 >= arg2 || arg1 <= arg2, 304);
        assert!(arg3 >= arg4, 304);
    }

    fun input_fee_scale<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>) : u64 {
        let (v0, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg0);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::float_scaling() + 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::math::mul(v0, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::fee_penalty_multiplier())
    }

    public fun merge<T0>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        0x2::balance::join<T0>(&mut arg0, arg1);
        arg0
    }

    public fun momentum_at<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: u128) {
        held(arg1, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg0), arg2, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun momentum_flash_a2b<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, true, arg4, arg3, arg5, arg2, arg0, arg6);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    public fun momentum_flash_b2a<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg1, false, arg4, arg3, arg5, arg2, arg0, arg6);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    public fun momentum_repay_a<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg3);
        assert!(v1 == 0, 308);
        let v2 = &mut arg2;
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, arg3, owe<T0>(v2, v0), 0x2::balance::zero<T1>(), arg0, arg4);
        arg2
    }

    public fun momentum_repay_b<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg4: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg3);
        assert!(v0 == 0, 308);
        let v2 = &mut arg2;
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg1, arg3, 0x2::balance::zero<T0>(), owe<T1>(v2, v1), arg0, arg4);
        arg2
    }

    public fun momentum_swap_a2b<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1) = momentum_flash_a2b<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T0>(&arg3), true, arg4, arg5);
        (v0, momentum_repay_a<T0, T1>(arg0, arg1, arg3, v1, arg5))
    }

    public fun momentum_swap_b2a<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1) = momentum_flash_b2a<T0, T1>(arg0, arg1, arg2, 0x2::balance::value<T1>(&arg3), true, arg4, arg5);
        (v0, momentum_repay_b<T0, T1>(arg0, arg1, arg3, v1, arg5))
    }

    fun owe<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0 && 0x2::balance::value<T0>(arg0) >= arg1, 308);
        0x2::balance::split<T0>(arg0, arg1)
    }

    fun padded(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg0 as u128) + (arg1 as u128);
        if (v0 > (arg2 as u128)) {
            arg2
        } else {
            (v0 as u64)
        }
    }

    public fun payout<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) {
        assert!(arg1 > 0 && 0x2::balance::value<T0>(&arg0) >= arg1, 309);
        0x2::balance::send_funds<T0>(arg0, arg2);
    }

    public fun pick(arg0: &Plan, arg1: u64) : u64 {
        let (v0, v1) = best(arg0);
        assert!(v0 > 0 && v1 >= arg1, 306);
        v0
    }

    public fun plan(arg0: vector<u64>) : Plan {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 > 0 && v0 <= 16, 303);
        let v1 = vector[];
        let v2 = 0;
        while (v2 < v0) {
            0x1::vector::push_back<u64>(&mut v1, 0);
            v2 = v2 + 1;
        };
        Plan{
            start : arg0,
            now   : arg0,
            cost  : v1,
        }
    }

    public fun restart(arg0: &mut Plan, arg1: u64) {
        let v0 = 0;
        let v1 = false;
        while (v0 < 0x1::vector::length<u64>(&arg0.start)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.start, v0);
            let v3 = v2 != 0 && (*0x1::vector::borrow<u64>(&arg0.now, v0) as u128) >= (v2 as u128) + (arg1 as u128);
            let v4 = if (v3) {
                v2
            } else {
                0
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v4;
            let v5 = v1 || v3;
            v1 = v5;
            v0 = v0 + 1;
        };
        assert!(v1, 311);
    }

    public fun return_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = &mut arg1;
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg0, 0x2::coin::from_balance<T0>(owe<T0>(v0, arg2), arg4), arg3);
        arg1
    }

    public fun return_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let v0 = &mut arg1;
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg0, 0x2::coin::from_balance<T1>(owe<T1>(v0, arg2), arg4), arg3);
        arg1
    }

    public fun room_buy<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: bool) : u64 {
        let (v0, v1) = if (arg6) {
            let (v2, v3, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg0, arg2, arg1);
            (v2, v3)
        } else {
            let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg0, arg2, arg1);
            (v5, v6)
        };
        let v8 = arg2 - v1;
        assert!(v8 > 0 && v8 >= arg4, 307);
        assert!((v0 as u128) * (arg2 as u128) >= (arg3 as u128) * (v8 as u128), 307);
        padded(v8, arg5, arg2)
    }

    public fun room_sell<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: bool) : u64 {
        let (v0, v1) = if (arg6) {
            let (v2, v3, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg0, arg2, arg1);
            (v2, v3)
        } else {
            let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg0, arg2, arg1);
            (v5, v6)
        };
        let v8 = arg2 - v0;
        assert!(v8 > 0 && v8 >= arg4, 307);
        assert!((v1 as u128) * (arg2 as u128) >= (arg3 as u128) * (v8 as u128), 307);
        padded(v8, arg5, arg2)
    }

    public fun screen_afsui(arg0: &mut Plan, arg1: u128, arg2: bool, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = if (arg4 != 0) {
            if (arg1 != 0) {
                (arg5 as u128) < 1000000000000000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 303);
        assert!(arg2 || arg5 == 0, 303);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.now)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.now, v1);
            let v3 = coin_bound((v2 as u256) * (arg1 as u256) / (1000000000000000000 as u256));
            let v4 = if (arg2 && v3 > arg3) {
                arg3
            } else {
                v3
            };
            let v5 = if (arg2) {
                v4
            } else {
                v2
            };
            let v6 = if (v5 < arg4) {
                0
            } else {
                (((v4 as u128) * (1000000000000000000 - (arg5 as u128)) / 1000000000000000000) as u64)
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v1) = v6;
            v1 = v1 + 1;
        };
    }

    public fun screen_aftermath<T0, T1, T2>(arg0: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg1: u64, arg2: &mut Plan) {
        assert!((arg1 as u128) < 1000000000000000000, 303);
        let v0 = (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T2>(arg0) as u256);
        let v1 = (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T1>(arg0) as u256);
        let v2 = (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T1>(arg0) as u256);
        let v3 = (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::weight_of<T0, T2>(arg0) as u256);
        let v4 = (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::fees_swap_in_for<T0, T1>(arg0) as u256);
        let v5 = (1000000000000000000 as u256);
        assert!(v4 < v5, 304);
        let v6 = 0;
        while (v6 < 0x1::vector::length<u64>(&arg2.now)) {
            let v7 = ceil_q((*0x1::vector::borrow<u64>(&arg2.now, v6) as u256) * ((1000000000000000000 as u256) - (arg1 as u256)) / (1000000000000000000 as u256) * (v5 - v4), v5);
            let v8 = if (v7 == 0) {
                0
            } else {
                let v9 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::flatness<T0>(arg0) != 0) {
                    true
                } else if (v1 == 0) {
                    true
                } else {
                    v3 == 0
                };
                if (v9) {
                    v0
                } else if (v2 == v3) {
                    ceil_q(v7 * v0, v1 + v7)
                } else {
                    let v10 = v7 * v0 * v2;
                    let v11 = v1 * v3;
                    (ceil_q(v10, v11) + ceil_q(v10, v11 + v7 * (v2 + v3)) + 1) / 2
                }
            };
            let v12 = if (v8 > v0) {
                v0
            } else {
                v8
            };
            *0x1::vector::borrow_mut<u64>(&mut arg2.now, v6) = coin_bound(v12);
            v6 = v6 + 1;
        };
    }

    public fun screen_blue<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: bool, arg4: &mut Plan) {
        screen_pool(arg4, arg1, arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun screen_book<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64, arg4: &mut Plan) {
        let v0 = best_price<T0, T1>(arg0, arg1, arg2);
        assert!(0x1::option::is_some<u64>(&v0), 311);
        let v1 = 0x1::option::destroy_some<u64>(v0);
        assert!(v1 > 0 && (arg3 == 0 || arg2 && v1 >= arg3 || v1 <= arg3), 305);
        let (_, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::vault_balances<T0, T1>(arg0);
        let v8 = if (arg2) {
            v6
        } else {
            v5
        };
        let v9 = 0;
        while (v9 < 0x1::vector::length<u64>(&arg4.now)) {
            let v10 = *0x1::vector::borrow<u64>(&arg4.now, v9);
            let v11 = if (arg2 || v10 == 0) {
                v10
            } else {
                coin_bound(((v10 as u256) + (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::constants::max_fills() as u256)) * (1000000000 as u256) / (v1 as u256))
            };
            let v12 = v11 - v11 % v3;
            let v13 = if (v12 < v4) {
                0
            } else if (arg2) {
                coin_bound((v12 as u256) * (v1 as u256) / (1000000000 as u256))
            } else {
                v12
            };
            let v14 = if (v13 > v8) {
                v8
            } else {
                v13
            };
            *0x1::vector::borrow_mut<u64>(&mut arg4.now, v9) = v14;
            v9 = v9 + 1;
        };
    }

    public fun screen_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: bool, arg4: &mut Plan) {
        screen_pool(arg4, arg1, arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg0), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun screen_clmm_b5<T0, T1>(arg0: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: bool, arg4: &mut Plan) {
        screen_pool(arg4, arg1, arg2, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg0), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::swap_fee_rate<T0, T1>(arg0), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg0), arg3);
    }

    public fun screen_flowx<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg1: u64, arg2: bool, arg3: u128, arg4: bool, arg5: &mut Plan) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg0, arg1);
        screen_pool(arg5, arg2, arg3, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v0), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_fee_rate<T0, T1>(v0), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v0), arg4);
    }

    public fun screen_magma<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: &mut Plan) {
        let v0 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg0);
        assert!(arg1 && v0 > arg2 || v0 < arg2, 304);
        screen_pool(arg3, arg1, arg2, v0, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg0), 0, false);
    }

    public fun screen_momentum<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: bool, arg2: u128, arg3: bool, arg4: &mut Plan) {
        screen_pool(arg4, arg1, arg2, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg0), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::swap_fee_rate<T0, T1>(arg0), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg0), arg3);
    }

    fun screen_pool(arg0: &mut Plan, arg1: bool, arg2: u128, arg3: u128, arg4: u64, arg5: u128, arg6: bool) {
        let v0 = if (arg3 > 0) {
            if (arg3 < 79228162514264337593543950336) {
                (arg4 as u256) < 1000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 304);
        assert!(arg1 && arg3 >= arg2 || arg3 <= arg2, 304);
        let v1 = (arg3 as u256);
        let v2 = (arg5 as u256);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.now)) {
            let v4 = (*0x1::vector::borrow<u64>(&arg0.now, v3) as u256) * (1000000 - (arg4 as u256)) / 1000000;
            let v5 = if (!arg6 || v2 == 0) {
                if (arg1) {
                    v4 * v1 * v1 >> 128
                } else {
                    (v4 << 128) / v1 * v1
                }
            } else if (arg1) {
                v4 * v1 * v1 / ((v2 << 64) + v4 * v1) * v2 >> 64
            } else {
                let v6 = (v4 << 64) / v2;
                (v6 * v2 << 64) / v1 * (v1 + v6)
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v3) = coin_bound(v5);
            v3 = v3 + 1;
        };
    }

    public fun screen_spring(arg0: &mut Plan, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            if (*0x1::vector::borrow<u64>(&arg0.now, v0) > arg1) {
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = arg1;
            };
            v0 = v0 + 1;
        };
        via_spring(arg0, arg1, arg2, arg3);
    }

    public fun screen_turbo<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: u128, arg3: bool, arg4: &mut Plan) {
        screen_pool(arg4, arg1, arg2, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg0) as u64), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg0), arg3);
    }

    fun take<T0>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg1 == 0) {
            0x2::balance::zero<T0>()
        } else {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T0>(arg0, arg1, arg2))
        }
    }

    public fun turbo_at<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: u128, arg3: u128) {
        held(arg1, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), arg2, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg0), arg3);
    }

    public fun turbo_cross<T0, T1, T2, T3, T4>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T3, T4>, arg2: &0x2::clock::Clock, arg3: bool, arg4: bool, arg5: u64) {
        crossed(best_price<T3, T4>(arg1, arg2, arg3), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), arg3, arg4, arg5);
    }

    public fun turbo_flash_a2b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg6), true, (arg3 as u128), arg4, arg5, arg2, arg1, arg6);
        0x2::coin::destroy_zero<T0>(v0);
        (0x2::coin::into_balance<T1>(v1), v2)
    }

    public fun turbo_flash_b2a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: u64, arg4: bool, arg5: u128, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>) {
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg6), false, (arg3 as u128), arg4, arg5, arg2, arg1, arg6);
        0x2::coin::destroy_zero<T1>(v1);
        (0x2::coin::into_balance<T0>(v0), v2)
    }

    public fun turbo_repay_a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T0>, arg3: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&arg3);
        let v3 = &mut arg2;
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(owe<T0>(v3, v2), arg4), 0x2::coin::zero<T1>(arg4), arg3, arg1);
        arg2
    }

    public fun turbo_repay_b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T1>, arg3: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::FlashSwapReceipt<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&arg3);
        let v3 = &mut arg2;
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::zero<T0>(arg4), 0x2::coin::from_balance<T1>(owe<T1>(v3, v2), arg4), arg3, arg1);
        arg2
    }

    public fun turbo_swap_a2b<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T0>, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg3) == 0) {
            return (0x2::balance::zero<T1>(), arg3)
        };
        let (v0, v1) = turbo_flash_a2b<T0, T1, T2>(arg0, arg1, arg2, 0x2::balance::value<T0>(&arg3), true, arg4, arg5);
        (v0, turbo_repay_a<T0, T1, T2>(arg0, arg1, arg3, v1, arg5))
    }

    public fun turbo_swap_b2a<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &0x2::clock::Clock, arg3: 0x2::balance::Balance<T1>, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg3) == 0) {
            return (0x2::balance::zero<T0>(), arg3)
        };
        let (v0, v1) = turbo_flash_b2a<T0, T1, T2>(arg0, arg1, arg2, 0x2::balance::value<T1>(&arg3), true, arg4, arg5);
        (v0, turbo_repay_b<T0, T1, T2>(arg0, arg1, arg3, v1, arg5))
    }

    public fun via_afsui(arg0: &mut Plan, arg1: u128, arg2: bool, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = if (arg4 != 0) {
            if (arg1 != 0) {
                (arg5 as u128) < 1000000000000000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 303);
        assert!(arg2 || arg5 == 0, 303);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.now)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.now, v1);
            let v3 = (v2 as u256) * (arg1 as u256) / (1000000000000000000 as u256);
            let v4 = if (arg2 && v3 >= (arg4 as u256) && v3 <= (arg3 as u256) || v2 >= arg4 && v3 <= 18446744073709551615) {
                (((v3 as u128) * (1000000000000000000 - (arg5 as u128)) / 1000000000000000000) as u64)
            } else {
                0
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v1) = v4;
            v1 = v1 + 1;
        };
    }

    public fun via_aftermath<T0, T1, T2>(arg0: &mut Plan, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg2: u64) {
        assert!((arg2 as u128) < 1000000000000000000, 303);
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            let v1 = (*0x1::vector::borrow<u64>(&arg0.now, v0) as u128) * (1000000000000000000 - (arg2 as u128)) / 1000000000000000000;
            let v2 = if (v1 == 0) {
                0
            } else {
                0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, (v1 as u64))
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v2;
            v0 = v0 + 1;
        };
    }

    public fun via_blue<T0, T1>(arg0: &mut Plan, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            if (v1 > 0) {
                let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v1, arg3);
                let v3 = if (0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v2)) {
                    0
                } else {
                    0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun via_book<T0, T1>(arg0: &mut Plan, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: bool, arg4: u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.now)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.now, v3);
            if (v4 > 0) {
                let (v5, v6) = if (arg3) {
                    let v7 = v4 - v4 % v1;
                    if (v7 < v2) {
                        (0, 0)
                    } else {
                        let (_, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v7, 0, arg2);
                        (v9, v10)
                    }
                } else {
                    let (v11, _, v13) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, 0, v4, arg2);
                    let v14 = v11 - v11 % v1;
                    if (v14 < v2) {
                        (0, 0)
                    } else {
                        (v14, v13)
                    }
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v3) = v5;
                if (v5 > 0 && arg4 > 0) {
                    let v15 = (*0x1::vector::borrow<u64>(&arg0.cost, v3) as u128) + (v6 as u128) * (arg4 as u128) / 1000000000;
                    let v16 = if (v15 > 18446744073709551615) {
                        18446744073709551615
                    } else {
                        (v15 as u64)
                    };
                    *0x1::vector::borrow_mut<u64>(&mut arg0.cost, v3) = v16;
                };
            };
            v3 = v3 + 1;
        };
    }

    public fun via_book_input<T0, T1>(arg0: &mut Plan, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: bool) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u64>(&arg0.now)) {
            let v4 = *0x1::vector::borrow<u64>(&arg0.now, v3);
            if (v4 > 0) {
                let v5 = if (arg3) {
                    let v6 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::math::div(v4, input_fee_scale<T0, T1>(arg1));
                    let v7 = v6 - v6 % v1;
                    if (v7 < v2) {
                        0
                    } else {
                        let (_, v9, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v7, 0, arg2);
                        v9
                    }
                } else {
                    let (v11, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, 0, v4, arg2);
                    let v14 = v11 - v11 % v1;
                    if (v14 < v2) {
                        0
                    } else {
                        v14
                    }
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v3) = v5;
            };
            v3 = v3 + 1;
        };
    }

    public fun via_cetus<T0, T1>(arg0: &mut Plan, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            if (v1 > 0) {
                let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1);
                let v3 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2)) {
                    0
                } else {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun via_clmm_b5<T0, T1>(arg0: &mut Plan, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            if (v1 > 0) {
                let v2 = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, v1);
                let v3 = if (0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_specified(&v2) == 0) {
                    0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::get_state_amount_calculated(&v2)
                } else {
                    0
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun via_flowx<T0, T1>(arg0: &mut Plan, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg2: u64, arg3: bool, arg4: u128) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_pool<T0, T1>(arg1, arg2);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.now)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.now, v1);
            let v3 = if (v2 == 0) {
                0
            } else {
                flowx_out<T0, T1>(v0, arg3, arg4, v2)
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v1) = v3;
            v1 = v1 + 1;
        };
    }

    public fun via_kriya(arg0: &mut Plan, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = if (arg1 > 0) {
            if (arg2 > 0) {
                if (arg3 < 1000000) {
                    arg4 < 1000000
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 303);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.now)) {
            let v2 = (*0x1::vector::borrow<u64>(&arg0.now, v1) as u256);
            let v3 = (v2 - v2 * (arg3 as u256) / 1000000) * (1000000 - (arg4 as u256));
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v1) = ((v3 * (arg2 as u256) / ((arg1 as u256) * 1000000 + v3)) as u64);
            v1 = v1 + 1;
        };
    }

    public fun via_magma<T0, T1>(arg0: &mut Plan, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: bool, arg3: u128, arg4: u64) {
        let v0 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1);
        let v1 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1);
        assert!(arg2 && v0 > arg3 || v0 < arg3, 304);
        assert!((v1 as u256) < 1000000, 304);
        let v2 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg1);
        let v3 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::tick_manager<T0, T1>(arg1);
        let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::first_score_for_swap(v3, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_tick_index<T0, T1>(arg1), arg2);
        let v5 = 0x1::vector::length<u64>(&arg0.now);
        let v6 = vector[];
        let v7 = 0;
        while (v7 < v5) {
            0x1::vector::push_back<u64>(&mut v6, 0);
            v7 = v7 + 1;
        };
        let v8 = 0;
        while (v0 != arg3 && !0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::is_none(&v4)) {
            let (v9, v10) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::borrow_tick_for_swap(v3, 0x682eaba7450909645bf949db3fc5881432a00b49b4c06d6974ecc4ee684e7992::option_u64::borrow(&v4), arg2);
            let v11 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::sqrt_price(v9);
            if (arg2 && v11 > v0 || v11 <= v0) {
                break
            };
            let v12 = if (arg2) {
                0x1::u128::max(v11, arg3)
            } else {
                0x1::u128::min(v11, arg3)
            };
            let v13 = false;
            let v14 = 0;
            while (v14 < v5) {
                let v15 = *0x1::vector::borrow<u64>(&arg0.now, v14);
                if (v15 > 0) {
                    let (v16, v17, v18, v19) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::clmm_math::compute_swap_step(v0, v12, v2, v15, v1, arg2, true);
                    let v20 = v15 - v16 - v19;
                    let v21 = if (v18 == v11 && v8 == arg4) {
                        true
                    } else if (v20 > 0 && v18 != v11) {
                        true
                    } else {
                        v17 > 18446744073709551615 - *0x1::vector::borrow<u64>(&v6, v14)
                    };
                    if (v21) {
                        *0x1::vector::borrow_mut<u64>(&mut v6, v14) = 0;
                        *0x1::vector::borrow_mut<u64>(&mut arg0.now, v14) = 0;
                    } else {
                        *0x1::vector::borrow_mut<u64>(&mut v6, v14) = *0x1::vector::borrow<u64>(&v6, v14) + v17;
                        *0x1::vector::borrow_mut<u64>(&mut arg0.now, v14) = v20;
                        let v22 = v13 || v20 > 0;
                        v13 = v22;
                    };
                };
                v14 = v14 + 1;
            };
            let v23 = if (!v13) {
                true
            } else if (v12 == arg3) {
                true
            } else {
                v8 == arg4
            };
            if (v23) {
                break
            };
            let v24 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::tick::liquidity_net(v9);
            let v25 = if (0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::is_neg(v24) != arg2) {
                v2 - 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::abs_u128(v24)
            } else {
                v2 + 0x659c0e9c4c8a416f040fa758d4fc4073a5fdd1fed97edadcd5cba5180fb36246::i128::abs_u128(v24)
            };
            v2 = v25;
            v0 = v11;
            v4 = v10;
            v8 = v8 + 1;
        };
        let v26 = 0;
        while (v26 < v5) {
            let v27 = if (*0x1::vector::borrow<u64>(&arg0.now, v26) == 0) {
                *0x1::vector::borrow<u64>(&v6, v26)
            } else {
                0
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v26) = v27;
            v26 = v26 + 1;
        };
    }

    public fun via_momentum<T0, T1>(arg0: &mut Plan, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            if (v1 > 0) {
                let v2 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::compute_swap_result<T0, T1>(arg1, arg2, true, arg3, v1);
                let v3 = if (0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_specified(&v2) == 0) {
                    0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::get_state_amount_calculated(&v2)
                } else {
                    0
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v3;
            };
            v0 = v0 + 1;
        };
    }

    public fun via_spring(arg0: &mut Plan, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = if (arg1 > 0) {
            if (arg2 > 0) {
                arg3 < 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 303);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.now)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.now, v1);
            let v3 = if (v2 > arg1) {
                0
            } else {
                (((v2 as u128) * (arg2 as u128) / (arg1 as u128) * (10000 - (arg3 as u128)) / 10000) as u64)
            };
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, v1) = v3;
            v1 = v1 + 1;
        };
    }

    public fun via_turbo<T0, T1, T2>(arg0: &mut Plan, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: u128, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.now)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            if (v1 > 0) {
                let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool_fetcher::compute_swap_result<T0, T1, T2>(arg1, arg2, (v1 as u128), true, arg3, arg4, arg5, arg6);
                let v3 = 0x2::bcs::new(0x2::bcs::to_bytes<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::ComputeSwapState>(&v2));
                0x2::bcs::peel_u128(&mut v3);
                0x2::bcs::peel_u128(&mut v3);
                let v4 = 0x2::bcs::peel_u128(&mut v3);
                let v5 = if (0x2::bcs::peel_u128(&mut v3) > 0 || v4 > 18446744073709551615) {
                    0
                } else {
                    (v4 as u64)
                };
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = v5;
            };
            v0 = v0 + 1;
        };
    }

    // decompiled from Move bytecode v7
}

