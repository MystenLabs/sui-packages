module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked_vault {
    public fun accept_holder<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::object::ID, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_version(arg1, arg2);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0);
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::accept_holder<T0>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), v0, arg3, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_holder_changed(v0, arg3, v1, v2, 0x2::tx_context::sender(arg4));
        v1
    }

    public fun advance<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0x2::clock::Clock) {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0);
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::advance(v0, 0x2::clock::timestamp_ms(arg1));
        if (v1 != v2) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_phase_changed(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), v1, v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::raised(v0), false);
        };
    }

    public fun invite<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: address, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance(arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg0, arg1);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        advance<T0>(arg0, arg5);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::invite<T0>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), v0, arg3, arg4, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_allocation_set(v0, v1, arg3, 0, arg4);
        v1
    }

    public fun propose_holder<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: address) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_version(arg2, arg3);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let (v0, v1) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::propose_holder<T0>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), arg1, arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_holder_proposed(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 0x2::object::id<0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>>(arg1), v0, v1);
    }

    public fun set_allocation<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg0, arg1);
        advance<T0>(arg0, arg4);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_allocation_set(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), arg2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::position_holder(v0, arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::set_allocation(v0, arg2, arg3), arg3);
    }

    public fun subscribe<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg2, arg3);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::direct_deposit_enabled(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::direct_deposit_disabled());
        assert!(!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::pause_flag<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::setup_finalized<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_setup());
        advance<T0>(arg0, arg5);
        let v0 = 0x2::coin::value<T0>(&arg4);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_deposit_size(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_deposit_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg2)));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_within_cap<T0>(arg0, v0);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::put_quote<T0>(arg0, 0x2::coin::into_balance<T0>(arg4));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_subscribed(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 0x2::object::id<0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>>(arg1), v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::subscribe<T0>(v1, arg1, v0, 0x2::clock::timestamp_ms(arg5)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::raised(v1));
    }

    public fun unlock_early<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg2, arg3);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg0, arg1);
        advance<T0>(arg0, arg5);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::terms(v0);
        let (v2, v3) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::unlock_early(v0, arg4, 0x2::clock::timestamp_ms(arg5));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_unlocked_early(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::maturity_ms(&v1), v2, v3);
        advance<T0>(arg0, arg5);
    }

    fun assert_exit_open<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_not_paused(arg1, arg2);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::config_id<T0>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
    }

    fun assert_may_distribute<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_exit_open<T0>(arg0, arg2, arg3);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg0, arg1);
        advance<T0>(arg0, arg4);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::admin_may_distribute(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T0>(arg0)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
    }

    fun assert_may_sync<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_exit_open<T0>(arg0, arg2, arg3);
        advance<T0>(arg0, arg4);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode<T0>(arg0);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::position_shares(v0, 0x2::object::id<0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>>(arg1)) > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_shares());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase(v0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase_closed() || 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase(v0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase_cancelled(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::holders_may_distribute(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::all_custody_retired<T0>(arg0), 0x2::clock::timestamp_ms(arg4)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_venue_open());
    }

    public fun cancel_raise<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_admin<T0>(arg0, arg1);
        advance<T0>(arg0, arg2);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::cancel(v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_phase_changed(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::raised(v0), true);
    }

    public fun claim<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_exit_open<T0>(arg0, arg2, arg3);
        let v0 = 0x2::object::id<0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>>(arg1);
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::settle<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), v0);
        let v3 = v1;
        assert!(0x2::balance::value<T1>(&v3) > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_nothing_due());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_paid(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), v0, v2, 0x1::type_name::with_defining_ids<T1>(), 0x2::balance::value<T1>(&v3), false);
        0x2::coin::from_balance<T1>(v3, arg4)
    }

    public fun create<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::ProtocolAdminCap, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultOperatorCap<T0>) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance_active(arg0, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_admin(arg0, arg1);
        let (v0, v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::create_locked<T0>(arg0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::new(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::new_terms(arg3, arg4, arg5, arg6, arg7, arg8, arg9, 0x2::clock::timestamp_ms(arg10)), arg11), arg10, arg11);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_vault_created(v0, 0x1::type_name::with_defining_ids<T0>(), arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        (v1, v2)
    }

    public fun distribute_asset<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_may_distribute<T0>(arg0, arg1, arg2, arg3, arg5);
        do_distribute_asset<T0, T1>(arg0, arg4);
    }

    public fun distribute_quote<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_may_distribute<T0>(arg0, arg1, arg2, arg3, arg5);
        do_distribute_quote<T0>(arg0, arg4);
    }

    fun do_distribute_asset<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_distributed(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 0x1::type_name::with_defining_ids<T1>(), arg1, 0, 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::distribute<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::release_aux<T0, T1>(arg0, arg1)));
    }

    fun do_distribute_quote<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: u64) {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::release_quote<T0>(arg0, arg1);
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::charge_fees(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), arg1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::add_pending_fee<T0>(arg0, 0x2::balance::split<T0>(&mut v0, v1 + v2));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_distributed(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), 0x1::type_name::with_defining_ids<T0>(), arg1, v1, v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::distribute<T0>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0), v0));
    }

    public fun pay<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::object::ID, arg4: &mut 0x2::tx_context::TxContext) {
        assert_exit_open<T0>(arg0, arg1, arg2);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::locked_mode_mut<T0>(arg0);
        if (!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::has_position(v0, arg3)) {
            return
        };
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::settle<T1>(v0, arg3);
        let v3 = v1;
        let v4 = 0x2::balance::value<T1>(&v3);
        if (v4 == 0) {
            0x2::balance::destroy_zero<T1>(v3);
            return
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_locked_paid(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T0>(arg0), arg3, v2, 0x1::type_name::with_defining_ids<T1>(), v4, true);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v3, arg4), v2);
    }

    public fun sync_asset<T0, T1>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_may_sync<T0>(arg0, arg1, arg2, arg3, arg4);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::aux_balance<T0, T1>(arg0);
        if (v0 > 0) {
            do_distribute_asset<T0, T1>(arg0, v0);
        };
    }

    public fun sync_quote<T0>(arg0: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_may_sync<T0>(arg0, arg1, arg2, arg3, arg4);
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::quote_balance<T0>(arg0);
        if (v0 > 0) {
            do_distribute_quote<T0>(arg0, v0);
        };
    }

    // decompiled from Move bytecode v7
}

