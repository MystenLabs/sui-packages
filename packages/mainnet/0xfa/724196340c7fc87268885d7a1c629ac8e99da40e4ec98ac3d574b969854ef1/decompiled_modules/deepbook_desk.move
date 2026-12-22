module 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk {
    struct DeepBookVenue has drop {
        dummy_field: bool,
    }

    struct DeepBookDesk<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        pool_id: 0x2::object::ID,
        manager: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager,
        deposit_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::DepositCap,
        withdraw_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::WithdrawCap,
        trade_cap: 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::TradeCap,
    }

    public fun place_limit_order<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg6: u64, arg7: u8, arg8: u8, arg9: u64, arg10: u64, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : u128 {
        before_order<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg10);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(&mut arg1.manager, &arg1.trade_cap, arg14);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_limit_order<T0, T1>(arg5, &mut arg1.manager, &v0, arg6, arg7, arg8, arg9, arg10, arg11, false, arg12, arg13, arg14);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::order_id(&v1)
    }

    public fun place_post_only_limit_order<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg6: u64, arg7: u64, arg8: u64, arg9: bool, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : 0x1::option::Option<u128> {
        before_order<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg8);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(&mut arg1.manager, &arg1.trade_cap, arg12);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_post_only_limit_order<T0, T1>(arg5, &mut arg1.manager, &v0, arg6, arg7, arg8, arg9, false, arg10, arg11, arg12);
        if (0x1::option::is_some<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::OrderInfo>(&v1)) {
            0x1::option::some<u128>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::order_id(0x1::option::borrow<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::OrderInfo>(&v1)))
        } else {
            0x1::option::none<u128>()
        }
    }

    public fun migrate<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert_vault<T0, T1>(arg1, arg0);
        let v0 = DeepBookVenue{dummy_field: false};
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::migrate<T0, T1, DeepBookVenue>(v0, arg0, arg2, arg3, arg4, arg5, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), arg6, arg7, arg8);
        deposit<T0, T1, T0>(arg1, v1, arg8);
        deposit<T0, T1, T1>(arg1, v2, arg8);
    }

    fun assert_empty<T0, T1>(arg0: &DeepBookDesk<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>) {
        assert_vault<T0, T1>(arg0, arg1);
        let (v0, v1) = balances<T0, T1>(arg0);
        let v2 = if (v0 == 0) {
            if (v1 == 0) {
                let v3 = open_orders<T0, T1>(arg0, arg2);
                0x1::vector::is_empty<u128>(&v3)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        let (v4, v5, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::locked_balance<T0, T1>(arg2, &arg0.manager);
        assert!(v4 == 0 && v5 == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
    }

    fun assert_pool<T0, T1>(arg0: &DeepBookDesk<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>) {
        assert!(arg0.pool_id == 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::pool_not_allowed());
    }

    fun assert_vault<T0, T1>(arg0: &DeepBookDesk<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>) {
        assert!(arg0.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
    }

    public fun balances<T0, T1>(arg0: &DeepBookDesk<T0, T1>) : (u64, u64) {
        (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(&arg0.manager), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(&arg0.manager))
    }

    fun base_home_at_cost<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert_vault<T0, T1>(arg1, arg0);
        let (v0, v1) = balances<T0, T1>(arg1);
        assert!(arg3 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert!(arg3 <= v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v2 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_value<T1>(arg0, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1));
        let v3 = withdraw<T0, T1, T0>(arg1, arg3, arg5);
        let v4 = DeepBookVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base_at_cost<T1, T0, DeepBookVenue>(v4, arg0, arg2, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), v3, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div(v2 - 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(v2, v1), arg3, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw(), arg4);
    }

    fun before_order<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg6: u64) {
        assert_vault<T0, T1>(arg1, arg0);
        assert_pool<T0, T1>(arg1, arg5);
        let v0 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::begin_trade<T1, DeepBookVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::dex_adapter::assert_pool_allowed<T1>(arg0, arg1.pool_id);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_order_size(arg6, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_order_size(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg3)));
    }

    public fun cancel_all<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        do_cancel_all<T0, T1>(arg0, arg1, arg3, arg4, arg5);
    }

    public fun cancel_orders<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg6: vector<u128>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_not_paused(arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_trade_cap<T1>(arg0, arg2);
        assert_vault<T0, T1>(arg1, arg0);
        assert_pool<T0, T1>(arg1, arg5);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(&mut arg1.manager, &arg1.trade_cap, arg8);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::cancel_live_orders<T0, T1>(arg5, &mut arg1.manager, &v0, arg6, arg7, arg8);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::withdraw_settled_amounts<T0, T1>(arg5, &mut arg1.manager, &v0);
    }

    public fun defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        quote_home<T0, T1>(arg0, arg1, arg3, arg4, arg5);
    }

    public fun defund_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        assert_vault<T0, T1>(arg1, arg0);
        let v0 = withdraw<T0, T1, T0>(arg1, arg5, arg7);
        let v1 = DeepBookVenue{dummy_field: false};
        let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_base<T1, T0, DeepBookVenue>(v1, arg0, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw(), arg3, arg4, arg6);
    }

    public fun defund_base_at_cost<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg2);
        base_home_at_cost<T0, T1>(arg0, arg1, arg3, arg4, arg5, arg6);
    }

    fun deposit<T0, T1, T2>(arg0: &mut DeepBookDesk<T0, T1>, arg1: 0x2::balance::Balance<T2>, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T2>(&arg1) == 0) {
            0x2::balance::destroy_zero<T2>(arg1);
            return
        };
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit_with_cap<T2>(&mut arg0.manager, &arg0.deposit_cap, 0x2::coin::from_balance<T2>(arg1, arg2), arg2);
    }

    fun do_cancel_all<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_vault<T0, T1>(arg1, arg0);
        assert_pool<T0, T1>(arg1, arg2);
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_trader(&mut arg1.manager, &arg1.trade_cap, arg4);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::cancel_all_orders<T0, T1>(arg2, &mut arg1.manager, &v0, arg3, arg4);
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::withdraw_settled_amounts<T0, T1>(arg2, &mut arg1.manager, &v0);
    }

    public fun fund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        assert_vault<T0, T1>(arg1, arg0);
        let v0 = DeepBookVenue{dummy_field: false};
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::take_quote<T1, DeepBookVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), arg5, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_supply());
        deposit<T0, T1, T1>(arg1, v1, arg6);
    }

    public fun holder_cancel_all<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        do_cancel_all<T0, T1>(arg0, arg1, arg3, arg4, arg5);
    }

    public fun holder_recall<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T1>(arg0, arg2);
        let (v0, v1) = balances<T0, T1>(arg1);
        if (v0 > 0) {
            base_home_at_cost<T0, T1>(arg0, arg1, arg3, v0, arg4, arg5);
        };
        if (v1 > 0) {
            quote_home<T0, T1>(arg0, arg1, arg3, v1, arg5);
        };
    }

    public fun manager_id<T0, T1>(arg0: &DeepBookDesk<T0, T1>) : 0x2::object::ID {
        0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(&arg0.manager)
    }

    public fun mark<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookDesk<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg5: &0x2::clock::Clock) : u64 {
        assert_vault<T0, T1>(arg1, arg0);
        assert_pool<T0, T1>(arg1, arg2);
        let (v0, v1) = balances<T0, T1>(arg1);
        let (v2, v3, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::locked_balance<T0, T1>(arg2, &arg1.manager);
        let v5 = DeepBookVenue{dummy_field: false};
        let v6 = 0x1::vector::empty<0x1::ascii::String>();
        let v7 = &mut v6;
        0x1::vector::push_back<0x1::ascii::String>(v7, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T1>());
        0x1::vector::push_back<0x1::ascii::String>(v7, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::asset_key<T0>());
        let v8 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::begin_mark<T1, DeepBookVenue>(v5, arg0, arg4, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), v6);
        let v9 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::mark_quote_leg<T1, DeepBookVenue>(v9, &mut v8, v1 + v3, 0);
        let v10 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::mark_base_leg<T1, T0, DeepBookVenue>(v10, &mut v8, v0 + v2, 0, arg3, arg4, arg5);
        let v11 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::finish_mark<T1, DeepBookVenue>(v11, v8, arg0, arg4, arg5)
    }

    public fun mark_empty<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookDesk<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock) {
        assert_empty<T0, T1>(arg1, arg0, arg2);
        let v0 = DeepBookVenue{dummy_field: false};
        let v1 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::finish_mark<T1, DeepBookVenue>(v1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::begin_mark<T1, DeepBookVenue>(v0, arg0, arg3, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), 0x1::vector::empty<0x1::ascii::String>()), arg0, arg3, arg4);
    }

    public fun open<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : DeepBookDesk<T0, T1> {
        let v0 = 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::dex_adapter::assert_pool_allowed<T1>(arg0, v0);
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::new(arg6);
        let v2 = DeepBookDesk<T0, T1>{
            id           : 0x2::object::new(arg6),
            vault_id     : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0),
            pool_id      : v0,
            manager      : v1,
            deposit_cap  : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_deposit_cap(&mut v1, arg6),
            withdraw_cap : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_withdraw_cap(&mut v1, arg6),
            trade_cap    : 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::mint_trade_cap(&mut v1, arg6),
        };
        let v3 = manager_id<T0, T1>(&v2);
        let v4 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::open_leg<T1, DeepBookVenue>(v4, arg0, arg1, arg2, arg3, 0x2::object::id<DeepBookDesk<T0, T1>>(&v2), 0x2::object::id_to_address(&v3), arg5);
        v2
    }

    public fun open_orders<T0, T1>(arg0: &DeepBookDesk<T0, T1>, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>) : vector<u128> {
        assert_pool<T0, T1>(arg0, arg1);
        0x2::vec_set::into_keys<u128>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_open_orders<T0, T1>(arg1, &arg0.manager))
    }

    public fun pool_id<T0, T1>(arg0: &DeepBookDesk<T0, T1>) : 0x2::object::ID {
        arg0.pool_id
    }

    public fun private_cancel_all<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg4);
        do_cancel_all<T0, T1>(arg0, arg1, arg2, arg3, arg4);
    }

    public fun private_defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg4);
        quote_home<T0, T1>(arg0, arg1, arg2, arg3, arg4);
    }

    public fun private_defund_base<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg5);
        base_home_at_cost<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    fun quote_home<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert_vault<T0, T1>(arg1, arg0);
        let v0 = withdraw<T0, T1, T1>(arg1, arg3, arg4);
        let v1 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::put_quote<T1, DeepBookVenue>(v1, arg0, arg2, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::flow_withdraw());
    }

    public fun retire<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &DeepBookDesk<T0, T1>, arg2: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock) {
        assert_empty<T0, T1>(arg1, arg0, arg2);
        let v0 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::retire_leg<T1, DeepBookVenue>(v0, arg0, arg3, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1), arg4);
    }

    public fun share<T0, T1>(arg0: DeepBookDesk<T0, T1>) {
        0x2::transfer::share_object<DeepBookDesk<T0, T1>>(arg0);
    }

    public fun swap_bluefin<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg7: bool, arg8: u64, arg9: u64, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_bluefin();
        let v1 = 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg6);
        let (v2, v3) = swap_in<T0, T1>(arg0, arg1, arg2, arg3, arg4, v0, v1, arg7, arg8, arg12);
        let (v4, v5) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap<T0, T1>(arg11, arg5, arg6, v2, v3, arg7, true, arg8, arg9, arg10);
        swap_out<T0, T1>(arg1, v0, v1, arg7, arg8, arg9, v4, v5, arg12)
    }

    public fun swap_cetus<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg6: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg7: bool, arg8: u64, arg9: u64, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_cetus();
        let v1 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg6);
        let (v2, v3) = swap_in<T0, T1>(arg0, arg1, arg2, arg3, arg4, v0, v1, arg7, arg8, arg12);
        let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T1, T0>(arg5, arg6, !arg7, true, arg8, arg10, arg11);
        let v7 = v6;
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T1, T0>(&v7) == arg8, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::swap_debt_mismatch());
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T1, T0>(arg5, arg6, v3, v2, v7);
        swap_out<T0, T1>(arg1, v0, v1, arg7, arg8, arg9, v5, v4, arg12)
    }

    fun swap_in<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: u8, arg6: 0x2::object::ID, arg7: bool, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        assert_vault<T0, T1>(arg1, arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::dex_adapter::assert_swap_allowed<T1>(arg0, arg3, arg4, arg2, arg5, arg6);
        let v0 = DeepBookVenue{dummy_field: false};
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue::begin_trade<T1, DeepBookVenue>(v0, arg0, arg2, arg3, arg4, 0x2::object::id<DeepBookDesk<T0, T1>>(arg1));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_order_size(arg8, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_order_size(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg3)));
        if (arg7) {
            (withdraw<T0, T1, T0>(arg1, arg8, arg9), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), withdraw<T0, T1, T1>(arg1, arg8, arg9))
        }
    }

    public fun swap_momentum<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &mut DeepBookDesk<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg6: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg7: bool, arg8: u64, arg9: u64, arg10: u128, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_momentum();
        let v1 = 0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg5);
        let (v2, v3) = swap_in<T0, T1>(arg0, arg1, arg2, arg3, arg4, v0, v1, arg7, arg8, arg12);
        let v4 = v3;
        let v5 = v2;
        let (v6, v7, v8) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg5, arg7, true, arg8, arg10, arg11, arg6, arg12);
        let v9 = v8;
        let (v10, v11) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v9);
        assert!(v10 == 0x2::balance::value<T0>(&v5) && v11 == 0x2::balance::value<T1>(&v4), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::swap_debt_mismatch());
        0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg5, v9, v5, v4, arg6, arg12);
        swap_out<T0, T1>(arg1, v0, v1, arg7, arg8, arg9, v6, v7, arg12)
    }

    fun swap_out<T0, T1>(arg0: &mut DeepBookDesk<T0, T1>, arg1: u8, arg2: 0x2::object::ID, arg3: bool, arg4: u64, arg5: u64, arg6: 0x2::balance::Balance<T0>, arg7: 0x2::balance::Balance<T1>, arg8: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let (v0, v1) = if (arg3) {
            (0x2::balance::value<T0>(&arg6), 0x2::balance::value<T1>(&arg7))
        } else {
            (0x2::balance::value<T1>(&arg7), 0x2::balance::value<T0>(&arg6))
        };
        assert!(v1 >= arg5, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::swap_shortfall());
        let v2 = arg4 - v0;
        deposit<T0, T1, T0>(arg0, arg6, arg8);
        deposit<T0, T1, T1>(arg0, arg7, arg8);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_bm_swap(0x2::object::id<DeepBookDesk<T0, T1>>(arg0), arg0.vault_id, arg1, arg2, arg3, v2, v1);
        (v2, v1)
    }

    public fun vault_id<T0, T1>(arg0: &DeepBookDesk<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    fun withdraw<T0, T1, T2>(arg0: &mut DeepBookDesk<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T2> {
        0x2::coin::into_balance<T2>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw_with_cap<T2>(&mut arg0.manager, &arg0.withdraw_cap, arg1, arg2))
    }

    // decompiled from Move bytecode v7
}

