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

    public fun arb_best_route<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg5: &0x2::clock::Clock, arg6: u64, arg7: u64, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg7 > 0, 101);
        assert!(arg6 > arg7, 102);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg4), 104);
        let v0 = !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3);
        let v1 = !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1) && !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg2);
        assert!(v0 || v1, 103);
        let v2 = 0;
        let v3 = 0;
        let v4 = v3;
        let v5 = 0;
        let v6 = 0;
        let v7 = 0;
        if (v0) {
            let (v8, v9) = choose_direct_cetus_to_db<T0>(arg3, arg4, arg5, arg6);
            if (v8 > 0 && v9 > v3) {
                v2 = 3;
                v4 = v9;
                v5 = v8;
            };
            let (v10, v11, v12) = choose_db_to_direct_cetus<T0>(arg3, arg4, arg5, arg6);
            if (v11 > 0 && v10 > v4) {
                v2 = 4;
                v4 = v10;
                v6 = v11;
                v7 = v12;
            };
        };
        let v13 = 0;
        let v14 = 0;
        let v15 = 0;
        let v16 = 0;
        if (v1) {
            let (v17, v18) = choose_cetus_to_db<T0, T1>(arg1, arg2, arg4, arg5, arg6);
            if (v17 > 0 && v18 > v4) {
                v2 = 1;
                v4 = v18;
                v13 = v17;
            };
            let (v19, v20, v21, v22) = choose_db_to_cetus<T0, T1>(arg1, arg2, arg4, arg5, arg6);
            if (v20 > 0 && v19 > v4) {
                v2 = 2;
                v4 = v19;
                v14 = v20;
                v15 = v21;
                v16 = v22;
            };
        };
        assert!(v2 != 0 && v4 >= arg7, 106);
        if (v2 == 3) {
            exec_direct_cetus_to_db_2leg<T0>(arg0, arg3, arg4, arg5, v5, arg6, arg7, arg8, arg9);
        } else if (v2 == 4) {
            exec_db_to_direct_cetus_2leg<T0>(arg0, arg3, arg4, arg5, v6, v7, arg6, arg7, arg8, arg9);
        } else if (v2 == 1) {
            exec_cetus_to_db_3leg<T0, T1>(arg0, arg1, arg2, arg4, arg5, v13, arg6, arg7, arg8, arg9);
        } else {
            exec_db_to_cetus_3leg<T0, T1>(arg0, arg1, arg2, arg4, arg5, v14, v15, v16, arg6, arg7, arg8, arg9);
        };
    }

    public fun arb_cetus_to_db<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg6 > 0, 101);
        assert!(arg5 > arg6, 102);
        assert!(!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1) && !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg2), 103);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3), 104);
        let (v0, v1) = choose_cetus_to_db<T0, T1>(arg1, arg2, arg3, arg4, arg5);
        assert!(v0 > 0 && v1 >= arg6, 106);
        exec_cetus_to_db_3leg<T0, T1>(arg0, arg1, arg2, arg3, arg4, v0, arg5, arg6, arg7, arg8);
    }

    public fun arb_db_to_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg6 > 0, 101);
        assert!(arg5 > arg6, 102);
        assert!(!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<T0, T1>(arg1) && !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_pause<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg2), 103);
        assert!(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::whitelisted<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3), 104);
        let (v0, v1, v2, v3) = choose_db_to_cetus<T0, T1>(arg1, arg2, arg3, arg4, arg5);
        assert!(v1 > 0 && v0 >= arg6, 106);
        exec_db_to_cetus_3leg<T0, T1>(arg0, arg1, arg2, arg3, arg4, v1, v2, v3, arg5, arg6, arg7, arg8);
    }

    public fun choose_cetus_to_db<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64) : (u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2);
        assert!(v1 > 0 && v2 >= v1, 105);
        let (v3, v4, _, v6) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v2, arg4);
        if (!v3) {
            if (v6 == 0) {
                return (0, 0)
            };
            let (v7, v8, v9) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, v2, arg3);
            let v10 = if (v9 != 0) {
                true
            } else if (v7 != 0) {
                true
            } else {
                (v8 as u128) + 8 <= (v6 as u128)
            };
            if (v10) {
                return (0, 0)
            };
        };
        let v11 = if (v3) {
            v2
        } else {
            0
        };
        let v12 = v11;
        let v13 = if (v3) {
            v4
        } else {
            0
        };
        let v14 = v13;
        let v15 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, true, true, arg4);
        let v16 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v15);
        if (v16 == 0) {
            return (v11, v13)
        };
        let v17 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg1, false, true, v16);
        let v18 = align_lot(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v17), v1);
        if (v18 < v2) {
            return (v11, v13)
        };
        let v19 = 0;
        let v20 = vector[1, 1, 1, 1, 1, 1, 1, 1, 3, 49];
        let v21 = vector[256, 128, 64, 32, 16, 8, 4, 2, 4, 50];
        while (v19 < 10) {
            let v22 = align_lot(clamp_u128_to_u64((v18 as u128) * *0x1::vector::borrow<u128>(&v20, v19) / *0x1::vector::borrow<u128>(&v21, v19), v18), v1);
            let v23 = if (v22 < v2) {
                v2
            } else {
                v22
            };
            if (v23 != v2) {
                let (v24, v25, _, _) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v23, arg4);
                if (v24 && v25 > v13) {
                    v14 = v25;
                    v12 = v23;
                };
            };
            v19 = v19 + 1;
        };
        if (v12 > 0) {
            let v28 = align_lot(clamp_u128_to_u64((v12 as u128) * 7 / 8, v18), v1);
            if (v28 >= v2 && v28 != v12) {
                let (v29, v30, _, _) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v28, arg4);
                if (v29 && v30 > v14) {
                    v14 = v30;
                    v12 = v28;
                };
            };
            let v33 = align_lot(clamp_u128_to_u64((v12 as u128) * 9 / 8, v18), v1);
            let v34 = if (v33 >= v2) {
                if (v33 != v12) {
                    v33 != v28
                } else {
                    false
                }
            } else {
                false
            };
            if (v34) {
                let (v35, v36, _, _) = preview_cetus_to_db<T0, T1>(arg0, arg1, arg2, arg3, v33, arg4);
                if (v35 && v36 > v14) {
                    v14 = v36;
                    v12 = v33;
                };
            };
        };
        (v12, v14)
    }

    public fun choose_db_to_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64) : (u64, u64, u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2);
        assert!(v1 > 0 && v2 >= v1, 105);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg1, true, true, v2);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v3)) {
            return (0, 0, 0, 0)
        };
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3);
        if (v4 == 0) {
            return (0, 0, 0, 0)
        };
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg0, false, true, v4);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v5)) {
            return (0, 0, 0, 0)
        };
        let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v5);
        if (v6 == 0) {
            return (0, 0, 0, 0)
        };
        let v7 = clamp_u128_to_u64((v6 as u128) + 8, arg4);
        let (v8, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, v7, arg3);
        let v11 = if (v10 != 0) {
            true
        } else if (v8 < v2) {
            true
        } else {
            v9 >= v7
        };
        if (v11) {
            return (0, 0, 0, 0)
        };
        let v12 = 0;
        let v13 = v12;
        let v14 = 0;
        let v15 = 0;
        let v16 = 0;
        let (v17, v18, v19, v20, v21) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v7, arg4);
        if (v17 && v18 > v12) {
            v13 = v18;
            v14 = v19;
            v15 = v20;
            v16 = v21;
        };
        let v22 = 0;
        let v23 = vector[1, 1, 1, 1, 1, 1, 1, 1, 3, 1];
        let v24 = vector[256, 128, 64, 32, 16, 8, 4, 2, 4, 1];
        while (v22 < 10) {
            let v25 = clamp_u128_to_u64((arg4 as u128) * *0x1::vector::borrow<u128>(&v23, v22) / *0x1::vector::borrow<u128>(&v24, v22), arg4);
            if (v25 > 0 && v25 != v7) {
                let (v26, v27, v28, v29, v30) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v25, arg4);
                if (v26 && v27 > v13) {
                    v13 = v27;
                    v14 = v28;
                    v15 = v29;
                    v16 = v30;
                };
            };
            v22 = v22 + 1;
        };
        if (v14 > 0) {
            let v31 = clamp_u128_to_u64((v14 as u128) * 7 / 8, arg4);
            if (v31 > 0 && v31 != v14) {
                let (v32, v33, v34, v35, v36) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v31, arg4);
                if (v32 && v33 > v13) {
                    v13 = v33;
                    v14 = v34;
                    v15 = v35;
                    v16 = v36;
                };
            };
            let v37 = clamp_u128_to_u64((v14 as u128) * 9 / 8, arg4);
            let v38 = if (v37 > 0) {
                if (v37 != v14) {
                    v37 != v31
                } else {
                    false
                }
            } else {
                false
            };
            if (v38) {
                let (v39, v40, v41, v42, v43) = preview_db_to_cetus<T0, T1>(arg0, arg1, arg2, arg3, v37, arg4);
                if (v39 && v40 > v13) {
                    v13 = v40;
                    v14 = v41;
                    v15 = v42;
                    v16 = v43;
                };
            };
        };
        (v13, v14, v15, v16)
    }

    public fun choose_db_to_direct_cetus<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg2: &0x2::clock::Clock, arg3: u64) : (u64, u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1);
        assert!(v1 > 0 && v2 >= v1, 105);
        let v3 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, true, true, v2);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v3)) {
            return (0, 0, 0)
        };
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v3);
        if (v4 == 0) {
            return (0, 0, 0)
        };
        let v5 = clamp_u128_to_u64((v4 as u128) + 8, arg3);
        let (v6, v7, v8) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1, v5, arg2);
        let v9 = if (v8 != 0) {
            true
        } else if (v6 < v2) {
            true
        } else {
            v7 >= v5
        };
        if (v9) {
            return (0, 0, 0)
        };
        let v10 = 0;
        let v11 = v10;
        let v12 = 0;
        let v13 = 0;
        let (v14, v15, v16, v17) = preview_db_to_direct_cetus<T0>(arg0, arg1, arg2, v5, arg3);
        if (v14 && v15 > v10) {
            v11 = v15;
            v12 = v16;
            v13 = v17;
        };
        let v18 = 0;
        let v19 = vector[1, 1, 1, 1, 1, 1, 1, 1, 3, 1];
        let v20 = vector[256, 128, 64, 32, 16, 8, 4, 2, 4, 1];
        while (v18 < 10) {
            let v21 = clamp_u128_to_u64((arg3 as u128) * *0x1::vector::borrow<u128>(&v19, v18) / *0x1::vector::borrow<u128>(&v20, v18), arg3);
            if (v21 > 0 && v21 != v5) {
                let (v22, v23, v24, v25) = preview_db_to_direct_cetus<T0>(arg0, arg1, arg2, v21, arg3);
                if (v22 && v23 > v11) {
                    v11 = v23;
                    v12 = v24;
                    v13 = v25;
                };
            };
            v18 = v18 + 1;
        };
        if (v12 > 0) {
            let v26 = clamp_u128_to_u64((v12 as u128) * 7 / 8, arg3);
            if (v26 > 0 && v26 != v12) {
                let (v27, v28, v29, v30) = preview_db_to_direct_cetus<T0>(arg0, arg1, arg2, v26, arg3);
                if (v27 && v28 > v11) {
                    v11 = v28;
                    v12 = v29;
                    v13 = v30;
                };
            };
            let v31 = clamp_u128_to_u64((v12 as u128) * 9 / 8, arg3);
            let v32 = if (v31 > 0) {
                if (v31 != v12) {
                    v31 != v26
                } else {
                    false
                }
            } else {
                false
            };
            if (v32) {
                let (v33, v34, v35, v36) = preview_db_to_direct_cetus<T0>(arg0, arg1, arg2, v31, arg3);
                if (v33 && v34 > v11) {
                    v11 = v34;
                    v12 = v35;
                    v13 = v36;
                };
            };
        };
        (v11, v12, v13)
    }

    public fun choose_direct_cetus_to_db<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg2: &0x2::clock::Clock, arg3: u64) : (u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1);
        assert!(v1 > 0 && v2 >= v1, 105);
        let (v3, v4, v5) = preview_direct_cetus_to_db<T0>(arg0, arg1, arg2, v2, arg3);
        if (!v3) {
            if (v5 == 0) {
                return (0, 0)
            };
            let (v6, v7, v8) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1, v2, arg2);
            let v9 = if (v8 != 0) {
                true
            } else if (v6 != 0) {
                true
            } else {
                (v7 as u128) + 8 <= (v5 as u128)
            };
            if (v9) {
                return (0, 0)
            };
        };
        let v10 = if (v3) {
            v2
        } else {
            0
        };
        let v11 = v10;
        let v12 = if (v3) {
            v4
        } else {
            0
        };
        let v13 = v12;
        let v14 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, false, true, arg3);
        let v15 = align_lot(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v14), v1);
        if (v15 < v2) {
            return (v10, v12)
        };
        let v16 = 0;
        let v17 = vector[1, 1, 1, 1, 1, 1, 1, 1, 3, 49];
        let v18 = vector[256, 128, 64, 32, 16, 8, 4, 2, 4, 50];
        while (v16 < 10) {
            let v19 = align_lot(clamp_u128_to_u64((v15 as u128) * *0x1::vector::borrow<u128>(&v17, v16) / *0x1::vector::borrow<u128>(&v18, v16), v15), v1);
            let v20 = if (v19 < v2) {
                v2
            } else {
                v19
            };
            if (v20 != v2) {
                let (v21, v22, _) = preview_direct_cetus_to_db<T0>(arg0, arg1, arg2, v20, arg3);
                if (v21 && v22 > v12) {
                    v13 = v22;
                    v11 = v20;
                };
            };
            v16 = v16 + 1;
        };
        if (v11 > 0) {
            let v24 = align_lot(clamp_u128_to_u64((v11 as u128) * 7 / 8, v15), v1);
            if (v24 >= v2 && v24 != v11) {
                let (v25, v26, _) = preview_direct_cetus_to_db<T0>(arg0, arg1, arg2, v24, arg3);
                if (v25 && v26 > v13) {
                    v13 = v26;
                    v11 = v24;
                };
            };
            let v28 = align_lot(clamp_u128_to_u64((v11 as u128) * 9 / 8, v15), v1);
            let v29 = if (v28 >= v2) {
                if (v28 != v11) {
                    v28 != v24
                } else {
                    false
                }
            } else {
                false
            };
            if (v29) {
                let (v30, v31, _) = preview_direct_cetus_to_db<T0>(arg0, arg1, arg2, v28, arg3);
                if (v30 && v31 > v13) {
                    v13 = v31;
                    v11 = v28;
                };
            };
        };
        (v11, v13)
    }

    fun clamp_u128_to_u64(arg0: u128, arg1: u64) : u64 {
        if (arg0 > (arg1 as u128)) {
            arg1
        } else {
            (arg0 as u64)
        }
    }

    fun exec_cetus_to_db_3leg<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: u64, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, false, false, arg5, 79226673515401279992447579054, arg4);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v1);
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, false, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(&v3), 4295048017, arg4);
        let v7 = v6;
        0x2::balance::destroy_zero<T0>(v4);
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v7);
        assert!(v8 <= arg6, 107);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(), v5, v3);
        let (v9, v10, v11) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0, arg9), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg9), v8 + arg7, arg4, arg9);
        let v12 = v10;
        let v13 = v9;
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v11);
        assert!(0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v13) == 0, 111);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v13);
        assert!(0x2::coin::value<T0>(&v12) >= v8 + arg7, 108);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut v12, v8, arg9)), 0x2::balance::zero<T1>(), v7);
        let v14 = 0x2::coin::value<T0>(&v12);
        assert!(v14 >= arg7, 108);
        let v15 = ArbExecutedEvent{
            direction        : 1,
            quote_in         : v8,
            deep_qty         : arg5,
            net_profit_quote : v14,
        };
        0x2::event::emit<ArbExecutedEvent>(v15);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v12, arg8);
    }

    fun exec_db_to_cetus_3leg<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: address, arg11: &mut 0x2::tx_context::TxContext) {
        assert!(arg5 <= arg8, 107);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, arg7, 79226673515401279992447579054, arg4);
        let v3 = v2;
        let v4 = v0;
        0x2::balance::destroy_zero<T1>(v1);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3);
        assert!(0x2::balance::value<T0>(&v4) >= arg5, 110);
        let (v6, v7, v8) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg3, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v4, arg5), arg11), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg11), arg6, arg4, arg11);
        let v9 = v7;
        let v10 = v6;
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v8);
        let v11 = arg5 - 0x2::coin::value<T0>(&v9);
        assert!(v11 <= arg8, 107);
        0x2::balance::join<T0>(&mut v4, 0x2::coin::into_balance<T0>(v9));
        let v12 = 0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v10);
        assert!(v12 == arg6, 113);
        let (v13, v14, v15) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, true, true, v12, 4295048017, arg4);
        let v16 = v14;
        0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v13);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T1>(arg0, arg2, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v10), 0x2::balance::zero<T1>(), v15);
        assert!(0x2::balance::value<T1>(&v16) >= v5, 109);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v16, v5), v3);
        assert!(0x2::balance::value<T1>(&v16) == 0, 112);
        0x2::balance::destroy_zero<T1>(v16);
        let v17 = 0x2::balance::value<T0>(&v4);
        assert!(v17 >= arg9, 108);
        let v18 = ArbExecutedEvent{
            direction        : 2,
            quote_in         : v11,
            deep_qty         : v12,
            net_profit_quote : v17,
        };
        0x2::event::emit<ArbExecutedEvent>(v18);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v4, arg11), arg10);
    }

    fun exec_db_to_direct_cetus_2leg<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 <= arg6, 107);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, arg1, true, true, arg5, 4295048017, arg3);
        let v3 = v2;
        let v4 = v1;
        0x2::balance::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0);
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(&v3);
        assert!(0x2::balance::value<T0>(&v4) >= arg4, 110);
        let (v6, v7, v8) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v4, arg4), arg9), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg9), v5, arg3, arg9);
        let v9 = v7;
        let v10 = v6;
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v8);
        let v11 = arg4 - 0x2::coin::value<T0>(&v9);
        assert!(v11 <= arg6, 107);
        0x2::balance::join<T0>(&mut v4, 0x2::coin::into_balance<T0>(v9));
        let v12 = 0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v10);
        assert!(v12 == v5, 113);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, arg1, 0x2::coin::into_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v10), 0x2::balance::zero<T0>(), v3);
        let v13 = 0x2::balance::value<T0>(&v4);
        assert!(v13 >= arg7, 108);
        let v14 = ArbExecutedEvent{
            direction        : 4,
            quote_in         : v11,
            deep_qty         : v12,
            net_profit_quote : v13,
        };
        0x2::event::emit<ArbExecutedEvent>(v14);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v4, arg9), arg8);
    }

    fun exec_direct_cetus_to_db_2leg<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg3: &0x2::clock::Clock, arg4: u64, arg5: u64, arg6: u64, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, arg1, false, false, arg4, 79226673515401279992447579054, arg3);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v1);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(&v3);
        assert!(v4 <= arg5, 107);
        let (v5, v6, v7) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg2, 0x2::coin::from_balance<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v0, arg8), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), v4 + arg6, arg3, arg8);
        let v8 = v6;
        let v9 = v5;
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v7);
        assert!(0x2::coin::value<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(&v9) == 0, 111);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v9);
        assert!(0x2::coin::value<T0>(&v8) >= v4 + arg6, 108);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, arg1, 0x2::balance::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(), 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut v8, v4, arg8)), v3);
        let v10 = 0x2::coin::value<T0>(&v8);
        assert!(v10 >= arg6, 108);
        let v11 = ArbExecutedEvent{
            direction        : 3,
            quote_in         : v4,
            deep_qty         : arg4,
            net_profit_quote : v10,
        };
        0x2::event::emit<ArbExecutedEvent>(v11);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v8, arg7);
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

    public fun preview_db_to_direct_cetus<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64) : (bool, u64, u64, u64) {
        if (arg3 == 0 || arg3 > arg4) {
            return (false, 0, 0, 0)
        };
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1);
        if (v1 == 0 || v2 < v1) {
            return (false, 0, 0, 0)
        };
        let (v3, v4, v5) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1, arg3, arg2);
        let v6 = if (v5 != 0) {
            true
        } else if (v3 < v2) {
            true
        } else {
            v4 >= arg3
        };
        if (v6) {
            return (false, 0, 0, 0)
        };
        let v7 = arg3 - v4;
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, true, true, v3);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v8)) {
            return (false, 0, 0, 0)
        };
        if ((0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v8) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v8) as u128) != (v3 as u128)) {
            return (false, 0, 0, 0)
        };
        let v9 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v8);
        if (v9 <= v7) {
            return (false, 0, 0, 0)
        };
        let v10 = arg3;
        if (v9 < arg3) {
            let (v11, v12, v13) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1, v7, arg2);
            let v14 = if (v13 != 0) {
                true
            } else if (v11 != v3) {
                true
            } else {
                v12 != 0
            };
            if (v14) {
                return (false, 0, 0, 0)
            };
            v10 = v7;
        };
        (true, v9 - v7, v10, v3)
    }

    public fun preview_direct_cetus_to_db<T0>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64) : (bool, u64, u64) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1);
        let v3 = if (v1 == 0) {
            true
        } else if (arg3 < v2) {
            true
        } else {
            arg3 % v1 != 0
        };
        if (v3) {
            return (false, 0, 0)
        };
        let (v4, v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg1, arg3, arg2);
        let v7 = if (v6 != 0) {
            true
        } else if (v4 != 0) {
            true
        } else {
            v5 == 0
        };
        if (v7) {
            return (false, 0, 0)
        };
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP, T0>(arg0, false, false, arg3);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v8) || 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v8) != arg3) {
            return (false, 0, 0)
        };
        let v9 = (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_in(&v8) as u128) + (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_fee_amount(&v8) as u128);
        if (v9 == 0 || v9 > (arg4 as u128)) {
            return (false, 0, 0)
        };
        let v10 = (v9 as u64);
        if (v5 <= v10) {
            return (false, 0, v10)
        };
        (true, v5 - v10, v10)
    }

    // decompiled from Move bytecode v6
}

