module 0x8411a6a38cbe1f6eb8177d665ed3c6e044449f981e8bfc6bf477506a51258ece::arb {
    fun buy<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T1>(arg0, arg2, arg3);
        let (v2, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, v0, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3), 1, arg1, arg3);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v4);
        (v2, v3, v1)
    }

    fun choose<T0, T1, T2, T3>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg2: &0x2::clock::Clock, arg3: bool, arg4: bool, arg5: &vector<u64>, arg6: u64, arg7: u64, arg8: u128) : u64 {
        validate(0x2::clock::timestamp_ms(arg2), arg7, arg5, arg6);
        let v0 = arg3 == arg4;
        let v1 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0);
        let v2 = if (arg8 >= 4295048016) {
            if (arg8 <= 79226673515401279992447579055) {
                v0 && v1 > arg8 || v1 < arg8
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 105);
        let v3 = if (arg4) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T2, T3>(arg1, arg2)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T2, T3>(arg1, arg2)
        };
        let v4 = v3;
        assert!(0x1::option::is_some<u64>(&v4) && crosses(arg3, arg4, v1, *0x1::option::borrow<u64>(&v4)), 106);
        let (v5, v6, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::vault_balances<T2, T3>(arg1);
        let v8 = if (arg4) {
            v5
        } else {
            v6
        };
        let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::balances<T0, T1>(arg0);
        let v11 = if (v0) {
            0x2::balance::value<T1>(v10)
        } else {
            0x2::balance::value<T0>(v9)
        };
        let v12 = 0;
        let v13 = 0;
        let v14 = 0;
        while (v14 < 0x1::vector::length<u64>(arg5)) {
            let v15 = *0x1::vector::borrow<u64>(arg5, v14);
            v14 = v14 + 1;
            if (v15 > v8) {
                break
            };
            let (v16, v17) = if (arg4) {
                let (v18, v19, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T2, T3>(arg1, v15, arg2);
                (v18, v19)
            } else {
                let (v21, v22, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T2, T3>(arg1, v15, arg2);
                (v21, v22)
            };
            let (v24, v25) = if (arg4) {
                (v16, v17)
            } else {
                (v17, v16)
            };
            if (v24 >= v15 || v25 <= arg6) {
                continue
            };
            let v26 = v15 - v24;
            if (v26 > v11) {
                continue
            };
            let v27 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, v0, false, v26);
            let v28 = if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v27)) {
                true
            } else if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v27) != v26) {
                true
            } else {
                !in_limit(v0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_after_sqrt_price(&v27), arg8)
            };
            if (v28) {
                continue
            };
            let (v29, v30) = consider(v15, net(v25, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v27), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v27)), v12, v13);
            v13 = v30;
            v12 = v29;
        };
        assert!(v13 >= arg6, 107);
        v12
    }

    fun consider(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : (u64, u64) {
        if (arg1 > arg3) {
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

    fun in_limit(arg0: bool, arg1: u128, arg2: u128) : bool {
        arg0 && arg1 >= arg2 || arg1 <= arg2
    }

    fun net(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg0 <= arg1 || arg0 - arg1 <= arg2) {
            0
        } else {
            arg0 - arg1 - arg2
        }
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

    public entry fun run_bq<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = choose<T0, T1, T0, T1>(arg1, arg2, arg3, false, arg4, &arg5, arg6, arg7, arg8);
        if (arg4) {
            let (v1, v2, v3) = sell<T0, T1>(arg2, arg3, v0, arg9);
            let v4 = v2;
            let v5 = v1;
            let v6 = &mut v5;
            let v7 = &mut v4;
            replenish_a<T0, T1>(arg0, arg1, arg3, v6, v7, v0, arg6, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v5, v3);
            pay<T1>(v4, arg6, arg9);
        } else {
            let (v8, v9, v10) = buy<T0, T1>(arg2, arg3, v0, arg9);
            let v11 = v9;
            let v12 = v8;
            let v13 = &mut v12;
            let v14 = &mut v11;
            replenish_b<T0, T1>(arg0, arg1, arg3, v13, v14, v0, arg6, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v11, v10);
            pay<T0>(v12, arg6, arg9);
        };
    }

    public entry fun run_qb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: bool, arg5: vector<u64>, arg6: u64, arg7: u64, arg8: u128, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = choose<T1, T0, T0, T1>(arg1, arg2, arg3, true, arg4, &arg5, arg6, arg7, arg8);
        if (arg4) {
            let (v1, v2, v3) = sell<T0, T1>(arg2, arg3, v0, arg9);
            let v4 = v2;
            let v5 = v1;
            let v6 = &mut v4;
            let v7 = &mut v5;
            replenish_b<T1, T0>(arg0, arg1, arg3, v6, v7, v0, arg6, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_base<T0, T1>(arg2, v5, v3);
            pay<T1>(v4, arg6, arg9);
        } else {
            let (v8, v9, v10) = buy<T0, T1>(arg2, arg3, v0, arg9);
            let v11 = v9;
            let v12 = v8;
            let v13 = &mut v11;
            let v14 = &mut v12;
            replenish_a<T1, T0>(arg0, arg1, arg3, v13, v14, v0, arg6, arg8);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T1>(arg2, v11, v10);
            pay<T0>(v12, arg6, arg9);
        };
    }

    fun sell<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::vault::FlashLoan) {
        let (v0, v1) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_base<T0, T1>(arg0, arg2, arg3);
        let (v2, v3, v4) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, v0, 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg3), 1, arg1, arg3);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v4);
        (v2, v3, v1)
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

    // decompiled from Move bytecode v7
}

