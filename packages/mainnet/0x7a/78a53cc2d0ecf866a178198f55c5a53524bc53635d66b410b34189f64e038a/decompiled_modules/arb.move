module 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::arb {
    fun buy_magma_sell_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg2, arg3, false, true, arg4, arg5, arg6);
        let v3 = v2;
        let v4 = v0;
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, false, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v3), 4295048016, arg6);
        let v8 = v7;
        0x2::balance::destroy_zero<T0>(v5);
        0x2::balance::destroy_zero<T1>(v1);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg2, arg3, 0x2::balance::zero<T0>(), v6, v3);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut v4, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v8)), 0x2::balance::zero<T1>(), v8);
        v4
    }

    public fun cetus_magma_a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::zero<T0>();
        let v1 = 0;
        let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg1);
        let v3 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::fee_rate<T0, T1>(arg3);
        while (v1 < 5) {
            let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg1);
            let v5 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg3);
            let v6 = v5 > v4;
            let v7 = v6 && 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::wide_edge(v5, v4, v3, v2) || 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::wide_edge(v4, v5, v2, v3);
            if (!v7) {
                break
            };
            let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg1);
            let (v9, v10, v11, v12, v13, v14) = if (v6) {
                (v5, 0x1::u128::max(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg3), v8), v3, v4, v8, v2)
            } else {
                (v4, v8, v2, v5, 0x1::u128::max(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg3), v8), v3)
            };
            let v15 = 0x1::u64::min(0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::best_a_in(v9, v10, v11, v12, v13, v14), arg4);
            let v16 = 0;
            let v17 = false;
            let v18 = 0;
            let v19 = 0;
            let v20 = 0;
            while (v16 < 8 && v15 >= 10000) {
                let (v21, v22, v23) = 0x1fb33c1dc52c71da96edce8ab9688474d045d1a2f6932d9cb9d4f02fa4c8739a::math::targets(v9, v10, v11, v14, v15);
                v18 = v23;
                v19 = v22;
                v20 = v21;
                if (v23 < 1000 || v22 <= v12) {
                    break
                };
                let v24 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, !v6, v6, v23);
                let v25 = !0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v24) && (v6 && 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_after_sqrt_price(&v24) <= v22 + v22 / 1000 || 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_after_sqrt_price(&v24) >= v21 - v21 / 1000);
                v17 = v25;
                if (v25) {
                    break
                };
                v15 = v15 / 2;
                v16 = v16 + 1;
            };
            if (!v17) {
                break
            };
            let v26 = if (v6) {
                sell_magma_buy_cetus<T0, T1>(arg0, arg1, arg2, arg3, v15, v20, arg6)
            } else {
                buy_magma_sell_cetus<T0, T1>(arg0, arg1, arg2, arg3, v18 + v18 / 100, v19, arg6)
            };
            0x2::balance::join<T0>(&mut v0, v26);
            v1 = v1 + 1;
        };
        assert!(v1 > 0, 13906834453516255233);
        assert!(0x2::balance::value<T0>(&v0) >= arg5, 13906834457811353603);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v0, arg7), 0x2::tx_context::sender(arg7));
    }

    fun sell_magma_buy_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg2, arg3, true, true, arg4, arg5, arg6);
        let v3 = v2;
        let v4 = v1;
        let (v5, v6, v7) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, 0x2::balance::value<T1>(&v4), 79226673515401279992447579055, arg6);
        let v8 = v5;
        0x2::balance::destroy_zero<T0>(v0);
        0x2::balance::destroy_zero<T1>(v6);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), v4, v7);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg2, arg3, 0x2::balance::split<T0>(&mut v8, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v3)), 0x2::balance::zero<T1>(), v3);
        v8
    }

    // decompiled from Move bytecode v7
}

