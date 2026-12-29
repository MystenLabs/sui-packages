module 0x85a35c89d74f009350f8481204bf8e848bd75b2850dc8b3ded78261007b5088::clmm_flash_liq {
    public fun cetus_flash_liquidate_suilend<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T1>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = cetus_open_a2b<T2, T1>(arg0, arg1, arg6, arg7, arg11);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg12);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<T2>(cetus_repay_with_swapback_a2b<T2, T1>(arg0, arg1, suilend_liquidate_and_redeem<T0, T1, T2>(arg2, arg3, arg4, arg5, arg11, v3, arg12), v4, v1, arg8, arg10, arg11), arg9, arg10), 0x2::balance::value<T1>(&v4))
    }

    public fun cetus_flash_liquidate_suilend_b2a<T0, T1, T2>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T2>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = cetus_open_b2a<T1, T2>(arg0, arg1, arg6, arg7, arg11);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg12);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<T2>(cetus_repay_with_swapback_b2a<T1, T2>(arg0, arg1, suilend_liquidate_and_redeem<T0, T1, T2>(arg2, arg3, arg4, arg5, arg11, v3, arg12), v4, v1, arg8, arg10, arg11), arg9, arg10), 0x2::balance::value<T1>(&v4))
    }

    public fun cetus_flash_liquidate_suilend_sui<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T1>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = cetus_open_a2b<0x2::sui::SUI, T1>(arg0, arg1, arg6, arg7, arg12);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg13);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<0x2::sui::SUI>(cetus_repay_with_swapback_a2b<0x2::sui::SUI, T1>(arg0, arg1, suilend_liquidate_and_redeem_sui<T0, T1>(arg2, arg3, arg4, arg5, arg12, arg11, v3, arg13), v4, v1, arg8, arg10, arg12), arg9, arg10), 0x2::balance::value<T1>(&v4))
    }

    public fun cetus_flash_liquidate_suilend_sui_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = cetus_open_b2a<T1, 0x2::sui::SUI>(arg0, arg1, arg6, arg7, arg12);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg13);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<0x2::sui::SUI>(cetus_repay_with_swapback_b2a<T1, 0x2::sui::SUI>(arg0, arg1, suilend_liquidate_and_redeem_sui<T0, T1>(arg2, arg3, arg4, arg5, arg12, arg11, v3, arg13), v4, v1, arg8, arg10, arg12), arg9, arg10), 0x2::balance::value<T1>(&v4))
    }

    public fun cetus_flash_liquidate_suilend_sui_b2a_gas<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, 0x2::sui::SUI>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg12: &mut 0x3::sui_system::SuiSystemState, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = cetus_open_b2a<T1, 0x2::sui::SUI>(arg0, arg1, arg6, arg7, arg13);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg14);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_sui_to_gas(cetus_repay_with_swapback_b2a<T1, 0x2::sui::SUI>(arg0, arg1, suilend_liquidate_and_redeem_sui<T0, T1>(arg2, arg3, arg4, arg5, arg13, arg12, v3, arg14), v4, v1, arg8, arg10, arg13), arg9, arg11), 0x2::balance::value<T1>(&v4))
    }

    public fun cetus_flash_liquidate_suilend_sui_gas<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<0x2::sui::SUI, T1>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg12: &mut 0x3::sui_system::SuiSystemState, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = cetus_open_a2b<0x2::sui::SUI, T1>(arg0, arg1, arg6, arg7, arg13);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg14);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_sui_to_gas(cetus_repay_with_swapback_a2b<0x2::sui::SUI, T1>(arg0, arg1, suilend_liquidate_and_redeem_sui<T0, T1>(arg2, arg3, arg4, arg5, arg13, arg12, v3, arg14), v4, v1, arg8, arg10, arg13), arg9, arg11), 0x2::balance::value<T1>(&v4))
    }

    fun cetus_open_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        assert!(arg2 > 0, 402);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, false, arg2, lim_a2b(arg3), arg4);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    fun cetus_open_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>) {
        assert!(arg2 > 0, 402);
        let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, false, arg2, lim_b2a(arg3), arg4);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    fun cetus_repay_with_swapback_a2b<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, arg5: u128, arg6: address, arg7: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        if (0x2::balance::value<T1>(&arg3) > 0) {
            let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, 0x2::balance::value<T1>(&arg3), lim_b2a(arg5), arg7);
            let v3 = v2;
            0x2::balance::destroy_zero<T1>(v1);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), v3);
            0x2::balance::join<T0>(&mut arg2, v0);
        };
        dispose_dust<T1>(arg3, arg6);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg4);
        assert!(0x2::balance::value<T0>(&arg2) >= v4, 401);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v4), 0x2::balance::zero<T1>(), arg4);
        arg2
    }

    fun cetus_repay_with_swapback_b2a<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x2::balance::Balance<T0>, arg4: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::FlashSwapReceipt<T0, T1>, arg5: u128, arg6: address, arg7: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        if (0x2::balance::value<T0>(&arg3) > 0) {
            let (v0, v1, v2) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, 0x2::balance::value<T0>(&arg3), lim_a2b(arg5), arg7);
            let v3 = v2;
            0x2::balance::destroy_zero<T0>(v0);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v3)), 0x2::balance::zero<T1>(), v3);
            0x2::balance::join<T1>(&mut arg2, v1);
        };
        dispose_dust<T0>(arg3, arg6);
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&arg4);
        assert!(0x2::balance::value<T1>(&arg2) >= v4, 401);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v4), arg4);
        arg2
    }

    fun dispose_dust<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    fun lim_a2b(arg0: u128) : u128 {
        if (arg0 == 0) {
            4295048017
        } else {
            arg0
        }
    }

    fun lim_b2a(arg0: u128) : u128 {
        if (arg0 == 0) {
            79226673515401279992447579054
        } else {
            arg0
        }
    }

    public fun magma_flash_liquidate_suilend<T0, T1, T2>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T2, T1>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = magma_open_a2b<T2, T1>(arg0, arg1, arg6, arg7, arg11);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg12);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<T2>(magma_repay_with_swapback_a2b<T2, T1>(arg0, arg1, suilend_liquidate_and_redeem<T0, T1, T2>(arg2, arg3, arg4, arg5, arg11, v3, arg12), v4, v1, arg8, arg10, arg11), arg9, arg10), 0x2::balance::value<T1>(&v4))
    }

    public fun magma_flash_liquidate_suilend_b2a<T0, T1, T2>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T2>, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = magma_open_b2a<T1, T2>(arg0, arg1, arg6, arg7, arg11);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg12);
        let v3 = &mut v2;
        let v4 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<T2>(magma_repay_with_swapback_b2a<T1, T2>(arg0, arg1, suilend_liquidate_and_redeem<T0, T1, T2>(arg2, arg3, arg4, arg5, arg11, v3, arg12), v4, v1, arg8, arg10, arg11), arg9, arg10), 0x2::balance::value<T1>(&v4))
    }

    fun magma_open_a2b<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>) {
        assert!(arg2 > 0, 402);
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, true, false, arg2, lim_a2b(arg3), arg4);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    fun magma_open_b2a<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: u64, arg3: u128, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>) {
        assert!(arg2 > 0, 402);
        let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, false, false, arg2, lim_b2a(arg3), arg4);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    fun magma_repay_with_swapback_a2b<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>, arg5: u128, arg6: address, arg7: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        if (0x2::balance::value<T1>(&arg3) > 0) {
            let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, false, true, 0x2::balance::value<T1>(&arg3), lim_b2a(arg5), arg7);
            let v3 = v2;
            0x2::balance::destroy_zero<T1>(v1);
            0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg3, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v3)), v3);
            0x2::balance::join<T0>(&mut arg2, v0);
        };
        dispose_dust<T1>(arg3, arg6);
        let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&arg4);
        assert!(0x2::balance::value<T0>(&arg2) >= v4, 401);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, v4), 0x2::balance::zero<T1>(), arg4);
        arg2
    }

    fun magma_repay_with_swapback_b2a<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: 0x2::balance::Balance<T0>, arg4: 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::FlashSwapReceipt<T0, T1>, arg5: u128, arg6: address, arg7: &0x2::clock::Clock) : 0x2::balance::Balance<T1> {
        if (0x2::balance::value<T0>(&arg3) > 0) {
            let (v0, v1, v2) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg0, arg1, true, true, 0x2::balance::value<T0>(&arg3), lim_a2b(arg5), arg7);
            let v3 = v2;
            0x2::balance::destroy_zero<T0>(v0);
            0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg3, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v3)), 0x2::balance::zero<T1>(), v3);
            0x2::balance::join<T1>(&mut arg2, v1);
        };
        dispose_dust<T0>(arg3, arg6);
        let v4 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&arg4);
        assert!(0x2::balance::value<T1>(&arg2) >= v4, 401);
        0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v4), arg4);
        arg2
    }

    public fun mmt_flash_liquidate_suilend<T0, T1, T2>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T2, T1>, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = mmt_open_a2b<T2, T1>(arg0, arg6, arg7, arg11, arg1, arg12);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg12);
        let v3 = &mut v2;
        let v4 = suilend_liquidate_and_redeem<T0, T1, T2>(arg2, arg3, arg4, arg5, arg11, v3, arg12);
        let v5 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<T2>(mmt_repay_with_swapback_a2b<T2, T1>(arg0, v4, v5, v1, arg8, arg10, arg11, arg1, arg12), arg9, arg10), 0x2::balance::value<T1>(&v5))
    }

    public fun mmt_flash_liquidate_suilend_b2a<T0, T1, T2>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T2>, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = mmt_open_b2a<T1, T2>(arg0, arg6, arg7, arg11, arg1, arg12);
        let v2 = 0x2::coin::from_balance<T1>(v0, arg12);
        let v3 = &mut v2;
        let v4 = suilend_liquidate_and_redeem<T0, T1, T2>(arg2, arg3, arg4, arg5, arg11, v3, arg12);
        let v5 = 0x2::coin::into_balance<T1>(v2);
        (settle_profit_ab<T2>(mmt_repay_with_swapback_b2a<T1, T2>(arg0, v4, v5, v1, arg8, arg10, arg11, arg1, arg12), arg9, arg10), 0x2::balance::value<T1>(&v5))
    }

    fun mmt_open_a2b<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        assert!(arg1 > 0, 402);
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, true, false, arg1, lim_a2b(arg2), arg3, arg4, arg5);
        0x2::balance::destroy_zero<T0>(v0);
        (v1, v2)
    }

    fun mmt_open_b2a<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: u64, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt) {
        assert!(arg1 > 0, 402);
        let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, false, false, arg1, lim_b2a(arg2), arg3, arg4, arg5);
        0x2::balance::destroy_zero<T1>(v1);
        (v0, v2)
    }

    fun mmt_repay_with_swapback_a2b<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>, arg3: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg4: u128, arg5: address, arg6: &0x2::clock::Clock, arg7: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg8: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (0x2::balance::value<T1>(&arg2) > 0) {
            let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, false, true, 0x2::balance::value<T1>(&arg2), lim_b2a(arg4), arg6, arg7, arg8);
            let v3 = v2;
            0x2::balance::destroy_zero<T1>(v1);
            let (_, v5) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v3);
            0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, v3, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, v5), arg7, arg8);
            0x2::balance::join<T0>(&mut arg1, v0);
        };
        dispose_dust<T1>(arg2, arg5);
        let (v6, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg3);
        assert!(0x2::balance::value<T0>(&arg1) >= v6, 401);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, arg3, 0x2::balance::split<T0>(&mut arg1, v6), 0x2::balance::zero<T1>(), arg7, arg8);
        arg1
    }

    fun mmt_repay_with_swapback_b2a<T0, T1>(arg0: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: 0x2::balance::Balance<T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::FlashSwapReceipt, arg4: u128, arg5: address, arg6: &0x2::clock::Clock, arg7: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg8: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (0x2::balance::value<T0>(&arg2) > 0) {
            let (v0, v1, v2) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg0, true, true, 0x2::balance::value<T0>(&arg2), lim_a2b(arg4), arg6, arg7, arg8);
            let v3 = v2;
            0x2::balance::destroy_zero<T0>(v0);
            let (v4, _) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v3);
            0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, v3, 0x2::balance::split<T0>(&mut arg2, v4), 0x2::balance::zero<T1>(), arg7, arg8);
            0x2::balance::join<T1>(&mut arg1, v1);
        };
        dispose_dust<T0>(arg2, arg5);
        let (_, v7) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&arg3);
        assert!(0x2::balance::value<T1>(&arg1) >= v7, 401);
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg0, arg3, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg1, v7), arg7, arg8);
        arg1
    }

    fun settle_profit_ab<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: address) : u64 {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 > 0 && v0 >= arg1, 205);
        0x2::balance::send_funds<T0>(arg0, arg2);
        v0
    }

    fun settle_profit_sui_to_gas(arg0: 0x2::balance::Balance<0x2::sui::SUI>, arg1: u64, arg2: &mut 0x2::coin::Coin<0x2::sui::SUI>) : u64 {
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0);
        assert!(v0 > 0 && v0 >= arg1, 205);
        0x2::balance::join<0x2::sui::SUI>(0x2::coin::balance_mut<0x2::sui::SUI>(arg2), arg0);
        v0
    }

    fun suilend_liquidate_and_redeem<T0, T1, T2>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::coin::Coin<T1>, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T2> {
        let (v0, v1) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0x2::coin::into_balance<T2>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity<T0, T2>(arg0, arg3, arg4, v0, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, T2>>(v1), arg6))
    }

    fun suilend_liquidate_and_redeem_sui<T0, T1>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x3::sui_system::SuiSystemState, arg6: &mut 0x2::coin::Coin<T1>, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<0x2::sui::SUI> {
        let (v0, v1) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T1, 0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4, arg6, arg7);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity_request<T0, 0x2::sui::SUI>(arg0, arg3, arg4, v0, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, 0x2::sui::SUI>>(v1), arg7);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::unstake_sui_from_staker<T0>(arg0, arg3, &v2, arg5, arg7);
        0x2::coin::into_balance<0x2::sui::SUI>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::fulfill_liquidity_request<T0, 0x2::sui::SUI>(arg0, arg3, v2, arg7))
    }

    // decompiled from Move bytecode v7
}

