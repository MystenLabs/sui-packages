module 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::route {
    fun buy_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x2::balance::Balance<T0>, arg3: u64, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, false, arg3, 4295048016, arg4);
        let v3 = v2;
        0x2::balance::destroy_zero<T0>(v0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), 0x2::balance::zero<T1>(), v3);
        v1
    }

    fun magma_plan(arg0: u128, arg1: u128, arg2: u64, arg3: u128, arg4: u128, arg5: u64, arg6: u64) : (bool, u64, u128) {
        let v0 = arg3 > arg0;
        let (v1, v2, v3, v4, v5, v6) = if (v0) {
            (arg3, arg4, arg5, arg0, arg1, arg2)
        } else {
            (arg0, arg1, arg2, arg3, arg4, arg5)
        };
        if (0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::edge_ratio(v1, v4, v3, v6) <= 1001000) {
            return (v0, 0, 0)
        };
        let v7 = 0x1::u64::min(0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::best_a_in(v1, v2, v3, v4, v5, v6), arg6);
        if (v7 < 10000) {
            return (v0, 0, 0)
        };
        let (v8, v9, v10) = 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::targets(v1, v2, v3, v6, v7);
        if (v10 < 1000 || v9 <= v4) {
            return (v0, 0, 0)
        };
        (v0, v7, v8)
    }

    fun magma_round<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u64, arg6: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, true, true, arg3, arg4, arg6);
        let v3 = v2;
        let v4 = v1;
        0x2::balance::destroy_zero<T0>(v0);
        let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v3);
        assert!(v5 <= arg3 && 0x2::balance::value<T1>(&v4) >= 1000, 13906834827178409985);
        let (v6, v7, v8) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg2, false, true, 0x2::balance::value<T1>(&v4), 79226673515401279992447579055, arg6);
        let v9 = v8;
        let v10 = v6;
        0x2::balance::destroy_zero<T1>(v7);
        assert!(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v9) == 0x2::balance::value<T1>(&v4), 13906834840063311873);
        assert!(0x2::balance::value<T0>(&v10) > v5 && 0x2::balance::value<T0>(&v10) - v5 >= arg5, 13906834844358410243);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg2, 0x2::balance::zero<T0>(), v4, v9);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut v10, v5), 0x2::balance::zero<T1>(), v3);
        v10
    }

    fun pick(arg0: &vector<u128>, arg1: &vector<u64>, arg2: &vector<bool>, arg3: u128, arg4: u64) : u64 {
        let v0 = 0;
        while (v0 < 3) {
            if (!*0x1::vector::borrow<bool>(arg2, v0)) {
            };
            v0 = v0 + 1;
        };
        3
    }

    public fun run<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T2>, arg5: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg6: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::zero<T0>();
        let v1 = 0;
        let v2 = 0x1::vector::empty<u64>();
        let v3 = &mut v2;
        0x1::vector::push_back<u64>(v3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg1));
        0x1::vector::push_back<u64>(v3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg2));
        0x1::vector::push_back<u64>(v3, 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::joint_fee(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T1, T2>(arg3), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T2>(arg4)));
        let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg6);
        while (v1 < 12) {
            let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg6);
            let v6 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T2>(arg4);
            let v7 = 0x1::vector::empty<u128>();
            let v8 = &mut v7;
            0x1::vector::push_back<u128>(v8, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1));
            0x1::vector::push_back<u128>(v8, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2));
            0x1::vector::push_back<u128>(v8, through(v6, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T1, T2>(arg3)));
            let v9 = vector[false, false, false];
            let v10 = 0;
            loop {
                let v11 = pick(&v7, &v2, &v9, v5, v4);
                if (v11 == 3) {
                    break
                };
                let v12 = *0x1::vector::borrow<u128>(&v7, v11);
                let v13 = if (v11 == 0) {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg1)
                } else if (v11 == 1) {
                    0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg2)
                } else {
                    0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::joint_liquidity(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T1, T2>(arg3), v6)
                };
                let v14 = v5 > v12;
                let (v15, v16, v17, v18, v19, v20) = if (v14) {
                    (v5, 0x1::u128::max(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg6), v13), v4, v12, v13, *0x1::vector::borrow<u64>(&v2, v11))
                } else {
                    (v12, v13, *0x1::vector::borrow<u64>(&v2, v11), v5, 0x1::u128::max(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg6), v13), v4)
                };
                let v21 = 0x1::u64::min(0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::best_a_in(v15, v16, v17, v18, v19, v20), arg7);
                let v22 = 0;
                let v23 = 0;
                let v24 = 0;
                let v25 = 0;
                let v26 = false;
                while (v25 < 8 && v21 >= 10000) {
                    let (v27, v28, v29) = 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::targets(v15, v16, v17, v20, v21);
                    v22 = v29;
                    v23 = v28;
                    v24 = v27;
                    if (v29 < 1000 || v28 <= v18) {
                        break
                    };
                    let v30 = if (v11 == 0) {
                        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, !v14, v14, v29)
                    } else if (v11 == 1) {
                        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg2, !v14, v14, v29)
                    } else {
                        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T1, T2>(arg3, v14, v14, v29)
                    };
                    let v31 = v30;
                    if (!0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v31)) {
                        let v32 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_after_sqrt_price(&v31);
                        let v33 = v32;
                        if (v11 == 2) {
                            v33 = through(v6, v32);
                        };
                        let v34 = v14 && v33 <= v28 + v28 / 1000 || v33 >= v27 - v27 / 1000;
                        v26 = v34;
                        if (v34) {
                            break
                        };
                    };
                    v21 = v21 / 2;
                    v25 = v25 + 1;
                };
                if (!v26) {
                    *0x1::vector::borrow_mut<bool>(&mut v9, v11) = true;
                } else {
                    let v35 = if (v14) {
                        let (v36, v37, v38) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg5, arg6, true, true, v21, v24, arg9);
                        let v39 = v38;
                        0x2::balance::destroy_zero<T0>(v36);
                        let v40 = if (v11 == 0) {
                            sell_b<T0, T1>(arg0, arg1, v37, arg9)
                        } else if (v11 == 1) {
                            sell_b<T0, T1>(arg0, arg2, v37, arg9)
                        } else {
                            sell_b<T0, T2>(arg0, arg4, swap_a<T1, T2>(arg0, arg3, v37, arg9), arg9)
                        };
                        let v41 = v40;
                        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg5, arg6, 0x2::balance::split<T0>(&mut v41, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v39)), 0x2::balance::zero<T1>(), v39);
                        v41
                    } else {
                        let (v42, v43, v44) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg5, arg6, false, true, v22 + v22 / 100, v23, arg9);
                        let v45 = v44;
                        let v46 = v42;
                        0x2::balance::destroy_zero<T1>(v43);
                        let v47 = if (v11 == 0) {
                            let v48 = &mut v46;
                            buy_b<T0, T1>(arg0, arg1, v48, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v45), arg9)
                        } else if (v11 == 1) {
                            let v49 = &mut v46;
                            buy_b<T0, T1>(arg0, arg2, v49, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v45), arg9)
                        } else {
                            let (v50, v51, v52) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg0, arg3, false, false, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v45), 79226673515401279992447579055, arg9);
                            let v53 = v52;
                            0x2::balance::destroy_zero<T2>(v51);
                            let v54 = &mut v46;
                            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg0, arg3, 0x2::balance::zero<T1>(), buy_b<T0, T2>(arg0, arg4, v54, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T2>(&v53), arg9), v53);
                            v50
                        };
                        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg5, arg6, 0x2::balance::zero<T0>(), v47, v45);
                        v46
                    };
                    let v55 = v35;
                    v10 = 0x2::balance::value<T0>(&v55);
                    0x2::balance::join<T0>(&mut v0, v55);
                    v1 = v1 + 1;
                    break
                };
            };
            if (v10 < 20000) {
                break
            };
        };
        assert!(v1 > 0, 13906834646789783553);
        assert!(0x2::balance::value<T0>(&v0) >= arg8, 13906834651084881923);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v0, arg10), 0x2::tx_context::sender(arg10));
    }

    public fun run_magma<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = magma_plan(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg1), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg1), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg1), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg2), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg2), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg2), arg3);
        assert!(v1 > 0, 13906834711214292993);
        let v3 = if (v0) {
            magma_round<T0, T1>(arg0, arg2, arg1, v1, v2, arg4, arg5)
        } else {
            magma_round<T0, T1>(arg0, arg1, arg2, v1, v2, arg4, arg5)
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v3, arg6), 0x2::tx_context::sender(arg6));
    }

    fun sell_b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, 0x2::balance::value<T1>(&arg2), 79226673515401279992447579055, arg3);
        0x2::balance::destroy_zero<T1>(v1);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), arg2, v2);
        v0
    }

    fun swap_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, 0x2::balance::value<T0>(&arg2), 4295048016, arg3);
        0x2::balance::destroy_zero<T0>(v0);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T1>(), v2);
        v1
    }

    fun through(arg0: u128, arg1: u128) : u128 {
        0x1::u128::min(0x1::u128::max(0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::joint_price(arg0, arg1), 4295048016), 79226673515401279992447579055)
    }

    // decompiled from Move bytecode v7
}

