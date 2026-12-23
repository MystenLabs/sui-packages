module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::aftermath_perp_adapter {
    struct PerpAccount<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        af_account_id: 0x2::object::ID,
        account_num: u64,
        clearing_house_id: 0x2::object::ID,
        collateral_scalar: u64,
        mark_band_bps: u64,
        admin_cap: 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>,
    }

    public fun account_num<T0, T1>(arg0: &PerpAccount<T0, T1>) : u64 {
        arg0.account_num
    }

    public fun account_vault_id<T0, T1>(arg0: &PerpAccount<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun allocate<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: u64, arg7: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg5, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg4);
        assert_account<T0, T1>(arg1, arg0, arg3);
        assert!(arg1.clearing_house_id == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::allocate_collateral<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(arg2, &arg1.admin_cap, arg3, arg7);
    }

    fun assert_account<T0, T1>(arg0: &PerpAccount<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>) {
        assert!(arg0.vault_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
        assert!(arg0.af_account_id == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
    }

    fun assert_term_over<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked_vault::advance<T0>(arg0, arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::assert_phase(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase_closed());
    }

    fun assert_venue_empty<T0, T1>(arg0: &PerpAccount<T0, T1>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>) {
        assert!(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::collateral_balance<T1>(arg2) == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        if (0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::exists_position<T1>(arg1, arg0.account_num)) {
            let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T1>(arg1, arg0.account_num);
            let v1 = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::collateral(v0);
            assert!(!0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v1) && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::to_balance(v1, (arg0.collateral_scalar as u256)) == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
            assert!(0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::abs_net_base(v0) == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        };
    }

    public fun clearing_house_id<T0, T1>(arg0: &PerpAccount<T0, T1>) : 0x2::object::ID {
        arg0.clearing_house_id
    }

    public fun closed_defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert_term_over<T1>(arg0, arg4);
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::collateral_balance<T1>(arg2);
        if (v0 > 0) {
            do_defund<T0, T1>(arg0, arg1, arg2, arg3, v0, arg5);
        };
    }

    public fun closed_exit_market<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg5: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg8: vector<u128>, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_version(arg2, arg3);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T1>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_term_over<T1>(arg0, arg11);
        assert_account<T0, T1>(arg1, arg0, arg5);
        if (!0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::exists_position<T1>(&arg4, arg1.account_num)) {
            return arg4
        };
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(&mut arg4, &arg1.admin_cap, arg5, &arg8);
        assert!(0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::pending_order_count(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T1>(&arg4, arg1.account_num)) == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_orders_left());
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T1>(&arg4);
        let v1 = position_base<T1>(&arg4, arg1.account_num);
        let v2 = (0x1::u256::min(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(v1) / 1000000000, (arg9 as u256)) as u64);
        let v3 = v2 - v2 % 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v0);
        if (v3 > 0) {
            let v4 = !0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v1);
            let v5 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::terms(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T1>(arg0));
            let v6 = 0x1::u64::min(exit_band_bps(0x2::clock::timestamp_ms(arg11) - 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::unwind_deadline_ms(&v5)), arg10);
            let v7 = if (0x2::tx_context::gas_price(arg12) > 0x2::tx_context::reference_gas_price(arg12)) {
                (0x1::u256::divide_and_round_up(0x1::option::destroy_with_default<u256>(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::priority_taker_fee(v0), 0), 100000000000000) as u64)
            } else {
                0
            };
            let v8 = if (v6 > v7) {
                v6 - v7
            } else {
                0
            };
            let v9 = exit_limit_price(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::base_oracle_price(v0, arg6, arg11), v4, v8, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::tick_size(v0));
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_perp_forced_exit(arg1.vault_id, 0x2::object::id<PerpAccount<T0, T1>>(arg1), 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>>(&arg4), v4, v3, v9);
            let v10 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(arg4, &arg1.admin_cap, arg5, arg6, arg7, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg11, arg12);
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T1>(&mut v10, v4, v3, v9, 3, 0x1::option::none<u64>(), true, 0x1::option::none<u64>());
            let (v11, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(v10, &arg1.admin_cap, arg5, false, false);
            arg4 = v11;
        };
        if (position_base<T1>(&arg4, arg1.account_num) == 0) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::deallocate_free_collateral<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(&mut arg4, &arg1.admin_cap, arg5, arg6, arg7, arg11);
        };
        arg4
    }

    public fun closed_revoke_trader<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: 0x2::object::ID, arg5: &0x2::clock::Clock) {
        assert_term_over<T1>(arg0, arg5);
        assert_account<T0, T1>(arg1, arg0, arg2);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::revoke_assistant_account_cap<T1>(arg2, &arg1.admin_cap, arg3, arg4);
    }

    public fun deallocate<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: u64, arg8: &0x2::clock::Clock) : u64 {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg4);
        do_deallocate<T0, T1>(arg0, arg1, arg2, arg3, arg5, arg6, arg7, arg8)
    }

    public fun defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg4);
        do_defund<T0, T1>(arg0, arg1, arg2, arg3, arg5, arg6);
    }

    fun do_deallocate<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u64, arg7: &0x2::clock::Clock) : u64 {
        assert_account<T0, T1>(arg1, arg0, arg3);
        assert!(arg1.clearing_house_id == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::deallocate_collateral<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(arg2, &arg1.admin_cap, arg3, arg4, arg5, arg6, arg7)
    }

    fun do_defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert_account<T0, T1>(arg1, arg0, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_put_quote<T1>(arg0, 0x2::coin::into_balance<T1>(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::withdraw_collateral<T1>(arg2, &arg1.admin_cap, arg3, arg4, arg5)));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_settle_principal<T1>(arg0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_release_for_defund<T1>(arg0, 0x2::object::id<PerpAccount<T0, T1>>(arg1), arg4), arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_adapter_flow(0x2::object::id<PerpAccount<T0, T1>>(arg1), arg1.vault_id, arg4, 2);
    }

    public fun exit_band_bps(arg0: u64) : u64 {
        if (arg0 >= (500 - 20) * 3600000 / 50) {
            return 500
        };
        20 + arg0 * 50 / 3600000
    }

    public fun exit_limit_price(arg0: u256, arg1: bool, arg2: u64, arg3: u64) : u64 {
        let v0 = (arg3 as u256);
        let v1 = if (arg1) {
            0x1::u256::divide_and_round_up(arg0 * ((10000 - arg2) as u256), 10000 * 1000000000 * v0)
        } else {
            arg0 * ((10000 + arg2) as u256) / 10000 * 1000000000 * v0
        };
        ((v1 * v0) as u64)
    }

    public fun fund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg5, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg4);
        assert_account<T0, T1>(arg1, arg0, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::custody_add<T1>(arg0, 0x2::object::id<PerpAccount<T0, T1>>(arg1), arg7);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::deposit_collateral<T1, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>(arg2, &arg1.admin_cap, arg3, 0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::strategy_take_quote<T1>(arg0, arg7), arg8));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_adapter_flow(0x2::object::id<PerpAccount<T0, T1>>(arg1), arg1.vault_id, arg7, 1);
    }

    public fun mark_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg5: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x2::clock::Clock) {
        assert_account<T0, T1>(arg1, arg0, arg3);
        assert!(arg1.clearing_house_id == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
        let v0 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::from_balance(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::collateral_balance<T1>(arg3), (arg1.collateral_scalar as u256));
        let v1 = v0;
        if (0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::exists_position<T1>(arg2, arg1.account_num)) {
            let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::mark_price<T1>(arg2, arg6, arg7);
            if (arg1.mark_band_bps > 0) {
                assert!(within_band(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::fresh_price<T0, T1>(arg4, arg5, arg7), venue_mark_to_canonical<T0, T1>(arg4, v2), arg1.mark_band_bps), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_mark_divergence());
            };
            let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T1>(arg2, arg1.account_num);
            let (v4, v5) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::cum_funding_rates(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_state<T1>(arg2));
            v1 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v0, 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::collateral(v3)), 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::unrealized_pnl(v3, v2)), 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::calculate_position_funding_internal(v3, v4, v5));
        };
        let v6 = if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v1)) {
            0
        } else {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::to_balance(v1, (arg1.collateral_scalar as u256))
        };
        let v7 = 0x2::clock::timestamp_ms(arg7);
        let (v8, v9) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::apply_custody_mark<T1>(arg0, 0x2::object::id<PerpAccount<T0, T1>>(arg1), v6, v7);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_equity_mark(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0), 2, 0x2::object::id<PerpAccount<T0, T1>>(arg1), v8, v9, v7);
    }

    public fun mark_empty_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x2::clock::Clock) {
        assert_account<T0, T1>(arg1, arg0, arg3);
        assert!(arg1.clearing_house_id == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
        assert_venue_empty<T0, T1>(arg1, arg2, arg3);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::apply_custody_mark<T1>(arg0, 0x2::object::id<PerpAccount<T0, T1>>(arg1), 0, v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_equity_mark(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0), 2, 0x2::object::id<PerpAccount<T0, T1>>(arg1), v1, v2, v0);
    }

    public fun new_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg5: 0x2::object::ID, arg6: u8, arg7: u64, arg8: 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ADMIN>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : PerpAccount<T0, T1> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance_active(arg2, arg3);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T1>(arg0, arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::dex_adapter::assert_dex_allowed<T1>(arg0, arg2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_aftermath_perp());
        let v0 = PerpAccount<T0, T1>{
            id                : 0x2::object::new(arg10),
            config_id         : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2),
            vault_id          : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0),
            af_account_id     : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>>(arg4),
            account_num       : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T1>(arg4),
            clearing_house_id : arg5,
            collateral_scalar : 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::decimal_scalar_from_decimals((arg6 as u64)),
            mark_band_bps     : arg7,
            admin_cap         : arg8,
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::register_custody<T1>(arg0, 0x2::object::id<PerpAccount<T0, T1>>(&v0), 0x2::clock::timestamp_ms(arg9), 60000);
        v0
    }

    fun position_base<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: u64) : u256 {
        let (v0, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, arg1));
        v0
    }

    public fun private_deallocate<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) : u64 {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg8);
        do_deallocate<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
    }

    public fun private_defund<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_private_depositor<T1>(arg0, arg5);
        do_defund<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    public fun retire_account<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg1: &PerpAccount<T0, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x2::clock::Clock) {
        assert_account<T0, T1>(arg1, arg0, arg3);
        assert!(arg1.clearing_house_id == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>>(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_binding());
        assert_venue_empty<T0, T1>(arg1, arg2, arg3);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::retire_custody<T1>(arg0, 0x2::object::id<PerpAccount<T0, T1>>(arg1), v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_custody_retired(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg0), 0x2::object::id<PerpAccount<T0, T1>>(arg1), false, v0);
    }

    public fun share_account<T0, T1>(arg0: PerpAccount<T0, T1>) {
        0x2::transfer::share_object<PerpAccount<T0, T1>>(arg0);
    }

    fun venue_mark_to_canonical<T0, T1>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::PriceOracle<T0, T1>, arg1: u256) : u64 {
        assert!(!0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_bad_mark());
        let v0 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::one();
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_bad_mark());
        let v1 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg1) * 1000000000 / v0;
        assert!(v1 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::perp_bad_mark());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::oracle::normalize_human<T0, T1>(arg0, (v1 as u128), 9)
    }

    public fun within_band(arg0: u64, arg1: u64, arg2: u64) : bool {
        let (v0, v1) = if (arg0 > arg1) {
            (arg1, arg0)
        } else {
            (arg0, arg1)
        };
        if (v0 == 0) {
            return false
        };
        ((v1 - v0) as u128) * 10000 <= (v0 as u128) * (arg2 as u128)
    }

    // decompiled from Move bytecode v7
}

