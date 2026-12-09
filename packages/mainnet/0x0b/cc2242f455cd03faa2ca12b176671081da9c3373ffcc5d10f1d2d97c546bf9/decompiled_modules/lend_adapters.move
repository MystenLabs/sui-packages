module 0xbcc2242f455cd03faa2ca12b176671081da9c3373ffcc5d10f1d2d97c546bf9::lend_adapters {
    public fun alphalend_liquidate<T0, T1>(arg0: &mut 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::LendingProtocol, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: 0x2::balance::Balance<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let (v0, v1) = 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::liquidate<T0, T1>(arg0, arg1, arg2, arg3, 0x2::coin::from_balance<T0>(arg4, arg6), arg5, arg6);
        (0x2::coin::into_balance<T1>(0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::fulfill_promise<T1>(arg0, v0, arg5, arg6)), 0x2::coin::into_balance<T0>(v1))
    }

    public fun alphalend_liquidate_sui<T0>(arg0: &mut 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::LendingProtocol, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: 0x2::object::ID, arg3: u64, arg4: u64, arg5: 0x2::balance::Balance<T0>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<0x2::sui::SUI>, 0x2::balance::Balance<T0>) {
        let (v0, v1) = 0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::liquidate<T0, 0x2::sui::SUI>(arg0, arg2, arg3, arg4, 0x2::coin::from_balance<T0>(arg5, arg7), arg6, arg7);
        (0x2::coin::into_balance<0x2::sui::SUI>(0xd631cd66138909636fc3f73ed75820d0c5b76332d1644608ed1c85ea2b8219b4::alpha_lending::fulfill_promise_SUI(arg0, v0, arg1, arg6, arg7)), 0x2::coin::into_balance<T0>(v1))
    }

    public fun pebble_vault_liquidate<T0, T1>(arg0: &0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::registry::Registry, arg1: &mut 0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::VaultMarket<T0, T1>, arg2: &0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::registry::VaultRegistry, arg3: &mut 0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::reserve::TokenReserve<T0>, arg4: &mut 0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::reserve::TokenReserve<T1>, arg5: &0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::registry::OracleRegistry, arg6: &0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::oracle::Oracle, arg7: &0xfa84e5620fda505bbeb9178316a555e1db36f8932dee44210dd88a6464a76ef6::price_adapter::PriceAdapter, arg8: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: 0x2::balance::Balance<T1>, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T1>(&arg9);
        if (v0 == 0) {
            return (0x2::balance::zero<T0>(), arg9)
        };
        let v1 = 0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::view::get_exchange_rate_liquidate(arg5, arg6, arg7, arg8, arg11);
        0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::user::liquidate<T0, T1>(arg0, arg1, arg2, arg3, arg4, &v1, arg9, v0, arg10, true, arg11, arg12)
    }

    public fun pebble_vault_liquidate_rated<T0, T1>(arg0: &0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::registry::Registry, arg1: &mut 0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::vault_market::VaultMarket<T0, T1>, arg2: &0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::registry::VaultRegistry, arg3: &mut 0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::reserve::TokenReserve<T0>, arg4: &mut 0x3dbce0f4cbd6325ca81414cc63a82f35e32bb941610b9120fab0997bc70daa3::reserve::TokenReserve<T1>, arg5: &0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::registry::OracleRegistry, arg6: &0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::oracle::Oracle, arg7: &0xfa84e5620fda505bbeb9178316a555e1db36f8932dee44210dd88a6464a76ef6::price_adapter::PriceAdapter, arg8: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg9: 0x2::balance::Balance<T1>, arg10: u64, arg11: u128, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T1>(&arg9);
        if (v0 == 0) {
            return (0x2::balance::zero<T0>(), arg9)
        };
        let v1 = 0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::view::get_exchange_rate_liquidate(arg5, arg6, arg7, arg8, arg12);
        let v2 = 0x2caaa38d2c1c424d8ec79750c110d2211f2e06d66a9a261204f721175da15bcc::view::rate_liquidate(&v1) * (arg10 as u128) / 10000;
        let v3 = if (v2 > arg11) {
            v2
        } else {
            arg11
        };
        0x937156ee38d5c0a9e061dedd549867aeee88c478fad7f3213b66ca4f95906743::user::liquidate<T0, T1>(arg0, arg1, arg2, arg3, arg4, &v1, arg9, v0, v3, true, arg12, arg13)
    }

    // decompiled from Move bytecode v7
}

