module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::venue {
    struct LegMark {
        vault_id: 0x2::object::ID,
        config_id: 0x2::object::ID,
        account: 0x2::object::ID,
        venue: 0x1::type_name::TypeName,
        pending: vector<0x1::ascii::String>,
        assets: u128,
        debts: u128,
    }

    public fun assert_can_add_risk<T0, T1: drop>(arg0: T1, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: 0x2::object::ID) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_active_vault<T0>(arg1, arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
        live<T0, T1>(arg1, arg3);
        assert_owner<T0, T1>(arg1, arg5);
    }

    public fun assert_health(arg0: u128, arg1: u64) {
        assert!(arg0 >= (arg1 as u128), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_unhealthy());
    }

    public fun assert_health_param(arg0: u64) {
        assert!(arg0 >= 11000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_health_param());
    }

    public(friend) fun assert_live_leg<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: 0x2::object::ID) {
        live<T0, T1>(arg0, arg1);
        assert_owner<T0, T1>(arg0, arg2);
    }

    fun assert_owner<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: 0x2::object::ID) {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::leg_venue<T0>(arg0, arg1) == 0x1::option::some<0x1::type_name::TypeName>(venue_of<T1>()), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_leg_owner());
    }

    public fun asset_key<T0>() : 0x1::ascii::String {
        0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())
    }

    public fun begin_mark<T0, T1: drop>(arg0: T1, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: vector<0x1::ascii::String>) : LegMark {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        registered<T1>(arg2);
        assert_owner<T0, T1>(arg1, arg3);
        let v0 = 0x1::vector::empty<0x1::ascii::String>();
        0x1::vector::reverse<0x1::ascii::String>(&mut arg4);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::ascii::String>(&arg4)) {
            let v2 = 0x1::vector::pop_back<0x1::ascii::String>(&mut arg4);
            if (!0x1::vector::contains<0x1::ascii::String>(&v0, &v2)) {
                0x1::vector::push_back<0x1::ascii::String>(&mut v0, v2);
            };
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<0x1::ascii::String>(arg4);
        LegMark{
            vault_id  : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1),
            config_id : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2),
            account   : arg3,
            venue     : venue_of<T1>(),
            pending   : v0,
            assets    : 0,
            debts     : 0,
        }
    }

    public fun begin_trade<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultTradeCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: 0x2::object::ID) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_active_vault<T0>(arg1, arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_trade_cap<T0>(arg1, arg2);
        assert_live_leg<T0, T1>(arg1, arg3, arg5);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::invalidate_custody_mark<T0>(arg1, arg5);
    }

    fun code_or_zero<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig) : u8 {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::venue_dex<T0>(arg0);
        if (0x1::option::is_some<u8>(&v0)) {
            *0x1::option::borrow<u8>(&v0)
        } else {
            0
        }
    }

    public fun depositor_take_base_to_repay<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T0>(arg1, arg5);
        repay_take_base<T0, T1, T2>(arg1, arg2, arg3, arg4)
    }

    public fun depositor_take_quote_to_repay<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T0>(arg1, arg5);
        repay_take_quote<T0, T1>(arg1, arg2, arg3, arg4)
    }

    public fun finish_mark<T0, T1: drop>(arg0: T1, arg1: LegMark, arg2: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: &0x2::clock::Clock) : u64 {
        registered<T1>(arg3);
        let LegMark {
            vault_id  : v0,
            config_id : v1,
            account   : v2,
            venue     : v3,
            pending   : v4,
            assets    : v5,
            debts     : v6,
        } = arg1;
        let v7 = v4;
        assert!(v3 == venue_of<T1>(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_leg_owner());
        assert!(v0 == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg2) && v1 == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg3), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_owner<T0, T1>(arg2, v2);
        assert!(0x1::vector::is_empty<0x1::ascii::String>(&v7), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_mark_incomplete());
        let v8 = if (v5 > v6) {
            v5 - v6
        } else {
            0
        };
        assert!(v8 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::overflow());
        let v9 = 0x2::clock::timestamp_ms(arg4);
        let (v10, v11) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::apply_custody_mark<T0>(arg2, v2, (v8 as u64), v9);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_equity_mark(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg2), 2, v2, v10, v11, v9);
        v11
    }

    public fun flow_borrow() : u8 {
        3
    }

    public fun flow_lend() : u8 {
        5
    }

    public fun flow_redeem() : u8 {
        6
    }

    public fun flow_repay() : u8 {
        4
    }

    public fun flow_supply() : u8 {
        1
    }

    public fun flow_withdraw() : u8 {
        2
    }

    public fun holder_take_base_to_repay<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: 0x2::object::ID, arg5: u64) : (0x2::balance::Balance<T1>, u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T0>(arg1, arg2);
        repay_take_base<T0, T1, T2>(arg1, arg3, arg4, arg5)
    }

    public fun holder_take_quote_to_repay<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: 0x2::object::ID, arg5: u64) : 0x2::balance::Balance<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_closed_holder<T0>(arg1, arg2);
        repay_take_quote<T0, T1>(arg1, arg3, arg4, arg5)
    }

    public fun leg_mark_max_age_ms() : u64 {
        60000
    }

    fun live<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig) : u8 {
        let v0 = registered<T1>(arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::dex_adapter::assert_dex_allowed<T0>(arg0, arg1, v0);
        v0
    }

    public fun mark_base_leg<T0, T1, T2: drop>(arg0: T2, arg1: &mut LegMark, arg2: u64, arg3: u64, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T1, T0>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: &0x2::clock::Clock) {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg5) == arg1.config_id, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        take_pending<T2>(arg1, asset_key<T1>());
        if (arg2 == 0 && arg3 == 0) {
            return
        };
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::fresh_price<T1, T0>(arg4, arg5, arg6);
        arg1.assets = arg1.assets + (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::quote_value(arg2, v0) as u128);
        arg1.debts = arg1.debts + (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::quote_value_up(arg3, v0) as u128);
    }

    public fun mark_leg(arg0: &LegMark) : 0x2::object::ID {
        arg0.account
    }

    public fun mark_pending(arg0: &LegMark) : vector<0x1::ascii::String> {
        arg0.pending
    }

    public fun mark_quote_leg<T0, T1: drop>(arg0: T1, arg1: &mut LegMark, arg2: u64, arg3: u64) {
        take_pending<T1>(arg1, asset_key<T0>());
        arg1.assets = arg1.assets + (arg2 as u128);
        arg1.debts = arg1.debts + (arg3 as u128);
    }

    public fun min_health_floor_bps() : u64 {
        11000
    }

    public fun open_leg<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: 0x2::object::ID, arg6: address, arg7: &0x2::clock::Clock) : u8 {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance_active(arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg3), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = live<T0, T1>(arg1, arg3);
        assert!(!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::has_custody<T0>(arg1, arg5), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_leg_exists());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::register_custody<T0>(arg1, arg5, 0x2::clock::timestamp_ms(arg7), 60000);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::bind_leg_venue<T0>(arg1, arg5, venue_of<T1>());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_leg_opened(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg5, v0, venue_of<T1>(), arg6);
        v0
    }

    public fun put_base<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: 0x2::object::ID, arg3: 0x2::balance::Balance<T1>, arg4: u8, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T1, T0>, arg6: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg7: &0x2::clock::Clock) : (u64, u64) {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg6), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_owner<T0, T2>(arg1, arg2);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return (0, 0)
        };
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::quote_value(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::fresh_price<T1, T0>(arg5, arg6, arg7));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_put_aux<T0, T1>(arg1, arg3, v1, 0x2::clock::timestamp_ms(arg7));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_settle_principal<T0>(arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_release_for_defund<T0>(arg1, arg2, v1), v1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg2, code_or_zero<T2>(arg6), 0x1::type_name::with_defining_ids<T1>(), arg4, v0, v1);
        (v0, v1)
    }

    public fun put_base_at_cost<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: 0x2::balance::Balance<T1>, arg5: u64, arg6: u8, arg7: &0x2::clock::Clock) : (u64, u64) {
        assert!(!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::prices_shares<T0>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::priced_vault());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_owner<T0, T2>(arg1, arg3);
        let v0 = 0x2::balance::value<T1>(&arg4);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg4);
            return (0, 0)
        };
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_release_for_defund<T0>(arg1, arg3, arg5);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_put_aux<T0, T1>(arg1, arg4, v1, 0x2::clock::timestamp_ms(arg7));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_settle_principal<T0>(arg1, v1, v1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg3, code_or_zero<T2>(arg2), 0x1::type_name::with_defining_ids<T1>(), arg6, v0, v1);
        (v0, v1)
    }

    public fun put_quote<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: 0x2::balance::Balance<T0>, arg5: u8) : u64 {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_owner<T0, T1>(arg1, arg3);
        let v0 = 0x2::balance::value<T0>(&arg4);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg4);
            return 0
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_put_quote<T0>(arg1, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_settle_principal<T0>(arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_release_for_defund<T0>(arg1, arg3, v0), v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg3, code_or_zero<T1>(arg2), 0x1::type_name::with_defining_ids<T0>(), arg5, v0, v0);
        v0
    }

    fun registered<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig) : u8 {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::venue_dex<T0>(arg0);
        assert!(0x1::option::is_some<u8>(&v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_not_registered());
        *0x1::option::borrow<u8>(&v0)
    }

    fun repay_take_base<T0, T1, T2>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: 0x2::object::ID, arg3: u64) : (0x2::balance::Balance<T1>, u64) {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_owner<T0, T2>(arg0, arg2);
        let (v0, v1) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_take_aux_to_repay<T0, T1>(arg0, arg3);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_add<T0>(arg0, arg2, v1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), arg2, registered<T2>(arg1), 0x1::type_name::with_defining_ids<T1>(), 4, arg3, v1);
        (v0, v1)
    }

    fun repay_take_quote<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: 0x2::object::ID, arg3: u64) : 0x2::balance::Balance<T0> {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_owner<T0, T1>(arg0, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_add<T0>(arg0, arg2, arg3);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), arg2, registered<T1>(arg1), 0x1::type_name::with_defining_ids<T0>(), 4, arg3, arg3);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_take_quote_to_repay<T0>(arg0, arg3)
    }

    public fun retire_leg<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) {
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg1) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        registered<T1>(arg2);
        assert_owner<T0, T1>(arg1, arg3);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::retire_custody<T0>(arg1, arg3, v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_custody_retired(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg3, false, v0);
    }

    public fun retire_orphaned_leg<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg0, arg1);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::venue_dex<T1>(arg2);
        assert!(0x1::option::is_none<u8>(&v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_still_registered());
        assert_owner<T0, T1>(arg0, arg3);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        let (v2, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::apply_custody_mark<T0>(arg0, arg3, 0, v1);
        if (v2 > 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_equity_mark(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 2, arg3, v2, 0, v1);
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::retire_custody<T0>(arg0, arg3, v1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_custody_retired(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), arg3, true, v1);
    }

    public fun take_base<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: 0x2::object::ID, arg6: u64, arg7: u8) : (0x2::balance::Balance<T1>, u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_active_vault<T0>(arg1, arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
        assert_owner<T0, T2>(arg1, arg5);
        let (v0, v1) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_take_aux<T0, T1>(arg1, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_add<T0>(arg1, arg5, v1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg5, live<T0, T2>(arg1, arg3), 0x1::type_name::with_defining_ids<T1>(), arg7, arg6, v1);
        (v0, v1)
    }

    public fun take_base_to_repay<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: 0x2::object::ID, arg5: u64) : (0x2::balance::Balance<T1>, u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
        repay_take_base<T0, T1, T2>(arg1, arg3, arg4, arg5)
    }

    fun take_pending<T0>(arg0: &mut LegMark, arg1: 0x1::ascii::String) {
        assert!(arg0.venue == venue_of<T0>(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_leg_owner());
        let (v0, v1) = 0x1::vector::index_of<0x1::ascii::String>(&arg0.pending, &arg1);
        assert!(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::lending_mark_unknown());
        0x1::vector::swap_remove<0x1::ascii::String>(&mut arg0.pending, v1);
    }

    public fun take_quote<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: 0x2::object::ID, arg6: u64, arg7: u8) : 0x2::balance::Balance<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_active_vault<T0>(arg1, arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
        assert_owner<T0, T1>(arg1, arg5);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_add<T0>(arg1, arg5, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_venue_flow(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg1), arg5, live<T0, T1>(arg1, arg3), 0x1::type_name::with_defining_ids<T0>(), arg7, arg6, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_take_quote<T0>(arg1, arg6)
    }

    public fun take_quote_to_repay<T0, T1: drop>(arg0: T1, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: 0x2::object::ID, arg5: u64) : 0x2::balance::Balance<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg1, arg2);
        repay_take_quote<T0, T1>(arg1, arg3, arg4, arg5)
    }

    public fun untake_base<T0, T1, T2: drop>(arg0: T2, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg2: 0x2::object::ID, arg3: 0x2::balance::Balance<T1>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        assert_owner<T0, T2>(arg1, arg2);
        let v0 = 0x2::balance::value<T1>(&arg3);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg3);
            return
        };
        let v1 = (((arg5 as u128) * (v0 as u128) / (arg4 as u128)) as u64);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_put_aux<T0, T1>(arg1, arg3, v1, 0x2::clock::timestamp_ms(arg6));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_settle_principal<T0>(arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_release_for_defund<T0>(arg1, arg2, v1), v1);
    }

    fun venue_of<T0>() : 0x1::type_name::TypeName {
        0x1::type_name::with_defining_ids<T0>()
    }

    // decompiled from Move bytecode v7
}

