module 0x35f87aede77fc9d68ba21934053349645e668d0c4ac5d7e84870f8ff59d6ddcf::suilend_sweep {
    public fun assert_seized_balance<T0>(arg0: &0x2::balance::Balance<T0>) {
        assert!(0x2::balance::value<T0>(arg0) > 0, 101);
    }

    public fun assert_seized_coin<T0>(arg0: &0x2::coin::Coin<T0>) {
        assert!(0x2::coin::value<T0>(arg0) > 0, 101);
    }

    fun has_borrow_reserve<T0>(arg0: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>, arg1: u64) : bool {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::borrows<T0>(arg0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Borrow>(v0)) {
            if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::borrow_reserve_array_index(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Borrow>(v0, v1)) == arg1) {
                return true
            };
            v1 = v1 + 1;
        };
        false
    }

    fun has_deposit_reserve<T0>(arg0: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>, arg1: u64) : bool {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::deposits<T0>(arg0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Deposit>(v0)) {
            if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::deposit_reserve_array_index(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Deposit>(v0, v1)) == arg1) {
                return true
            };
            v1 = v1 + 1;
        };
        false
    }

    fun has_leg_pre_refresh<T0, T1>(arg0: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64) : bool {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::obligation<T0>(arg0, arg1);
        if (!has_borrow_reserve<T0>(v0, arg2) || !has_deposit_reserve<T0>(v0, arg3)) {
            return false
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::deposited_ctoken_amount<T0, T1>(v0) > 0
    }

    public fun liquidate_and_redeem<T0, T1, T2>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::coin::Coin<T1>, arg6: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T2> {
        let (v0, v1) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        0x2::coin::into_balance<T2>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity<T0, T2>(arg0, arg3, arg4, v0, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, T2>>(v1), arg6))
    }

    public fun liquidate_and_redeem_sui<T0, T1>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x3::sui_system::SuiSystemState, arg6: &mut 0x2::coin::Coin<T1>, arg7: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<0x2::sui::SUI> {
        let (v0, v1) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T1, 0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4, arg6, arg7);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity_request<T0, 0x2::sui::SUI>(arg0, arg3, arg4, v0, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, 0x2::sui::SUI>>(v1), arg7);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::unstake_sui_from_staker<T0>(arg0, arg3, &v2, arg5, arg7);
        0x2::coin::into_balance<0x2::sui::SUI>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::fulfill_liquidity_request<T0, 0x2::sui::SUI>(arg0, arg3, v2, arg7))
    }

    public fun try_clear<T0, T1, T2>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::coin::Coin<T1>, arg7: address, arg8: &mut 0x2::tx_context::TxContext) : bool {
        let v0 = 0x2::coin::zero<T2>(arg8);
        let v1 = &mut v0;
        if (0x2::coin::value<T2>(&v0) > 0) {
            0x2::balance::send_funds<T2>(0x2::coin::into_balance<T2>(v0), arg7);
        } else {
            0x2::coin::destroy_zero<T2>(v0);
        };
        try_liquidate<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, v1, arg8)
    }

    public fun try_clear_sui<T0, T1>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x3::sui_system::SuiSystemState, arg7: &mut 0x2::coin::Coin<T1>, arg8: address, arg9: &mut 0x2::tx_context::TxContext) : bool {
        let v0 = 0x2::coin::zero<0x2::sui::SUI>(arg9);
        let v1 = &mut v0;
        if (0x2::coin::value<0x2::sui::SUI>(&v0) > 0) {
            0x2::balance::send_funds<0x2::sui::SUI>(0x2::coin::into_balance<0x2::sui::SUI>(v0), arg8);
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(v0);
        };
        try_liquidate_sui<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v1, arg9)
    }

    public fun try_liquidate<T0, T1, T2>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::coin::Coin<T1>, arg7: &mut 0x2::coin::Coin<T2>, arg8: &mut 0x2::tx_context::TxContext) : bool {
        let v0 = 0x2::coin::value<T1>(arg6);
        if (v0 == 0) {
            return false
        };
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::is_market_paused<T0>(arg0) || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::is_operation_held<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::operation_liquidate(), arg5)) {
            return false
        };
        if (!has_leg_pre_refresh<T0, T2>(arg0, arg1, arg2, arg3)) {
            return false
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::refresh_obligation<T0>(arg0, arg1, arg5);
        if (!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::is_liquidatable<T0>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::obligation<T0>(arg0, arg1))) {
            return false
        };
        let v1 = if (arg4 == 0 || arg4 >= v0) {
            v0
        } else {
            arg4
        };
        let v2 = 0x2::coin::split<T1>(arg6, v1, arg8);
        let (v3, v4) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::liquidate<T0, T1, T2>(arg0, arg1, arg2, arg3, arg5, &mut v2, arg8);
        0x2::coin::join<T1>(arg6, v2);
        0x2::coin::join<T2>(arg7, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::redeem_ctokens_and_withdraw_liquidity<T0, T2>(arg0, arg3, arg5, v3, 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::RateLimiterExemption<T0, T2>>(v4), arg8));
        true
    }

    public fun try_liquidate_sui<T0, T1>(arg0: &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x3::sui_system::SuiSystemState, arg7: &mut 0x2::coin::Coin<T1>, arg8: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg9: &mut 0x2::tx_context::TxContext) : bool {
        let v0 = 0x2::coin::value<T1>(arg7);
        if (v0 == 0) {
            return false
        };
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::is_market_paused<T0>(arg0) || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::is_operation_held<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::operation_liquidate(), arg5)) {
            return false
        };
        if (!has_leg_pre_refresh<T0, 0x2::sui::SUI>(arg0, arg1, arg2, arg3)) {
            return false
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::refresh_obligation<T0>(arg0, arg1, arg5);
        if (!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::is_liquidatable<T0>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::obligation<T0>(arg0, arg1))) {
            return false
        };
        let v1 = if (arg4 == 0 || arg4 >= v0) {
            v0
        } else {
            arg4
        };
        let v2 = 0x2::coin::split<T1>(arg7, v1, arg9);
        let v3 = &mut v2;
        0x2::coin::join<T1>(arg7, v2);
        0x2::balance::join<0x2::sui::SUI>(0x2::coin::balance_mut<0x2::sui::SUI>(arg8), liquidate_and_redeem_sui<T0, T1>(arg0, arg1, arg2, arg3, arg5, arg6, v3, arg9));
        true
    }

    // decompiled from Move bytecode v7
}

