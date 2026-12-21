module 0x5248189cfe120a22ac4d8b08decb17af851ce72549593476936a050ce5098fb6::arb {
    struct ArbExecutedEvent has copy, drop {
        direction: u8,
        quote_in: u64,
        deep_qty: u64,
        net_profit_quote: u64,
    }

    fun align_lot(arg0: u64, arg1: u64) : u64 {
        arg0 / arg1 * arg1
    }

    public fun arb_cetus_to_db<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg6 > 0, 101);
        assert!(arg5 > arg6, 102);
        assert!(!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1) && !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg2), 103);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3), 104);
        let (v0, v1) = choose_cetus_to_db<T0, T1>(arg1, arg2, arg3, arg4, arg5);
        assert!(v0 > 0 && v1 >= arg6, 106);
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, false, false, v0, 79226673515401279992447579054, arg4);
        let v5 = v4;
        0x2::balance::destroy_zero<T1>(v3);
        let (v6, v7, v8) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, false, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(&v5), 4295048017, arg4);
        let v9 = v8;
        0x2::balance::destroy_zero<T0>(v6);
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v9);
        assert!(v10 <= arg5, 107);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(), v7, v5);
        let (v11, v12, v13) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2, arg8), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), v10 + arg6, arg4, arg8);
        let v14 = v12;
        let v15 = v11;
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v13);
        if (0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v15) == 0) {
            0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v15);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>>(v15, arg7);
        };
        assert!(0x2::coin::value<T0>(&v14) >= v10 + arg6, 108);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut v14, v10, arg8)), 0x2::balance::zero<T1>(), v9);
        let v16 = 0x2::coin::value<T0>(&v14);
        assert!(v16 >= arg6, 108);
        let v17 = ArbExecutedEvent{
            direction        : 1,
            quote_in         : v10,
            deep_qty         : v0,
            net_profit_quote : v16,
        };
        0x2::event::emit<ArbExecutedEvent>(v17);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v14, arg7);
    }

    public fun arb_db_to_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg6 > 0, 101);
        assert!(arg5 > arg6, 102);
        assert!(!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1) && !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg2), 103);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3), 104);
        let (v0, v1, v2, v3) = choose_db_to_cetus<T0, T1>(arg1, arg2, arg3, arg4, arg5);
        assert!(v1 > 0 && v0 >= arg6, 106);
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, v3, 79226673515401279992447579054, arg4);
        let v7 = v6;
        let v8 = v4;
        0x2::balance::destroy_zero<T1>(v5);
        let v9 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v7);
        assert!(0x2::balance::value<T0>(&v8) >= v1, 110);
        let (v10, v11, v12) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v8, v1), arg8), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), v2, arg4, arg8);
        let v13 = v11;
        let v14 = v10;
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v12);
        0x2::balance::join<T0>(&mut v8, 0x2::coin::into_balance<T0>(v13));
        let v15 = 0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v14);
        let (v16, v17, v18) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, true, true, v15, 4295048017, arg4);
        let v19 = v17;
        0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v16);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v14), 0x2::balance::zero<T1>(), v18);
        assert!(0x2::balance::value<T1>(&v19) >= v9, 109);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v19, v9), v7);
        if (0x2::balance::value<T1>(&v19) == 0) {
            0x2::balance::destroy_zero<T1>(v19);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v19, arg8), arg7);
        };
        let v20 = 0x2::balance::value<T0>(&v8);
        assert!(v20 >= arg6, 108);
        let v21 = ArbExecutedEvent{
            direction        : 2,
            quote_in         : v1 - 0x2::coin::value<T0>(&v13),
            deep_qty         : v15,
            net_profit_quote : v20,
        };
        0x2::event::emit<ArbExecutedEvent>(v21);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v8, arg8), arg7);
    }

    public fun choose_cetus_to_db<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64) : (u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2);
        assert!(v1 > 0 && v2 >= v1, 105);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, true, true, arg4);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3);
        if (v4 == 0) {
            return (0, 0)
        };
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg1, false, true, v4);
        let v6 = align_lot(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v5), v1);
        if (v6 < v2) {
            return (0, 0)
        };
        let v7 = 0;
        let v8 = 0;
        let v9 = v8;
        let v10 = 0;
        let v11 = vector[1, 1, 1, 1, 1, 1, 3, 49];
        let v12 = vector[64, 32, 16, 8, 4, 2, 4, 50];
        while (v10 < 8) {
            let v13 = align_lot((((v6 as u128) * *0x1::vector::borrow<u128>(&v11, v10) / *0x1::vector::borrow<u128>(&v12, v10)) as u64), v1);
            let v14 = if (v13 < v2) {
                v2
            } else {
                v13
            };
            let (v15, v16, _, _) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v14, arg4);
            if (v15 && v16 > v8) {
                v9 = v16;
                v7 = v14;
            };
            v10 = v10 + 1;
        };
        if (v7 > 0) {
            let v19 = align_lot((((v7 as u128) * 7 / 8) as u64), v1);
            if (v19 >= v2 && v19 != v7) {
                let (v20, v21, _, _) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v19, arg4);
                if (v20 && v21 > v9) {
                    v9 = v21;
                    v7 = v19;
                };
            };
            let v24 = align_lot((((v7 as u128) * 9 / 8) as u64), v1);
            if (v24 >= v2 && v24 != v7) {
                let (v25, v26, _, _) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v24, arg4);
                if (v25 && v26 > v9) {
                    v9 = v26;
                    v7 = v24;
                };
            };
        };
        (v7, v9)
    }

    public fun choose_db_to_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64) : (u64, u64, u64, u64) {
        let v0 = 0;
        let v1 = v0;
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        let v5 = 0;
        let v6 = vector[1, 1, 1, 1, 1, 1, 3, 1];
        let v7 = vector[64, 32, 16, 8, 4, 2, 4, 1];
        while (v5 < 8) {
            let v8 = (((arg4 as u128) * *0x1::vector::borrow<u128>(&v6, v5) / *0x1::vector::borrow<u128>(&v7, v5)) as u64);
            if (v8 > 0) {
                let (v9, v10, v11, v12, v13) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v8, arg4);
                if (v9 && v10 > v0) {
                    v1 = v10;
                    v2 = v11;
                    v3 = v12;
                    v4 = v13;
                };
            };
            v5 = v5 + 1;
        };
        if (v2 > 0) {
            let v14 = (((v2 as u128) * 7 / 8) as u64);
            if (v14 > 0 && v14 != v2) {
                let (v15, v16, v17, v18, v19) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v14, arg4);
                if (v15 && v16 > v1) {
                    v1 = v16;
                    v2 = v17;
                    v3 = v18;
                    v4 = v19;
                };
            };
            let v20 = (((v2 as u128) * 9 / 8) as u64);
            let v21 = if (v20 > arg4) {
                arg4
            } else {
                v20
            };
            if (v21 > 0 && v21 != v2) {
                let (v22, v23, v24, v25, v26) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v21, arg4);
                if (v22 && v23 > v1) {
                    v1 = v23;
                    v2 = v24;
                    v3 = v25;
                    v4 = v26;
                };
            };
        };
        (v1, v2, v3, v4)
    }

    public fun preview_cetus_to_db<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64) : (bool, u64, u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2);
        let v3 = if (v1 == 0) {
            true
        } else if (arg4 < v2) {
            true
        } else {
            arg4 % v1 != 0
        };
        if (v3) {
            return (false, 0, 0, 0)
        };
        let (v4, v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, arg4, arg3);
        let v7 = if (v6 != 0) {
            true
        } else if (v4 != 0) {
            true
        } else {
            v5 == 0
        };
        if (v7) {
            return (false, 0, 0, 0)
        };
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg1, false, false, arg4);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v8) || 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v8) != arg4) {
            return (false, 0, 0, 0)
        };
        let v9 = (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v8) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v8) as u128);
        if (v9 == 0 || v9 > 18446744073709551615) {
            return (false, 0, 0, 0)
        };
        let v10 = (v9 as u64);
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, true, false, v10);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v11) || 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v11) != v10) {
            return (false, 0, 0, 0)
        };
        let v12 = (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v11) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v11) as u128);
        if (v12 == 0 || v12 > (arg5 as u128)) {
            return (false, 0, 0, 0)
        };
        let v13 = (v12 as u64);
        if (v5 <= v13) {
            return (false, 0, v10, v13)
        };
        (true, v5 - v13, v10, v13)
    }

    public fun preview_db_to_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64) : (bool, u64, u64, u64, u64) {
        if (arg4 == 0 || arg4 > arg5) {
            return (false, 0, 0, 0, 0)
        };
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2);
        if (v1 == 0 || v2 < v1) {
            return (false, 0, 0, 0, 0)
        };
        let (v3, v4, v5) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, arg4, arg3);
        let v6 = if (v5 != 0) {
            true
        } else if (v3 < v2) {
            true
        } else {
            v4 >= arg4
        };
        if (v6) {
            return (false, 0, 0, 0, 0)
        };
        let v7 = arg4 - v4;
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg1, true, true, v3);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v8)) {
            return (false, 0, 0, 0, 0)
        };
        if ((0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v8) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v8) as u128) != (v3 as u128)) {
            return (false, 0, 0, 0, 0)
        };
        let v9 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v8);
        if (v9 == 0) {
            return (false, 0, 0, 0, 0)
        };
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, false, true, v9);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v10)) {
            return (false, 0, 0, 0, 0)
        };
        if ((0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v10) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v10) as u128) != (v9 as u128)) {
            return (false, 0, 0, 0, 0)
        };
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v10);
        if (v11 <= v7) {
            return (false, 0, 0, 0, 0)
        };
        let v12 = arg4;
        if (v11 < arg4) {
            let (v13, v14, v15) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, v7, arg3);
            let v16 = if (v15 != 0) {
                true
            } else if (v13 != v3) {
                true
            } else {
                v14 != 0
            };
            if (v16) {
                return (false, 0, 0, 0, 0)
            };
            v12 = v7;
        };
        (true, v11 - v7, v12, v3, v9)
    }

    // decompiled from Move bytecode v6
}

