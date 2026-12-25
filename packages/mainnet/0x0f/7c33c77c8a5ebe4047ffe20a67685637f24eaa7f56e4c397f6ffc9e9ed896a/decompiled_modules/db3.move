module 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::db3 {
    public fun calc_order_and_deep_topup<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: u64, arg3: bool, arg4: bool, arg5: &0x2::clock::Clock) : (u64, bool, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        if (arg2 == 0 || v1 == 0) {
            return (0, false, 0)
        };
        if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg0)) {
            let v3 = if (arg3) {
                let (v4, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg0, arg2, arg5);
                v4 / v1 * v1
            } else {
                let (v7, v8, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg0, arg2, arg5);
                if (v8 == 0 || arg2 <= v7) {
                    0
                } else {
                    (arg2 - v7) / v1 * v1
                }
            };
            if (v3 < v2) {
                return (0, false, 0)
            };
            return (v3, true, 0)
        };
        if (arg4) {
            let v10 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order_deep_price<T0, T1>(arg0);
            if (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::deep_price::deep_per_asset(&v10) > 0) {
                let (v11, v12) = if (arg3) {
                    let (v13, _, v15) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg0, arg2, arg5);
                    (v13 / v1 * v1, v15)
                } else {
                    let (v16, v17, v18) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg0, arg2, arg5);
                    if (v17 == 0 || arg2 <= v16) {
                        (0, 0)
                    } else {
                        ((arg2 - v16) / v1 * v1, v18)
                    }
                };
                if (v11 < v2) {
                    return (0, false, 0)
                };
                let v19 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg1);
                let v20 = if (v12 > v19) {
                    v12 - v19
                } else {
                    0
                };
                return (v11, true, v20)
            };
        };
        let (v21, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg0);
        let v24 = ((v21 as u128) * 1250000000 + 1000000000 - 1) / 1000000000;
        let v25 = if (arg3) {
            let (v26, v27, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg0, arg2, arg5);
            let v29 = v26 / v1 * v1;
            let v30 = v29;
            if (v27 < 128 && v29 > v1) {
                v30 = v29 - v1;
            };
            v30
        } else {
            let (_, v32, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg0, arg2, arg5);
            if (v32 == 0) {
                0
            } else {
                let v34 = (((arg2 as u128) * 1000000000 / (1000000000 + v24)) as u64) / v1 * v1;
                let v35 = v34;
                if ((v34 as u128) + (((((v34 as u128) * v24 + 1000000000 - 1) / 1000000000) as u64) as u128) > (arg2 as u128)) {
                    if (v34 >= v1) {
                        v35 = v34 - v1;
                    } else {
                        v35 = 0;
                    };
                };
                v35
            }
        };
        if (v25 < v2) {
            return (0, false, 0)
        };
        (v25, false, 0)
    }

    public fun flash_borrow_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::ArbReceiptV3<T0>) {
        assert!(arg1 > 0, 5004);
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg1, arg3);
        (0x2::coin::into_balance<T0>(v0), v1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::begin_arb<T0>(arg1, arg2))
    }

    public fun flash_borrow_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::ArbReceiptV3<T1>) {
        assert!(arg1 > 0, 5004);
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg1, arg3);
        (0x2::coin::into_balance<T1>(v0), v1, 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::begin_arb<T1>(arg1, arg2))
    }

    fun maybe_topup_deep(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg2: &mut 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        if (arg3 == 0) {
            return
        };
        let v0 = (arg3 as u256);
        assert!(0x2::funds_accumulator::withdrawal_limit<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(arg2) >= v0, 5003);
        0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::topup_deep_balance(arg0, arg1, 0x2::balance::redeem_funds<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(0x2::funds_accumulator::withdrawal_split<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(arg2, v0)), arg4);
    }

    public fun repay_settle_base_cold<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg3: 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::ArbReceiptV3<T0>, arg4: &mut 0x2::tx_context::TxContext) {
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg0, 0x2::coin::from_balance<T0>(0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::settle_arb_cold<T0>(arg3, arg1), arg4), arg2);
    }

    public fun repay_settle_base_with_rem_cold<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::ArbReceiptV3<T0>, arg5: &mut 0x2::tx_context::TxContext) {
        0x2::balance::join<T0>(&mut arg1, arg2);
        repay_settle_base_cold<T0, T1>(arg0, arg1, arg3, arg4, arg5);
    }

    public fun repay_settle_quote_cold<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg3: 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::ArbReceiptV3<T1>, arg4: &mut 0x2::tx_context::TxContext) {
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg0, 0x2::coin::from_balance<T1>(0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::settle_arb_cold<T1>(arg3, arg1), arg4), arg2);
    }

    public fun repay_settle_quote_with_rem_cold<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan, arg4: 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::ArbReceiptV3<T1>, arg5: &mut 0x2::tx_context::TxContext) {
        0x2::balance::join<T1>(&mut arg1, arg2);
        repay_settle_quote_cold<T0, T1>(arg0, arg1, arg3, arg4, arg5);
    }

    public fun swap_bm_deep_base_to_quote<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = swap_bm_deep_base_to_quote_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(v1);
        v0
    }

    public fun swap_bm_deep_base_to_quote_keep_rem<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: &mut 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1, v2) = calc_order_and_deep_topup<T0, T1>(arg1, arg2, 0x2::balance::value<T0>(&arg3), false, true, arg6);
        assert!(v0 > 0, 5001);
        if (v1 && v2 > 0) {
            maybe_topup_deep(arg0, arg2, arg4, v2, arg7);
        };
        let (v3, v4, _) = 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::execute_market_order_exact<T0, T1>(arg0, arg1, arg2, arg3, 0x2::balance::zero<T1>(), v0, false, v1, arg5, arg6, arg7);
        (v4, v3)
    }

    public fun swap_bm_deep_quote_to_base<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = swap_bm_deep_quote_to_base_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(v1);
        v0
    }

    public fun swap_bm_deep_quote_to_base_keep_rem<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: &mut 0x2::funds_accumulator::Withdrawal<0x2::balance::Balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, v2) = calc_order_and_deep_topup<T0, T1>(arg1, arg2, 0x2::balance::value<T1>(&arg3), true, true, arg6);
        assert!(v0 > 0, 5001);
        if (v1 && v2 > 0) {
            maybe_topup_deep(arg0, arg2, arg4, v2, arg7);
        };
        let (v3, v4, _) = 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::execute_market_order_exact<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T0>(), arg3, v0, true, v1, arg5, arg6, arg7);
        (v3, v4)
    }

    public fun swap_bm_input_fee_base_to_quote<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = swap_bm_input_fee_base_to_quote_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(v1);
        v0
    }

    public fun swap_bm_input_fee_base_to_quote_keep_rem<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1, _) = calc_order_and_deep_topup<T0, T1>(arg1, arg2, 0x2::balance::value<T0>(&arg3), false, false, arg5);
        assert!(v0 > 0, 5001);
        let (v3, v4, _) = 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::execute_market_order_exact<T0, T1>(arg0, arg1, arg2, arg3, 0x2::balance::zero<T1>(), v0, false, v1, arg4, arg5, arg6);
        (v4, v3)
    }

    public fun swap_bm_input_fee_quote_to_base<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = swap_bm_input_fee_quote_to_base_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(v1);
        v0
    }

    public fun swap_bm_input_fee_quote_to_base_keep_rem<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, _) = calc_order_and_deep_topup<T0, T1>(arg1, arg2, 0x2::balance::value<T1>(&arg3), true, false, arg5);
        assert!(v0 > 0, 5001);
        let (v3, v4, _) = 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::execute_market_order_exact<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T0>(), arg3, v0, true, v1, arg4, arg5, arg6);
        (v3, v4)
    }

    public fun swap_bm_standing_deep_base_to_quote<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = swap_bm_standing_deep_base_to_quote_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(v1);
        v0
    }

    public fun swap_bm_standing_deep_base_to_quote_keep_rem<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1, v2) = calc_order_and_deep_topup<T0, T1>(arg1, arg2, 0x2::balance::value<T0>(&arg3), false, true, arg5);
        assert!(v0 > 0, 5001);
        assert!(v2 == 0, 5003);
        let (v3, v4, _) = 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::execute_market_order_exact<T0, T1>(arg0, arg1, arg2, arg3, 0x2::balance::zero<T1>(), v0, false, v1, arg4, arg5, arg6);
        (v4, v3)
    }

    public fun swap_bm_standing_deep_quote_to_base<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = swap_bm_standing_deep_quote_to_base_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(v1);
        v0
    }

    public fun swap_bm_standing_deep_quote_to_base_keep_rem<T0, T1>(arg0: &0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::SharedBMProxy, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, v2) = calc_order_and_deep_topup<T0, T1>(arg1, arg2, 0x2::balance::value<T1>(&arg3), true, true, arg5);
        assert!(v0 > 0, 5001);
        assert!(v2 == 0, 5003);
        let (v3, v4, _) = 0x14b680c5cdaecfb9c7505daf8ff039f6f82d14aef32c5fd29061254213e5926f::bm_proxy::execute_market_order_exact<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T0>(), arg3, v0, true, v1, arg4, arg5, arg6);
        (v3, v4)
    }

    public fun swap_whitelisted_base_to_quote<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = swap_whitelisted_base_to_quote_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T0>(v1);
        v0
    }

    public fun swap_whitelisted_base_to_quote_keep_rem<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg0), 5002);
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, 0x2::coin::from_balance<T0>(arg1, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg2, arg3, arg4);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2);
        let v3 = 0x2::coin::into_balance<T1>(v1);
        assert!(0x2::balance::value<T1>(&v3) >= arg2, 5005);
        (v3, 0x2::coin::into_balance<T0>(v0))
    }

    public fun swap_whitelisted_quote_to_base<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let (v0, v1) = swap_whitelisted_quote_to_base_keep_rem<T0, T1>(arg0, arg1, arg2, arg3, arg4);
        0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::settle::send_nonzero_or_destroy_zero<T1>(v1);
        v0
    }

    public fun swap_whitelisted_quote_to_base_keep_rem<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<T0, T1>(arg0), 5002);
        let (v0, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, 0x2::coin::from_balance<T1>(arg1, arg4), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg4), arg2, arg3, arg4);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2);
        let v3 = 0x2::coin::into_balance<T0>(v0);
        assert!(0x2::balance::value<T0>(&v3) >= arg2, 5005);
        (v3, 0x2::coin::into_balance<T1>(v1))
    }

    // decompiled from Move bytecode v7
}

