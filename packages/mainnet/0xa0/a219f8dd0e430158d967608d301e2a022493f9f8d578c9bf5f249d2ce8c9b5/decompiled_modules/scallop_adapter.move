module 0x307c466c5845b8f70b2ed3f45844bea229370a5bd70546bc830c4e9b4140a04e::scallop_adapter {
    struct ScallopVenue has drop {
        dummy_field: bool,
    }

    struct HealthFloorSet has copy, drop {
        account: 0x2::object::ID,
        old_bps: u64,
        new_bps: u64,
    }

    struct ScallopAccount<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        market_id: 0x2::object::ID,
        obligation_id: 0x2::object::ID,
        key: 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::ObligationKey,
        lent_base: 0x2::balance::Balance<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>,
        lent_quote: 0x2::balance::Balance<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>,
        min_health_bps: u64,
        own_base: u64,
        own_quote: u64,
    }

    public fun account_market_id<T0, T1>(arg0: &ScallopAccount<T0, T1>) : 0x2::object::ID {
        arg0.market_id
    }

    public fun account_obligation_id<T0, T1>(arg0: &ScallopAccount<T0, T1>) : 0x2::object::ID {
        arg0.obligation_id
    }

    public fun account_vault_id<T0, T1>(arg0: &ScallopAccount<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    fun assert_binding<T0, T1>(arg0: &ScallopAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market) {
        assert_market<T0, T1>(arg0, arg1, arg3);
        assert!(arg0.obligation_id == 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
    }

    fun assert_healthy(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg2: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg3: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg4: &0x2::clock::Clock, arg5: u64) {
        let v0 = 0x1::fixed_point32::get_raw_value(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::debt_value::debts_value_usd_with_weight(arg0, arg2, arg1, arg3, arg4));
        if (v0 == 0) {
            return
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_health((0x1::fixed_point32::get_raw_value(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::collateral_value::collaterals_value_usd_for_liquidation(arg0, arg1, arg2, arg3, arg4)) as u128) * 10000 / (v0 as u128), arg5);
    }

    fun assert_market<T0, T1>(arg0: &ScallopAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market) {
        assert!(arg0.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        assert!(arg0.market_id == 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
    }

    public fun borrow_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg7: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg8: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg9: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg10: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg11: &0x2::clock::Clock, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) {
        let v0 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_can_add_risk<T1, ScallopVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<ScallopAccount<T0, T1>>(arg1));
        assert_binding<T0, T1>(arg1, arg0, arg6, arg7);
        let v1 = ScallopVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base<T1, T0, ScallopVenue>(v1, arg0, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T0>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow::borrow<T0>(arg5, arg6, &arg1.key, arg7, arg8, arg12, arg9, arg11, arg13)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_borrow(), arg10, arg3, arg11);
        assert_healthy(arg6, arg7, arg8, arg9, arg11, arg1.min_health_bps);
    }

    public fun borrow_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg7: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg8: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg9: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg10: &0x2::clock::Clock, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        let v0 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_can_add_risk<T1, ScallopVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<ScallopAccount<T0, T1>>(arg1));
        assert_binding<T0, T1>(arg1, arg0, arg6, arg7);
        let v1 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, ScallopVenue>(v1, arg0, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T1>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::borrow::borrow<T1>(arg5, arg6, &arg1.key, arg7, arg8, arg11, arg9, arg10, arg12)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_borrow());
        assert_healthy(arg6, arg7, arg8, arg9, arg10, arg1.min_health_bps);
    }

    fun collateral_of<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_collateral(arg0, v0)) {
            0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::collateral(arg0, v0)
        } else {
            0
        }
    }

    fun debt_of<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        if (!0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::has_coin_x_as_debt(arg0, v0)) {
            return 0
        };
        let (v1, _) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt(arg0, v0);
        v1
    }

    public fun deposit_collateral_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg7: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = ScallopVenue{dummy_field: false};
        let (v1, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_base<T1, T0, ScallopVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), arg8, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_supply());
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::deposit_collateral::deposit_collateral<T0>(arg5, arg6, arg7, 0x2::coin::from_balance<T0>(v1, arg9), arg9);
        arg1.own_base = next_own(arg1.own_base, collateral_of<T0>(arg6), collateral_of<T0>(arg6));
    }

    public fun deposit_collateral_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg7: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg6, arg7);
        let v0 = ScallopVenue{dummy_field: false};
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::deposit_collateral::deposit_collateral<T1>(arg5, arg6, arg7, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_quote<T1, ScallopVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), arg8, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_supply()), arg9), arg9);
        arg1.own_quote = next_own(arg1.own_quote, collateral_of<T1>(arg6), collateral_of<T1>(arg6));
    }

    fun do_redeem_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = redeem_base_out<T0, T1>(arg0, arg1, arg3, arg4, arg6, arg7, arg8);
        let v1 = ScallopVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base<T1, T0, ScallopVenue>(v1, arg0, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T0>(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_redeem(), arg5, arg2, arg6);
    }

    fun do_redeem_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0x2::clock::Clock, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        assert_market<T0, T1>(arg1, arg0, arg4);
        assert!(0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(&arg1.lent_quote) >= arg6, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v0 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, ScallopVenue>(v0, arg0, arg2, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T1>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::redeem::redeem<T1>(arg3, arg4, 0x2::coin::from_balance<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(0x2::balance::split<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(&mut arg1.lent_quote, arg6), arg7), arg5, arg7)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_redeem());
    }

    fun do_withdraw_collateral_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg8: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg9: &0x2::clock::Clock, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = take_collateral_base_out<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg9, arg10, arg11);
        let v1 = ScallopVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base<T1, T0, ScallopVenue>(v1, arg0, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T0>(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw(), arg8, arg2, arg9);
        assert_healthy(arg4, arg5, arg6, arg7, arg9, arg1.min_health_bps);
    }

    fun do_withdraw_collateral_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg8: &0x2::clock::Clock, arg9: u64, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg4, arg5);
        arg1.own_quote = next_own(arg1.own_quote, collateral_of<T1>(arg4), collateral_of<T1>(arg4));
        let v0 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, ScallopVenue>(v0, arg0, arg2, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T1>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::withdraw_collateral::withdraw_collateral<T1>(arg3, arg4, &arg1.key, arg5, arg6, arg9, arg7, arg8, arg11)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw());
        assert_healthy(arg4, arg5, arg6, arg7, arg8, arg10);
    }

    public fun holder_redeem_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        let v0 = redeem_base_out<T0, T1>(arg0, arg1, arg4, arg5, arg6, arg7, arg8);
        let v1 = ScallopVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base_at_cost<T1, T0, ScallopVenue>(v1, arg0, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T0>(v0), 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_redeem(), arg6);
    }

    public fun holder_redeem_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        do_redeem_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun holder_repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = repayable<T0>(arg4, arg5, arg6, arg7, arg8);
        let v1 = ScallopVenue{dummy_field: false};
        let (v2, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::holder_take_base_to_repay<T1, T0, ScallopVenue>(v1, arg0, arg2, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v0);
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::repay::repay<T0>(arg4, arg5, arg6, 0x2::coin::from_balance<T0>(v2, arg9), arg7, arg9);
    }

    public fun holder_repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = repayable<T1>(arg4, arg5, arg6, arg7, arg8);
        let v1 = ScallopVenue{dummy_field: false};
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::repay::repay<T1>(arg4, arg5, arg6, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::holder_take_quote_to_repay<T1, ScallopVenue>(v1, arg0, arg2, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v0), arg9), arg7, arg9);
    }

    public fun holder_withdraw_collateral_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg8: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg9: &0x2::clock::Clock, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        let v0 = take_collateral_base_out<T0, T1>(arg0, arg1, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        let v1 = ScallopVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base_at_cost<T1, T0, ScallopVenue>(v1, arg0, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), 0x2::coin::into_balance<T0>(v0), 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw(), arg9);
        assert_healthy(arg5, arg6, arg7, arg8, arg9, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::min_health_floor_bps());
    }

    public fun holder_withdraw_collateral_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg8: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg9: &0x2::clock::Clock, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        do_withdraw_collateral_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::min_health_floor_bps(), arg11);
    }

    public fun lend_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_market<T0, T1>(arg1, arg0, arg6);
        let v0 = ScallopVenue{dummy_field: false};
        let (v1, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_base<T1, T0, ScallopVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), arg8, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_lend());
        0x2::balance::join<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(&mut arg1.lent_base, 0x2::coin::into_balance<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::mint::mint<T0>(arg5, arg6, 0x2::coin::from_balance<T0>(v1, arg9), arg7, arg9)));
    }

    public fun lend_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_market<T0, T1>(arg1, arg0, arg6);
        let v0 = ScallopVenue{dummy_field: false};
        0x2::balance::join<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(&mut arg1.lent_quote, 0x2::coin::into_balance<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::mint::mint<T1>(arg5, arg6, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_quote<T1, ScallopVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), arg8, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_lend()), arg9), arg7, arg9)));
    }

    public fun lent_market_coins<T0, T1>(arg0: &ScallopAccount<T0, T1>) : (u64, u64) {
        (0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(&arg0.lent_base), 0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(&arg0.lent_quote))
    }

    fun lent_underlying<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg1: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let (v0, v1, v2, v3) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::balance_sheet(0x779b5c547976899f5474f3a5bc0db36ddf4697ad7e5a901db0415c2281d28162::wit_table::borrow<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::BalanceSheets, 0x1::type_name::TypeName, 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::BalanceSheet>(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::balance_sheets(0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::vault(arg0)), 0x1::type_name::with_defining_ids<T0>()));
        sc_coin_value(arg1, v0, v1, v2, v3)
    }

    public fun mark_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg7: &0x2::clock::Clock) {
        assert_binding<T0, T1>(arg1, arg0, arg5, arg4);
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::accrue_interest::accrue_interest_for_market_and_obligation(arg3, arg4, arg5, arg7);
        sync<T0, T1>(arg1, arg5);
        let (v0, v1) = side<T1>(arg4, arg5, arg1.own_quote, 0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(&arg1.lent_quote));
        let (v2, v3) = side<T0>(arg4, arg5, arg1.own_base, 0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(&arg1.lent_base));
        let v4 = 0x1::vector::empty<0x1::ascii::String>();
        if (v0 > 0 || v1 > 0) {
            0x1::vector::push_back<0x1::ascii::String>(&mut v4, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T1>());
        };
        if (v2 > 0 || v3 > 0) {
            0x1::vector::push_back<0x1::ascii::String>(&mut v4, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T0>());
        };
        let v5 = ScallopVenue{dummy_field: false};
        let v6 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::begin_mark<T1, ScallopVenue>(v5, arg0, arg2, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v4);
        if (v0 > 0 || v1 > 0) {
            let v7 = ScallopVenue{dummy_field: false};
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::mark_quote_leg<T1, ScallopVenue>(v7, &mut v6, v0, v1);
        };
        if (v2 > 0 || v3 > 0) {
            let v8 = ScallopVenue{dummy_field: false};
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::mark_base_leg<T1, T0, ScallopVenue>(v8, &mut v6, v2, v3, arg6, arg2, arg7);
        };
        let v9 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::finish_mark<T1, ScallopVenue>(v9, v6, arg0, arg2, arg7);
    }

    public fun min_health_bps<T0, T1>(arg0: &ScallopAccount<T0, T1>) : u64 {
        arg0.min_health_bps
    }

    public fun new_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : ScallopAccount<T0, T1> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_health_param(arg6);
        assert!(0x1::type_name::with_defining_ids<T0>() != 0x1::type_name::with_defining_ids<T1>(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_asset_mismatch());
        let (v0, v1, v2) = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::open_obligation::open_obligation(arg4, arg8);
        let v3 = v0;
        let v4 = 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation>(&v3);
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::open_obligation::return_obligation(arg4, v3, v2);
        let v5 = ScallopAccount<T0, T1>{
            id             : 0x2::object::new(arg8),
            vault_id       : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0),
            market_id      : 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market>(arg5),
            obligation_id  : v4,
            key            : v1,
            lent_base      : 0x2::balance::zero<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(),
            lent_quote     : 0x2::balance::zero<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(),
            min_health_bps : arg6,
            own_base       : 0,
            own_quote      : 0,
        };
        let v6 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::open_leg<T1, ScallopVenue>(v6, arg0, arg1, arg2, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(&v5), 0x2::object::id_to_address(&v4), arg7);
        v5
    }

    public fun next_own(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = 0x1::u64::min(arg0, arg1);
        if (arg2 >= arg1) {
            v0 + arg2 - arg1
        } else {
            let v2 = arg1 - arg2;
            if (v0 > v2) {
                v0 - v2
            } else {
                0
            }
        }
    }

    public fun own_collateral<T0, T1>(arg0: &ScallopAccount<T0, T1>) : (u64, u64) {
        (arg0.own_base, arg0.own_quote)
    }

    public fun private_redeem_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg8);
        do_redeem_base<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun private_redeem_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0x2::clock::Clock, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg7);
        do_redeem_quote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
    }

    public fun private_repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg4, arg5);
        let v0 = repayable<T0>(arg3, arg4, arg5, arg6, arg7);
        let v1 = ScallopVenue{dummy_field: false};
        let (v2, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::depositor_take_base_to_repay<T1, T0, ScallopVenue>(v1, arg0, arg2, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v0, arg8);
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::repay::repay<T0>(arg3, arg4, arg5, 0x2::coin::from_balance<T0>(v2, arg8), arg6, arg8);
    }

    public fun private_repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg4, arg5);
        let v0 = repayable<T1>(arg3, arg4, arg5, arg6, arg7);
        let v1 = ScallopVenue{dummy_field: false};
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::repay::repay<T1>(arg3, arg4, arg5, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::depositor_take_quote_to_repay<T1, ScallopVenue>(v1, arg0, arg2, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v0, arg8), arg8), arg6, arg8);
    }

    public fun private_withdraw_collateral_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg8: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg9: &0x2::clock::Clock, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg11);
        do_withdraw_collateral_base<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
    }

    public fun private_withdraw_collateral_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg8: &0x2::clock::Clock, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg10);
        let v0 = arg1.min_health_bps;
        do_withdraw_collateral_quote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, v0, arg10);
    }

    public fun redeem_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        do_redeem_base<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    fun redeem_base_out<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg3: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg4: &0x2::clock::Clock, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_market<T0, T1>(arg1, arg0, arg3);
        assert!(0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(&arg1.lent_base) >= arg5, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::redeem::redeem<T0>(arg2, arg3, 0x2::coin::from_balance<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(0x2::balance::split<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(&mut arg1.lent_base, arg5), arg6), arg4, arg6)
    }

    public fun redeem_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg6: &0x2::clock::Clock, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        do_redeem_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun repay_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = repayable<T0>(arg4, arg5, arg6, arg7, arg8);
        let v1 = ScallopVenue{dummy_field: false};
        let (v2, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_base_to_repay<T1, T0, ScallopVenue>(v1, arg0, arg2, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v0);
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::repay::repay<T0>(arg4, arg5, arg6, 0x2::coin::from_balance<T0>(v2, arg9), arg7, arg9);
    }

    public fun repay_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert_binding<T0, T1>(arg1, arg0, arg5, arg6);
        let v0 = repayable<T1>(arg4, arg5, arg6, arg7, arg8);
        let v1 = ScallopVenue{dummy_field: false};
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::repay::repay<T1>(arg4, arg5, arg6, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_quote_to_repay<T1, ScallopVenue>(v1, arg0, arg2, arg3, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), v0), arg9), arg7, arg9);
    }

    fun repayable<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg1: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg3: &0x2::clock::Clock, arg4: u64) : u64 {
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::accrue_interest::accrue_interest_for_market_and_obligation(arg0, arg2, arg1, arg3);
        let v0 = debt_of<T0>(arg1);
        let v1 = if (arg4 < v0) {
            arg4
        } else {
            v0
        };
        assert!(v1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_nothing_to_repay());
        v1
    }

    public fun retire_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &0x2::clock::Clock) {
        assert!(arg1.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        assert!(arg1.obligation_id == 0x2::object::id<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation>(arg3), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        sync<T0, T1>(arg1, arg3);
        assert!(arg1.own_base == 0 && arg1.own_quote == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        let v0 = 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::debt_types(arg3);
        assert!(0x1::vector::is_empty<0x1::type_name::TypeName>(&v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        assert!(0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T0>>(&arg1.lent_base) == 0 && 0x2::balance::value<0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::reserve::MarketCoin<T1>>(&arg1.lent_quote) == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        let v1 = ScallopVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::retire_leg<T1, ScallopVenue>(v1, arg0, arg2, 0x2::object::id<ScallopAccount<T0, T1>>(arg1), arg4);
    }

    public fun sc_coin_value(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        if (arg4 == 0) {
            return arg0
        };
        let v0 = (arg1 as u128) + (arg2 as u128);
        let v1 = if (v0 > (arg3 as u128)) {
            v0 - (arg3 as u128)
        } else {
            0
        };
        let v2 = (arg0 as u128) * v1 / (arg4 as u128);
        assert!(v2 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::overflow());
        (v2 as u64)
    }

    public fun set_min_health<T0, T1>(arg0: &mut ScallopAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg1, arg2);
        assert!(arg0.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_binding());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::assert_health_param(arg3);
        arg0.min_health_bps = arg3;
        let v0 = HealthFloorSet{
            account : 0x2::object::id<ScallopAccount<T0, T1>>(arg0),
            old_bps : arg0.min_health_bps,
            new_bps : arg3,
        };
        0x2::event::emit<HealthFloorSet>(v0);
    }

    public fun share_account<T0, T1>(arg0: ScallopAccount<T0, T1>) {
        0x2::transfer::share_object<ScallopAccount<T0, T1>>(arg0);
    }

    fun side<T0>(arg0: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg2: u64, arg3: u64) : (u64, u64) {
        let v0 = (0x1::u64::min(collateral_of<T0>(arg1), arg2) as u128) + (lent_underlying<T0>(arg0, arg3) as u128);
        assert!(v0 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::overflow());
        ((v0 as u64), debt_of<T0>(arg1))
    }

    fun sync<T0, T1>(arg0: &mut ScallopAccount<T0, T1>, arg1: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation) {
        let v0 = collateral_of<T1>(arg1);
        arg0.own_quote = next_own(arg0.own_quote, v0, v0);
        let v1 = collateral_of<T0>(arg1);
        arg0.own_base = next_own(arg0.own_base, v1, v1);
    }

    fun take_collateral_base_out<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg3: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg4: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg5: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg6: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg7: &0x2::clock::Clock, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_binding<T0, T1>(arg1, arg0, arg3, arg4);
        arg1.own_base = next_own(arg1.own_base, collateral_of<T0>(arg3), collateral_of<T0>(arg3));
        0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::withdraw_collateral::withdraw_collateral<T0>(arg2, arg3, &arg1.key, arg4, arg5, arg8, arg6, arg7, arg9)
    }

    public fun withdraw_collateral_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg8: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg9: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg10: &0x2::clock::Clock, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        do_withdraw_collateral_base<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
    }

    public fun withdraw_collateral_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut ScallopAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::version::Version, arg5: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::obligation::Obligation, arg6: &mut 0xefe8b36d5b2e43728cc323298626b83177803521d195cfb11e15b910e892fddf::market::Market, arg7: &0xca5a5a62f01c79a104bf4d31669e29daa387f325c241de4edbe30986a9bc8b0d::coin_decimals_registry::CoinDecimalsRegistry, arg8: &0x1478a432123e4b3d61878b629f2c692969fdb375644f1251cd278a4b1e7d7cd6::x_oracle::XOracle, arg9: &0x2::clock::Clock, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        let v0 = arg1.min_health_bps;
        do_withdraw_collateral_quote<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, v0, arg11);
    }

    // decompiled from Move bytecode v7
}

