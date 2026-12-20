module 0x82d732056b77336dd9aaef23a6db9271efbe539a7c63e672de17efda94c1d9d9::suilend_liq {
    public fun flash_liquidate_cetus_a_repay<T0, T1, T2>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg8: u64, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::refresh_reserve_price<T0>(arg0, arg2, arg10, arg4);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::refresh_reserve_price<T0>(arg0, arg3, arg10, arg5);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg6, arg7, false, false, arg8, 79226673515401279992447579055 - 1, arg10);
        let v3 = v2;
        0x2::balance::destroy_zero<T2>(v1);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T2>(&v3);
        let v5 = 0x2::coin::from_balance<T1>(v0, arg11);
        let (v6, v7) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T1, T2>(arg0, arg1, arg2, arg3, arg10, &mut v5, arg11);
        if (0x2::coin::value<T1>(&v5) == 0) {
            0x2::coin::destroy_zero<T1>(v5);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(v5, 0x2::tx_context::sender(arg11));
        };
        let v8 = 0x2::coin::into_balance<T2>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity<T0, T2>(arg0, arg3, arg10, v6, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, T2>>(v7), arg11));
        assert!(0x2::balance::value<T2>(&v8) >= v4, 42);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg6, arg7, 0x2::balance::zero<T1>(), 0x2::balance::split<T2>(&mut v8, v4), v3);
        let v9 = 0x2::balance::value<T2>(&v8);
        if (v9 == 0) {
            0x2::balance::destroy_zero<T2>(v8);
            assert!(arg9 == 0, 42);
        } else {
            let (v10, v11, v12) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg6, arg7, false, true, v9, 79226673515401279992447579055 - 1, arg10);
            let v13 = v10;
            0x2::balance::destroy_zero<T2>(v11);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg6, arg7, 0x2::balance::zero<T1>(), v8, v12);
            assert!(0x2::balance::value<T1>(&v13) >= arg9, 42);
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v13, arg11), 0x2::tx_context::sender(arg11));
        };
    }

    public fun flash_liquidate_cetus_b_repay<T0, T1, T2>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg8: u64, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::refresh_reserve_price<T0>(arg0, arg2, arg10, arg4);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::refresh_reserve_price<T0>(arg0, arg3, arg10, arg5);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg6, arg7, true, false, arg8, 4295048016 + 1, arg10);
        let v3 = v2;
        0x2::balance::destroy_zero<T1>(v0);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T2>(&v3);
        let v5 = 0x2::coin::from_balance<T2>(v1, arg11);
        let (v6, v7) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T2, T1>(arg0, arg1, arg2, arg3, arg10, &mut v5, arg11);
        if (0x2::coin::value<T2>(&v5) == 0) {
            0x2::coin::destroy_zero<T2>(v5);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(v5, 0x2::tx_context::sender(arg11));
        };
        let v8 = 0x2::coin::into_balance<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity<T0, T1>(arg0, arg3, arg10, v6, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, T1>>(v7), arg11));
        assert!(0x2::balance::value<T1>(&v8) >= v4, 42);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg6, arg7, 0x2::balance::split<T1>(&mut v8, v4), 0x2::balance::zero<T2>(), v3);
        let v9 = 0x2::balance::value<T1>(&v8);
        if (v9 == 0) {
            0x2::balance::destroy_zero<T1>(v8);
            assert!(arg9 == 0, 42);
        } else {
            let (v10, v11, v12) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T2>(arg6, arg7, true, true, v9, 4295048016 + 1, arg10);
            let v13 = v11;
            0x2::balance::destroy_zero<T1>(v10);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T2>(arg6, arg7, v8, 0x2::balance::zero<T2>(), v12);
            assert!(0x2::balance::value<T2>(&v13) >= arg9, 42);
            0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::from_balance<T2>(v13, arg11), 0x2::tx_context::sender(arg11));
        };
    }

    // decompiled from Move bytecode v7
}

