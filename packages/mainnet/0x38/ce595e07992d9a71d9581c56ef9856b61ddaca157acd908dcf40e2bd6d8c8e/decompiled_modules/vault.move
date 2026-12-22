module 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault {
    struct VaultAdminCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct VaultOperatorCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct VaultDepositCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct VaultTradeCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct ShareTransferCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct Vault<phantom T0> has key {
        id: 0x2::object::UID,
        config_id: 0x2::object::ID,
        owner: address,
        allowed_caps: 0x2::vec_set::VecSet<0x2::object::ID>,
        quote: 0x2::balance::Balance<T0>,
        nav_quote_value: u64,
        deployed_quote_value: u64,
        aux_balances: 0x2::bag::Bag,
        pending_performance_fee: 0x2::balance::Balance<T0>,
        total_shares: u64,
        fee_recipient_pending_shares: u64,
        rewards: 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::RewardAccumulator,
        hwm_per_share_q6: u64,
        last_mgmt_fee_ts_sec: u64,
        buy_fee_window: 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::BuyFeeWindow,
        allowed_dex: 0x2::vec_set::VecSet<u8>,
        allowed_pools: 0x2::vec_set::VecSet<0x2::object::ID>,
        resell_royalty_bps: u64,
        allowed_strategy_caps: 0x2::vec_set::VecSet<0x2::object::ID>,
        aux_marks: 0x2::vec_map::VecMap<0x1::type_name::TypeName, Mark>,
        custody_marks: 0x2::vec_map::VecMap<0x2::object::ID, Mark>,
        reward_allowlist: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        drips: 0x2::bag::Bag,
        drip_meta: 0x2::vec_map::VecMap<0x1::type_name::TypeName, DripMeta>,
        setup_finalized: bool,
        paused: bool,
    }

    struct DripMeta has copy, drop, store {
        last_pump_ms: u64,
        active: bool,
    }

    struct Mark has copy, drop, store {
        value_quote: u64,
        marked_at_ms: u64,
        retired: bool,
        max_age_ms: u64,
    }

    struct VaultShare<phantom T0> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        owner: address,
        shares: u64,
        user_reward_state: 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::UserRewardState,
        cost_basis_per_share_q6: u64,
        entry_ms: u64,
    }

    struct ExecutorPolicyKey has copy, drop, store {
        desk_id: 0x2::object::ID,
    }

    struct ExecutorPolicy has store {
        generation: u64,
        executors: 0x2::vec_set::VecSet<address>,
    }

    struct LastSubscribeTxKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DepositCapKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PrivateModeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PrivateMode has store {
        depositor: address,
        pending_depositor: 0x1::option::Option<address>,
        contributed: u64,
        withdrawn: u64,
        perf_fee_bps: u64,
    }

    struct LockedModeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LegVenueKey has copy, drop, store {
        account: 0x2::object::ID,
    }

    public fun id<T0>(arg0: &Vault<T0>) : 0x2::object::ID {
        0x2::object::uid_to_inner(&arg0.id)
    }

    public fun assert_admin<T0>(arg0: &Vault<T0>, arg1: &VaultAdminCap<T0>) {
        assert_cap_in_list<T0>(arg0, 0x2::object::id<VaultAdminCap<T0>>(arg1), arg1.vault_id);
    }

    public fun is_dex_allowed<T0>(arg0: &Vault<T0>, arg1: u8) : bool {
        0x2::vec_set::contains<u8>(&arg0.allowed_dex, &arg1)
    }

    public fun total_shares<T0>(arg0: &Vault<T0>) : u64 {
        arg0.total_shares
    }

    public fun accept_private_depositor<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_version(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = private_mode_mut<T0>(arg0);
        assert!(v1.pending_depositor == 0x1::option::some<address>(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_proposed_depositor());
        v1.depositor = v0;
        v1.pending_depositor = 0x1::option::none<address>();
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_depositor_changed(0x2::object::uid_to_inner(&arg0.id), v1.depositor, v0);
    }

    public fun accrue_mgmt_fee<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert_active_vault<T0>(arg0, arg1, arg2);
        accrue_mgmt_fee_internal<T0>(arg0, arg1, arg3);
    }

    fun accrue_mgmt_fee_internal<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2) / 1000;
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::compute_mgmt_fee_shares(arg0.total_shares, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_management_bps(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_config(arg1)), arg0.last_mgmt_fee_ts_sec, v0);
        if (v1 > 0) {
            arg0.total_shares = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.total_shares, v1);
            arg0.fee_recipient_pending_shares = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.fee_recipient_pending_shares, v1);
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_management_fee(0x2::object::uid_to_inner(&arg0.id), v1, arg0.total_shares, v0 - arg0.last_mgmt_fee_ts_sec);
        };
        arg0.last_mgmt_fee_ts_sec = v0;
    }

    public fun add_allowed_pool<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance(arg2);
        assert_admin<T0>(arg0, arg1);
        assert!(!arg0.setup_finalized, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::setup_already_finalized());
        if (!0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_pools, &arg3)) {
            0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_pools, arg3);
        };
    }

    public fun add_executor<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: address) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance(arg2);
        assert_admin<T0>(arg0, arg1);
        let v0 = ExecutorPolicyKey{desk_id: arg3};
        let v1 = 0x2::dynamic_field::borrow_mut<ExecutorPolicyKey, ExecutorPolicy>(&mut arg0.id, v0);
        if (!0x2::vec_set::contains<address>(&v1.executors, &arg4)) {
            0x2::vec_set::insert<address>(&mut v1.executors, arg4);
        };
    }

    public(friend) fun add_pending_fee<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(&mut arg0.pending_performance_fee, arg1);
    }

    public fun admin_allow_reward<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>) {
        assert_admin<T0>(arg0, arg1);
        let v0 = reward_key<T1>();
        if (!0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.reward_allowlist, &v0)) {
            0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg0.reward_allowlist, v0);
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_reward_type_allowed(0x2::object::uid_to_inner(&arg0.id), v0, true);
    }

    public fun admin_create_drip<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_admin<T0>(arg0, arg1);
        assert_prices_shares<T0>(arg0);
        let v0 = reward_key<T1>();
        assert!(!0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_exists());
        let v1 = 0x2::clock::timestamp_ms(arg3);
        0x2::bag::add<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&mut arg0.drips, v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::new<T1>(0x2::balance::zero<T1>(), arg2, v1 / 1000));
        let v2 = DripMeta{
            last_pump_ms : v1,
            active       : false,
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, DripMeta>(&mut arg0.drip_meta, v0, v2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_created(0x2::object::uid_to_inner(&arg0.id), v0, arg2);
    }

    public fun admin_disallow_reward<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>) {
        assert_admin<T0>(arg0, arg1);
        let v0 = reward_key<T1>();
        if (0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.reward_allowlist, &v0)) {
            0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg0.reward_allowlist, &v0);
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_reward_type_allowed(0x2::object::uid_to_inner(&arg0.id), v0, false);
    }

    public fun admin_force_mark_aux<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_admin<T0>(arg0, arg1);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, &v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        assert_force_mark_bound(arg2, 0x2::vec_map::get<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, &v0).value_quote, arg3);
        let (v1, v2) = apply_aux_mark<T0>(arg0, v0, arg3, 0x2::clock::timestamp_ms(arg4));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_equity_mark(0x2::object::uid_to_inner(&arg0.id), 1, 0x2::object::uid_to_inner(&arg0.id), v1, v2, 0x2::clock::timestamp_ms(arg4));
    }

    public fun admin_force_mark_custody<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_admin<T0>(arg0, arg1);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg3), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_force_mark_bound(arg2, 0x2::vec_map::get<0x2::object::ID, Mark>(&arg0.custody_marks, &arg3).value_quote, arg4);
        let (v0, v1) = apply_custody_mark<T0>(arg0, arg3, arg4, 0x2::clock::timestamp_ms(arg5));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_equity_mark(0x2::object::uid_to_inner(&arg0.id), 2, arg3, v0, v1, 0x2::clock::timestamp_ms(arg5));
    }

    public fun admin_fund_drip<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: 0x2::coin::Coin<T1>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_admin<T0>(arg0, arg1);
        fund_drip_internal<T0, T1>(arg0, arg2, arg3, 0x2::tx_context::sender(arg4));
    }

    public fun admin_set_deposit_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: u64) {
        assert_admin<T0>(arg0, arg1);
        let v0 = DepositCapKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<DepositCapKey>(&arg0.id, v0)) {
            let v1 = DepositCapKey{dummy_field: false};
            0x2::dynamic_field::remove<DepositCapKey, u64>(&mut arg0.id, v1);
        };
        let v2 = DepositCapKey{dummy_field: false};
        0x2::dynamic_field::add<DepositCapKey, u64>(&mut arg0.id, v2, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_vault_deposit_cap(0x2::object::uid_to_inner(&arg0.id), arg2, arg0.nav_quote_value);
    }

    public fun admin_set_drip_rate<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_admin<T0>(arg0, arg1);
        let v0 = reward_key<T1>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::set_rate<T1>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&mut arg0.drips, v0), arg2, arg3);
        let v2 = 0x2::balance::value<T1>(&v1);
        let v3 = credit_release<T0, T1>(arg0, v0, v1);
        refresh_drip_meta<T0, T1>(arg0, v0, 0x2::clock::timestamp_ms(arg3));
        let (v4, _) = drip_state<T0, T1>(arg0, v0);
        if (v2 > 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_pumped(0x2::object::uid_to_inner(&arg0.id), v0, v2, v4, v3);
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_created(0x2::object::uid_to_inner(&arg0.id), v0, arg2);
    }

    public fun admin_withdraw_drip<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_admin<T0>(arg0, arg1);
        let v0 = reward_key<T1>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        let (v1, v2) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::withdraw_all<T1>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&mut arg0.drips, v0), arg2);
        let v3 = v1;
        let v4 = credit_release<T0, T1>(arg0, v0, v3);
        refresh_drip_meta<T0, T1>(arg0, v0, 0x2::clock::timestamp_ms(arg2));
        let (v5, _) = drip_state<T0, T1>(arg0, v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_pumped(0x2::object::uid_to_inner(&arg0.id), v0, 0x2::balance::value<T1>(&v3), v5, v4);
        0x2::coin::from_balance<T1>(v2, arg3)
    }

    public(friend) fun all_custody_retired<T0>(arg0: &Vault<T0>) : bool {
        let v0 = 0;
        while (v0 < 0x2::vec_map::length<0x2::object::ID, Mark>(&arg0.custody_marks)) {
            let (_, v2) = 0x2::vec_map::get_entry_by_idx<0x2::object::ID, Mark>(&arg0.custody_marks, v0);
            if (!v2.retired) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun allow_strategy_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance(arg2);
        assert_admin<T0>(arg0, arg1);
        if (!0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_strategy_caps, &arg3)) {
            0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_strategy_caps, arg3);
        };
    }

    public(friend) fun apply_aux_mark<T0>(arg0: &mut Vault<T0>, arg1: 0x1::type_name::TypeName, arg2: u64, arg3: u64) : (u64, u64) {
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v0 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, Mark>(&mut arg0.aux_marks, &arg1);
        let v1 = v0.value_quote;
        v0.value_quote = arg2;
        v0.marked_at_ms = arg3;
        if (arg2 > 0) {
            v0.retired = false;
        };
        if (arg2 > v1) {
            arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, arg2 - v1);
        } else if (arg2 < v1) {
            let v2 = v1 - arg2;
            assert!(arg0.nav_quote_value >= v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::boost_nav_shortfall());
            arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.nav_quote_value, v2);
        };
        (v1, arg2)
    }

    public fun apply_buy_fee_to_window<T0>(arg0: &mut Vault<T0>, arg1: &VaultOperatorCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg2, arg3);
        assert_active_vault<T0>(arg0, arg2, arg3);
        assert_operator<T0>(arg0, arg1);
        let v0 = arg0.nav_quote_value;
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::apply_buy_fee(&mut arg0.buy_fee_window, arg4, arg5, v0, arg6);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_buy_fee(0x2::object::uid_to_inner(&arg0.id), 0x1::type_name::with_defining_ids<T0>(), arg4, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::window_period_used(&arg0.buy_fee_window), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::bps(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_buy_per_period_cap(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_config(arg2))));
    }

    public(friend) fun apply_custody_mark<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64) : (u64, u64) {
        assert!(0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0x2::vec_map::get_mut<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        let v1 = v0.value_quote;
        v0.value_quote = arg2;
        v0.marked_at_ms = arg3;
        if (arg2 > 0) {
            v0.retired = false;
        };
        if (arg2 > v1) {
            arg0.deployed_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.deployed_quote_value, arg2 - v1);
            arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, arg2 - v1);
        } else if (arg2 < v1) {
            let v2 = v1 - arg2;
            assert!(arg0.nav_quote_value >= v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::boost_nav_shortfall());
            arg0.deployed_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.deployed_quote_value, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(v2, arg0.deployed_quote_value));
            arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.nav_quote_value, v2);
        };
        (v1, arg2)
    }

    public fun assert_active_vault<T0>(arg0: &Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(!is_paused<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
    }

    fun assert_cap_in_list<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID, arg2: 0x2::object::ID) {
        assert!(arg2 == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::cap_vault_mismatch());
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_caps, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::cap_revoked());
    }

    public fun assert_closed_holder<T0>(arg0: &Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>) {
        let v0 = locked_mode<T0>(arg0);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase(v0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::phase_closed(), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::position_shares(v0, 0x2::object::id<0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedShareCap<T0>>(arg1)) > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_shares());
    }

    public(friend) fun assert_deployable<T0>(arg0: &Vault<T0>) {
        assert!(phase_allows_trading<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
    }

    public fun assert_deposit_cap<T0>(arg0: &Vault<T0>, arg1: &VaultDepositCap<T0>) {
        assert_cap_in_list<T0>(arg0, 0x2::object::id<VaultDepositCap<T0>>(arg1), arg1.vault_id);
    }

    fun assert_drips_current<T0>(arg0: &Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::vec_map::size<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta);
        if (v0 == 0) {
            return
        };
        let v1 = 0;
        while (v1 < v0) {
            let (_, v3) = 0x2::vec_map::get_entry_by_idx<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta, v1);
            if (v3.active) {
                assert!(0x2::clock::timestamp_ms(arg2) <= v3.last_pump_ms + 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_drip_lag_ms(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_stale());
            };
            v1 = v1 + 1;
        };
    }

    public fun assert_executor<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID, arg2: address) {
        let v0 = ExecutorPolicyKey{desk_id: arg1};
        assert!(0x2::dynamic_field::exists_<ExecutorPolicyKey>(&arg0.id, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::executor_policy_missing());
        assert!(0x2::vec_set::contains<address>(&0x2::dynamic_field::borrow<ExecutorPolicyKey, ExecutorPolicy>(&arg0.id, v0).executors, &arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::executor_not_allowed());
    }

    fun assert_force_mark_bound(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg1: u64, arg2: u64) {
        if (arg1 == 0) {
            return
        };
        let v0 = if (arg2 > arg1) {
            arg2 - arg1
        } else {
            arg1 - arg2
        };
        assert!((v0 as u128) * 10000 <= (arg1 as u128) * (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::oracle_force_mark_max_bps(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::oracle_config(arg0)) as u128), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::force_mark_bound());
    }

    public fun assert_marks_fresh<T0>(arg0: &Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &0x2::clock::Clock) {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::oracle_mark_max_age_ms(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::oracle_config(arg1));
        let v1 = 0x2::clock::timestamp_ms(arg2);
        let v2 = 0;
        while (v2 < 0x2::vec_map::length<0x1::type_name::TypeName, Mark>(&arg0.aux_marks)) {
            let (_, v4) = 0x2::vec_map::get_entry_by_idx<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, v2);
            let v5 = if (v4.max_age_ms > 0) {
                v4.max_age_ms
            } else {
                v0
            };
            assert!(v4.marked_at_ms + v5 >= v1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::marks_stale());
            v2 = v2 + 1;
        };
        v2 = 0;
        while (v2 < 0x2::vec_map::length<0x2::object::ID, Mark>(&arg0.custody_marks)) {
            let (_, v7) = 0x2::vec_map::get_entry_by_idx<0x2::object::ID, Mark>(&arg0.custody_marks, v2);
            if (v7.retired) {
                v2 = v2 + 1;
                continue
            };
            assert!(v7.marked_at_ms != 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::marks_stale());
            let v8 = if (v7.max_age_ms > 0) {
                v7.max_age_ms
            } else {
                v0
            };
            assert!(v7.marked_at_ms + v8 >= v1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::marks_stale());
            v2 = v2 + 1;
        };
    }

    fun assert_not_subscribed_this_tx<T0>(arg0: &VaultShare<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = LastSubscribeTxKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<LastSubscribeTxKey>(&arg0.id, v0)) {
            return
        };
        let v1 = LastSubscribeTxKey{dummy_field: false};
        assert!(0x2::dynamic_field::borrow<LastSubscribeTxKey, vector<u8>>(&arg0.id, v1) != 0x2::tx_context::digest(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::same_transaction_exit());
    }

    public fun assert_operator<T0>(arg0: &Vault<T0>, arg1: &VaultOperatorCap<T0>) {
        assert_cap_in_list<T0>(arg0, 0x2::object::id<VaultOperatorCap<T0>>(arg1), arg1.vault_id);
    }

    fun assert_prices_shares<T0>(arg0: &Vault<T0>) {
        assert!(!is_private<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::private_vault());
        assert!(!is_locked<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_vault());
    }

    public fun assert_private_depositor<T0>(arg0: &Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert!(private_mode<T0>(arg0).depositor == 0x2::tx_context::sender(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_depositor());
    }

    fun assert_repayable<T0>(arg0: &Vault<T0>) {
        assert!(!is_locked<T0>(arg0) || 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::repaying_open(locked_mode<T0>(arg0)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_phase());
    }

    fun assert_reward_allowed<T0, T1>(arg0: &Vault<T0>) {
        let v0 = reward_key<T1>();
        assert!(0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.reward_allowlist, &v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::reward_not_allowed());
    }

    public fun assert_solvent<T0>(arg0: &Vault<T0>) {
        let v0 = (0x2::balance::value<T0>(&arg0.quote) as u128);
        let v1 = 0;
        while (v1 < 0x2::vec_map::length<0x1::type_name::TypeName, Mark>(&arg0.aux_marks)) {
            let (_, v3) = 0x2::vec_map::get_entry_by_idx<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, v1);
            v0 = v0 + (v3.value_quote as u128);
            v1 = v1 + 1;
        };
        v1 = 0;
        while (v1 < 0x2::vec_map::length<0x2::object::ID, Mark>(&arg0.custody_marks)) {
            let (_, v5) = 0x2::vec_map::get_entry_by_idx<0x2::object::ID, Mark>(&arg0.custody_marks, v1);
            v0 = v0 + (v5.value_quote as u128);
            v1 = v1 + 1;
        };
        assert!((arg0.nav_quote_value as u128) <= v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_solvent());
    }

    public fun assert_trade_cap<T0>(arg0: &Vault<T0>, arg1: &VaultTradeCap<T0>) {
        assert_cap_in_list<T0>(arg0, 0x2::object::id<VaultTradeCap<T0>>(arg1), arg1.vault_id);
    }

    public fun assert_transfer_cap<T0>(arg0: &Vault<T0>, arg1: &ShareTransferCap<T0>) {
        assert_cap_in_list<T0>(arg0, 0x2::object::id<ShareTransferCap<T0>>(arg1), arg1.vault_id);
    }

    fun assert_venues_mutable<T0>(arg0: &Vault<T0>) {
        let v0 = is_locked<T0>(arg0) && arg0.setup_finalized;
        assert!(!v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::setup_already_finalized());
    }

    public(friend) fun assert_within_cap<T0>(arg0: &Vault<T0>, arg1: u64) {
        let v0 = deposit_cap<T0>(arg0);
        if (v0 == 0) {
            return
        };
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, arg1) <= v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_cap_exceeded());
    }

    public fun aux_balance<T0, T1>(arg0: &Vault<T0>) : u64 {
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        if (0x2::bag::contains_with_type<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&arg0.aux_balances, v0)) {
            0x2::balance::value<T1>(0x2::bag::borrow<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&arg0.aux_balances, v0))
        } else {
            0
        }
    }

    public(friend) fun bind_leg_venue<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: 0x1::type_name::TypeName) {
        let v0 = LegVenueKey{account: arg1};
        assert!(!0x2::dynamic_field::exists<LegVenueKey>(&arg0.id, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::venue_leg_exists());
        0x2::dynamic_field::add<LegVenueKey, 0x1::type_name::TypeName>(&mut arg0.id, v0, arg2);
    }

    public fun buy_fee_window<T0>(arg0: &Vault<T0>) : &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::BuyFeeWindow {
        &arg0.buy_fee_window
    }

    public fun cap_in_allowlist<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_caps, &arg1)
    }

    public fun claim_mgmt_fee_shares<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::ProtocolFeeCap, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : VaultShare<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_not_paused(arg1, arg3);
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_fee_cap(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_prices_shares<T0>(arg0);
        assert_drips_current<T0>(arg0, arg1, arg4);
        let v0 = arg0.fee_recipient_pending_shares;
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        arg0.fee_recipient_pending_shares = 0;
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::new_user_state();
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::deposit_shares(&mut arg0.rewards, &mut v1, v0);
        VaultShare<T0>{
            id                      : 0x2::object::new(arg5),
            vault_id                : 0x2::object::uid_to_inner(&arg0.id),
            owner                   : 0x2::tx_context::sender(arg5),
            shares                  : v0,
            user_reward_state       : v1,
            cost_basis_per_share_q6 : share_price_q6<T0>(arg0),
            entry_ms                : 0,
        }
    }

    public fun claim_reward<T0, T1>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: &mut VaultShare<T0>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        assert!(arg3.vault_id == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(arg3.owner == 0x2::tx_context::sender(arg4), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::share_owner_mismatch());
        0x2::coin::from_balance<T1>(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::claim<T1>(&mut arg0.rewards, &mut arg3.user_reward_state), arg4)
    }

    public fun collect_performance_fee<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::ProtocolFeeCap, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_not_paused(arg1, arg3);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_fee_cap(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.pending_performance_fee, 0x2::balance::value<T0>(&arg0.pending_performance_fee)), arg4)
    }

    public fun config_id<T0>(arg0: &Vault<T0>) : 0x2::object::ID {
        arg0.config_id
    }

    public fun create<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg1: u64, arg2: address, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (VaultAdminCap<T0>, VaultOperatorCap<T0>) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance_active(arg0, arg1);
        let (v0, v1, v2) = new_vault<T0>(arg0, arg3, arg4);
        0x2::transfer::share_object<Vault<T0>>(v0);
        (v1, v2)
    }

    public(friend) fun create_locked<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg1: 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedMode, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : (0x2::object::ID, VaultAdminCap<T0>, VaultOperatorCap<T0>) {
        let (v0, v1, v2) = new_vault<T0>(arg0, arg2, arg3);
        let v3 = v0;
        let v4 = LockedModeKey{dummy_field: false};
        0x2::dynamic_field::add<LockedModeKey, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedMode>(&mut v3.id, v4, arg1);
        0x2::transfer::share_object<Vault<T0>>(v3);
        (0x2::object::uid_to_inner(&v3.id), v1, v2)
    }

    public fun create_private<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::ProtocolAdminCap, arg2: u64, arg3: address, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (VaultAdminCap<T0>, VaultOperatorCap<T0>) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance_active(arg0, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_admin(arg0, arg1);
        assert!(arg3 != @0x0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_depositor());
        assert!(arg4 <= 5000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::private_fee());
        let (v0, v1, v2) = new_vault<T0>(arg0, arg5, arg6);
        let v3 = v0;
        let v4 = PrivateModeKey{dummy_field: false};
        let v5 = PrivateMode{
            depositor         : arg3,
            pending_depositor : 0x1::option::none<address>(),
            contributed       : 0,
            withdrawn         : 0,
            perf_fee_bps      : arg4,
        };
        0x2::dynamic_field::add<PrivateModeKey, PrivateMode>(&mut v3.id, v4, v5);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_vault_created(0x2::object::uid_to_inner(&v3.id), 0x1::type_name::with_defining_ids<T0>(), arg3, arg4);
        0x2::transfer::share_object<Vault<T0>>(v3);
        (v1, v2)
    }

    fun credit_release<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x1::type_name::TypeName, arg2: 0x2::balance::Balance<T1>) : bool {
        if (0x2::balance::value<T1>(&arg2) == 0) {
            0x2::balance::destroy_zero<T1>(arg2);
            return true
        };
        if (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::total_shares(&arg0.rewards) == 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::relock<T1>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&mut arg0.drips, arg1), arg2);
            return false
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::top_up<T1>(&mut arg0.rewards, arg2);
        true
    }

    public(friend) fun custody_add<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = 0x2::vec_map::get_mut<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        v0.value_quote = saturating_add(v0.value_quote, arg2);
        if (arg2 > 0) {
            v0.retired = false;
        };
    }

    public fun custody_is_retired<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : bool {
        assert!(0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        0x2::vec_map::get<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1).retired
    }

    public(friend) fun custody_release_for_defund<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: u64) : u64 {
        if (prices_shares<T0>(arg0)) {
            custody_sub<T0>(arg0, arg1, arg2);
            return arg2
        };
        let v0 = 0x2::vec_map::get_mut<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(v0.value_quote, arg2);
        v0.value_quote = v0.value_quote - v1;
        v1
    }

    public(friend) fun custody_sub<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = 0x2::vec_map::get_mut<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        assert!(v0.value_quote >= arg2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        v0.value_quote = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(v0.value_quote, arg2);
    }

    public fun custody_value<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : u64 {
        assert!(0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        0x2::vec_map::get<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1).value_quote
    }

    public fun deployed_quote_value<T0>(arg0: &Vault<T0>) : u64 {
        arg0.deployed_quote_value
    }

    public fun deposit<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : VaultShare<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert_active_vault<T0>(arg0, arg1, arg2);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::direct_deposit_enabled(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::direct_deposit_disabled());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_deposit_size(0x2::coin::value<T0>(&arg3), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_deposit_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)));
        do_deposit<T0>(arg0, arg1, arg3, false, arg4, arg5)
    }

    public fun deposit_cap<T0>(arg0: &Vault<T0>) : u64 {
        let v0 = DepositCapKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<DepositCapKey>(&arg0.id, v0)) {
            return 0
        };
        let v1 = DepositCapKey{dummy_field: false};
        *0x2::dynamic_field::borrow<DepositCapKey, u64>(&arg0.id, v1)
    }

    public fun deposit_into_share<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: &mut VaultShare<T0>, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_active_vault<T0>(arg0, arg1, arg2);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::direct_deposit_enabled(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::direct_deposit_disabled());
        assert!(arg3.vault_id == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(arg3.owner == 0x2::tx_context::sender(arg6), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::share_owner_mismatch());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_deposit_size(0x2::coin::value<T0>(&arg4), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_deposit_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)));
        do_deposit_into_share<T0>(arg0, arg1, arg3, arg4, false, arg5, arg6);
    }

    public fun deposit_into_share_with_cap<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &VaultDepositCap<T0>, arg3: u64, arg4: &mut VaultShare<T0>, arg5: 0x2::coin::Coin<T0>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert_active_vault<T0>(arg0, arg1, arg3);
        assert_deposit_cap<T0>(arg0, arg2);
        assert!(arg4.vault_id == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_deposit_size(0x2::coin::value<T0>(&arg5), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_deposit_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)));
        do_deposit_into_share<T0>(arg0, arg1, arg4, arg5, true, arg6, arg7);
    }

    public fun deposit_with_cap<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &VaultDepositCap<T0>, arg3: u64, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : VaultShare<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg3);
        assert_active_vault<T0>(arg0, arg1, arg3);
        assert_deposit_cap<T0>(arg0, arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_deposit_size(0x2::coin::value<T0>(&arg4), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_deposit_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)));
        do_deposit<T0>(arg0, arg1, arg4, true, arg5, arg6)
    }

    public fun disable_vault_dex<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: u8) {
        assert_admin<T0>(arg0, arg1);
        if (0x2::vec_set::contains<u8>(&arg0.allowed_dex, &arg2)) {
            0x2::vec_set::remove<u8>(&mut arg0.allowed_dex, &arg2);
        };
    }

    public fun disallow_strategy_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: 0x2::object::ID) {
        assert_admin<T0>(arg0, arg1);
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_strategy_caps, &arg2)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.allowed_strategy_caps, &arg2);
        };
    }

    fun do_deposit<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: 0x2::coin::Coin<T0>, arg3: bool, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : VaultShare<T0> {
        assert_prices_shares<T0>(arg0);
        assert_marks_fresh<T0>(arg0, arg1, arg4);
        assert_drips_current<T0>(arg0, arg1, arg4);
        let v0 = 0x2::coin::value<T0>(&arg2);
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert_within_cap<T0>(arg0, v0);
        accrue_mgmt_fee_internal<T0>(arg0, arg1, arg4);
        let v1 = arg0.nav_quote_value;
        let v2 = if (arg0.total_shares == 0) {
            assert!(v0 >= 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_min_bootstrap_quote(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bootstrap_too_small());
            assert!(v0 >= 1000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bootstrap_too_small());
            v0
        } else {
            assert!(v1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bad_share_amount());
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div(v0, arg0.total_shares, v1)
        };
        assert!(v2 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bad_share_amount());
        let v3 = if (arg0.total_shares == 0) {
            1000000
        } else {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div_ceil(v0, 1000000, v2)
        };
        0x2::balance::join<T0>(&mut arg0.quote, 0x2::coin::into_balance<T0>(arg2));
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, v0);
        let v4 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::new_user_state();
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::deposit_shares(&mut arg0.rewards, &mut v4, v2);
        let v5 = VaultShare<T0>{
            id                      : 0x2::object::new(arg5),
            vault_id                : 0x2::object::uid_to_inner(&arg0.id),
            owner                   : 0x2::tx_context::sender(arg5),
            shares                  : v2,
            user_reward_state       : v4,
            cost_basis_per_share_q6 : v3,
            entry_ms                : 0x2::clock::timestamp_ms(arg4),
        };
        let v6 = &mut v5;
        stamp_subscription<T0>(v6, arg5);
        arg0.total_shares = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.total_shares, v2);
        assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_deposit(0x2::object::uid_to_inner(&arg0.id), 0x2::tx_context::sender(arg5), 0x1::type_name::with_defining_ids<T0>(), v0, v2, arg3);
        v5
    }

    fun do_deposit_into_share<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &mut VaultShare<T0>, arg3: 0x2::coin::Coin<T0>, arg4: bool, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_prices_shares<T0>(arg0);
        assert_marks_fresh<T0>(arg0, arg1, arg5);
        assert_drips_current<T0>(arg0, arg1, arg5);
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert_within_cap<T0>(arg0, v0);
        accrue_mgmt_fee_internal<T0>(arg0, arg1, arg5);
        let v1 = arg0.nav_quote_value;
        assert!(arg0.total_shares > 0 && v1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bad_share_amount());
        let v2 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div(v0, arg0.total_shares, v1);
        assert!(v2 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bad_share_amount());
        0x2::balance::join<T0>(&mut arg0.quote, 0x2::coin::into_balance<T0>(arg3));
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::deposit_shares(&mut arg0.rewards, &mut arg2.user_reward_state, v2);
        arg2.entry_ms = weighted_entry_ms(arg2.shares, arg2.entry_ms, v2, 0x2::clock::timestamp_ms(arg5));
        arg2.shares = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg2.shares, v2);
        arg2.cost_basis_per_share_q6 = weighted_cost_basis(arg2.shares, arg2.cost_basis_per_share_q6, v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div_ceil(v0, 1000000, v2));
        stamp_subscription<T0>(arg2, arg6);
        arg0.total_shares = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.total_shares, v2);
        assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_deposit(0x2::object::uid_to_inner(&arg0.id), 0x2::tx_context::sender(arg6), 0x1::type_name::with_defining_ids<T0>(), v0, v2, arg4);
    }

    public(friend) fun donate_aux_credit<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: u64, arg4: address) {
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        assert!(arg0.total_shares > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::no_shares_outstanding());
        let v0 = 0x2::balance::value<T1>(&arg1);
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert!(arg2 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        strategy_put_aux<T0, T1>(arg0, arg1, arg2, arg3);
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, arg2);
        assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_nav_donated(0x2::object::uid_to_inner(&arg0.id), 0x1::type_name::with_defining_ids<T1>(), v0, arg2, arg4, arg0.nav_quote_value);
    }

    public fun donate_reward<T0, T1>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::coin::Coin<T1>, arg4: &0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        assert_reward_allowed<T0, T1>(arg0);
        let v0 = 0x2::coin::value<T1>(&arg3);
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::total_shares(&arg0.rewards);
        assert!(v1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::no_shares_outstanding());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::top_up<T1>(&mut arg0.rewards, 0x2::coin::into_balance<T1>(arg3));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_reward_donated(0x2::object::uid_to_inner(&arg0.id), reward_key<T1>(), v0, 0x2::tx_context::sender(arg4), v1);
    }

    public fun donate_to_drip<T0, T1>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::coin::Coin<T1>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        assert_reward_allowed<T0, T1>(arg0);
        fund_drip_internal<T0, T1>(arg0, arg3, arg4, 0x2::tx_context::sender(arg5));
    }

    public fun donate_to_nav<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert!(arg0.total_shares > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::no_shares_outstanding());
        0x2::balance::join<T0>(&mut arg0.quote, 0x2::coin::into_balance<T0>(arg3));
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, v0);
        assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_nav_donated(0x2::object::uid_to_inner(&arg0.id), 0x1::type_name::with_defining_ids<T0>(), v0, v0, 0x2::tx_context::sender(arg4), arg0.nav_quote_value);
    }

    public fun drip_count<T0>(arg0: &Vault<T0>) : u64 {
        0x2::vec_map::size<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta)
    }

    public fun drip_is_active<T0, T1>(arg0: &Vault<T0>) : bool {
        let v0 = reward_key<T1>();
        if (!0x2::vec_map::contains<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta, &v0)) {
            return false
        };
        0x2::vec_map::get<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta, &v0).active
    }

    public fun drip_last_pump_ms<T0, T1>(arg0: &Vault<T0>) : u64 {
        let v0 = reward_key<T1>();
        assert!(0x2::vec_map::contains<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta, &v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        0x2::vec_map::get<0x1::type_name::TypeName, DripMeta>(&arg0.drip_meta, &v0).last_pump_ms
    }

    public fun drip_locked<T0, T1>(arg0: &Vault<T0>) : u64 {
        let v0 = reward_key<T1>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::locked_balance<T1>(0x2::bag::borrow<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&arg0.drips, v0))
    }

    public fun drip_rate<T0, T1>(arg0: &Vault<T0>) : u64 {
        let v0 = reward_key<T1>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::rate_per_second<T1>(0x2::bag::borrow<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&arg0.drips, v0))
    }

    fun drip_state<T0, T1>(arg0: &Vault<T0>, arg1: 0x1::type_name::TypeName) : (u64, u64) {
        let v0 = 0x2::bag::borrow<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&arg0.drips, arg1);
        (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::locked_balance<T1>(v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::rate_per_second<T1>(v0))
    }

    public fun enable_vault_dex<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u8) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance(arg2);
        assert_admin<T0>(arg0, arg1);
        assert_venues_mutable<T0>(arg0);
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::is_dex_allowed(arg2, arg3), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::dex_not_allowed());
        if (!0x2::vec_set::contains<u8>(&arg0.allowed_dex, &arg3)) {
            0x2::vec_set::insert<u8>(&mut arg0.allowed_dex, arg3);
        };
    }

    public fun executor_generation<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : u64 {
        let v0 = ExecutorPolicyKey{desk_id: arg1};
        0x2::dynamic_field::borrow<ExecutorPolicyKey, ExecutorPolicy>(&arg0.id, v0).generation
    }

    public fun fee_recipient_pending_shares<T0>(arg0: &Vault<T0>) : u64 {
        arg0.fee_recipient_pending_shares
    }

    public fun finalize_vault_setup<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>) {
        assert_admin<T0>(arg0, arg1);
        assert!(!arg0.setup_finalized, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::setup_already_finalized());
        arg0.setup_finalized = true;
    }

    fun fund_drip_internal<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x2::coin::Coin<T1>, arg2: &0x2::clock::Clock, arg3: address) {
        let v0 = reward_key<T1>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        let v1 = 0x2::coin::value<T1>(&arg1);
        assert!(v1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        let v2 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::top_up<T1>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&mut arg0.drips, v0), 0x2::coin::into_balance<T1>(arg1), arg2);
        let v3 = 0x2::balance::value<T1>(&v2);
        let v4 = credit_release<T0, T1>(arg0, v0, v2);
        refresh_drip_meta<T0, T1>(arg0, v0, 0x2::clock::timestamp_ms(arg2));
        let (v5, v6) = drip_state<T0, T1>(arg0, v0);
        if (v3 > 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_pumped(0x2::object::uid_to_inner(&arg0.id), v0, v3, v5, v4);
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_funded(0x2::object::uid_to_inner(&arg0.id), v0, v1, arg3, v5, v6);
    }

    public fun has_aux_mark<T0, T1>(arg0: &Vault<T0>) : bool {
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        0x2::vec_map::contains<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, &v0)
    }

    public fun has_custody<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : bool {
        0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1)
    }

    public fun has_drip<T0, T1>(arg0: &Vault<T0>) : bool {
        0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, reward_key<T1>())
    }

    public fun hwm_per_share<T0>(arg0: &Vault<T0>) : u64 {
        arg0.hwm_per_share_q6
    }

    public fun initialize_executor_policy<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: 0x2::object::ID) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_governance(arg2);
        assert_admin<T0>(arg0, arg1);
        let v0 = ExecutorPolicyKey{desk_id: arg3};
        assert!(!0x2::dynamic_field::exists_<ExecutorPolicyKey>(&arg0.id, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::cap_already_in_list());
        let v1 = ExecutorPolicy{
            generation : 0,
            executors  : 0x2::vec_set::empty<address>(),
        };
        0x2::dynamic_field::add<ExecutorPolicyKey, ExecutorPolicy>(&mut arg0.id, v0, v1);
    }

    public(friend) fun invalidate_custody_mark<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID) {
        assert!(0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0x2::vec_map::get_mut<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        v0.marked_at_ms = 18446744073709551615;
        v0.retired = false;
    }

    public fun is_executor<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID, arg2: address) : bool {
        let v0 = ExecutorPolicyKey{desk_id: arg1};
        if (!0x2::dynamic_field::exists_<ExecutorPolicyKey>(&arg0.id, v0)) {
            return false
        };
        0x2::vec_set::contains<address>(&0x2::dynamic_field::borrow<ExecutorPolicyKey, ExecutorPolicy>(&arg0.id, v0).executors, &arg2)
    }

    public fun is_locked<T0>(arg0: &Vault<T0>) : bool {
        let v0 = LockedModeKey{dummy_field: false};
        0x2::dynamic_field::exists<LockedModeKey>(&arg0.id, v0)
    }

    public fun is_paused<T0>(arg0: &Vault<T0>) : bool {
        arg0.paused || !phase_allows_trading<T0>(arg0)
    }

    public fun is_pool_allowed<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_pools, &arg1)
    }

    public fun is_private<T0>(arg0: &Vault<T0>) : bool {
        let v0 = PrivateModeKey{dummy_field: false};
        0x2::dynamic_field::exists<PrivateModeKey>(&arg0.id, v0)
    }

    public fun is_reward_allowed<T0, T1>(arg0: &Vault<T0>) : bool {
        let v0 = reward_key<T1>();
        0x2::vec_set::contains<0x1::type_name::TypeName>(&arg0.reward_allowlist, &v0)
    }

    public fun is_strategy_cap_allowed<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_strategy_caps, &arg1)
    }

    public fun leg_venue<T0>(arg0: &Vault<T0>, arg1: 0x2::object::ID) : 0x1::option::Option<0x1::type_name::TypeName> {
        let v0 = LegVenueKey{account: arg1};
        if (0x2::dynamic_field::exists<LegVenueKey>(&arg0.id, v0)) {
            0x1::option::some<0x1::type_name::TypeName>(*0x2::dynamic_field::borrow<LegVenueKey, 0x1::type_name::TypeName>(&arg0.id, v0))
        } else {
            0x1::option::none<0x1::type_name::TypeName>()
        }
    }

    public fun locked_mode<T0>(arg0: &Vault<T0>) : &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedMode {
        assert!(is_locked<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_locked_vault());
        let v0 = LockedModeKey{dummy_field: false};
        0x2::dynamic_field::borrow<LockedModeKey, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedMode>(&arg0.id, v0)
    }

    public(friend) fun locked_mode_mut<T0>(arg0: &mut Vault<T0>) : &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedMode {
        assert!(is_locked<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_locked_vault());
        let v0 = LockedModeKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<LockedModeKey, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::LockedMode>(&mut arg0.id, v0)
    }

    public fun lower_private_fee<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::ProtocolFeeCap, arg3: u64) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_fee_cap(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = private_mode_mut<T0>(arg0);
        assert!(arg3 <= v0.perf_fee_bps, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::private_fee());
        v0.perf_fee_bps = arg3;
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_fee_lowered(0x2::object::uid_to_inner(&arg0.id), v0.perf_fee_bps, arg3);
    }

    public fun max_private_fee_bps() : u64 {
        5000
    }

    public fun min_bootstrap_quote() : u64 {
        1000
    }

    public fun mint_deposit_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &mut 0x2::tx_context::TxContext) : VaultDepositCap<T0> {
        assert_admin<T0>(arg0, arg1);
        let v0 = VaultDepositCap<T0>{
            id       : 0x2::object::new(arg2),
            vault_id : 0x2::object::uid_to_inner(&arg0.id),
        };
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_caps, 0x2::object::id<VaultDepositCap<T0>>(&v0));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_minted(0x2::object::uid_to_inner(&arg0.id), 0x2::object::id<VaultDepositCap<T0>>(&v0), (12 as u64));
        v0
    }

    public fun mint_operator_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &mut 0x2::tx_context::TxContext) : VaultOperatorCap<T0> {
        assert_admin<T0>(arg0, arg1);
        let v0 = VaultOperatorCap<T0>{
            id       : 0x2::object::new(arg2),
            vault_id : 0x2::object::uid_to_inner(&arg0.id),
        };
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_caps, 0x2::object::id<VaultOperatorCap<T0>>(&v0));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_minted(0x2::object::uid_to_inner(&arg0.id), 0x2::object::id<VaultOperatorCap<T0>>(&v0), (11 as u64));
        v0
    }

    public fun mint_trade_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &mut 0x2::tx_context::TxContext) : VaultTradeCap<T0> {
        assert_admin<T0>(arg0, arg1);
        let v0 = VaultTradeCap<T0>{
            id       : 0x2::object::new(arg2),
            vault_id : 0x2::object::uid_to_inner(&arg0.id),
        };
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_caps, 0x2::object::id<VaultTradeCap<T0>>(&v0));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_minted(0x2::object::uid_to_inner(&arg0.id), 0x2::object::id<VaultTradeCap<T0>>(&v0), (13 as u64));
        v0
    }

    public fun mint_transfer_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: &mut 0x2::tx_context::TxContext) : ShareTransferCap<T0> {
        assert_admin<T0>(arg0, arg1);
        let v0 = ShareTransferCap<T0>{
            id       : 0x2::object::new(arg2),
            vault_id : 0x2::object::uid_to_inner(&arg0.id),
        };
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.allowed_caps, 0x2::object::id<ShareTransferCap<T0>>(&v0));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_minted(0x2::object::uid_to_inner(&arg0.id), 0x2::object::id<ShareTransferCap<T0>>(&v0), (14 as u64));
        v0
    }

    public fun nav_quote_value<T0>(arg0: &Vault<T0>) : u64 {
        arg0.nav_quote_value
    }

    fun new_vault<T0>(arg0: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) : (Vault<T0>, VaultAdminCap<T0>, VaultOperatorCap<T0>) {
        let v0 = 0x2::object::new(arg2);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = VaultAdminCap<T0>{
            id       : 0x2::object::new(arg2),
            vault_id : v1,
        };
        let v3 = VaultOperatorCap<T0>{
            id       : 0x2::object::new(arg2),
            vault_id : v1,
        };
        let v4 = 0x2::vec_set::empty<0x2::object::ID>();
        0x2::vec_set::insert<0x2::object::ID>(&mut v4, 0x2::object::id<VaultAdminCap<T0>>(&v2));
        0x2::vec_set::insert<0x2::object::ID>(&mut v4, 0x2::object::id<VaultOperatorCap<T0>>(&v3));
        let v5 = 0x2::vec_set::empty<u8>();
        0x2::vec_set::insert<u8>(&mut v5, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_deepbook());
        let v6 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_config(arg0);
        let v7 = 0x2::clock::timestamp_ms(arg1);
        let v8 = Vault<T0>{
            id                           : v0,
            config_id                    : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg0),
            owner                        : 0x2::tx_context::sender(arg2),
            allowed_caps                 : v4,
            quote                        : 0x2::balance::zero<T0>(),
            nav_quote_value              : 0,
            deployed_quote_value         : 0,
            aux_balances                 : 0x2::bag::new(arg2),
            pending_performance_fee      : 0x2::balance::zero<T0>(),
            total_shares                 : 0,
            fee_recipient_pending_shares : 0,
            rewards                      : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::new(arg2),
            hwm_per_share_q6             : 0,
            last_mgmt_fee_ts_sec         : v7 / 1000,
            buy_fee_window               : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::new_buy_fee_window(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_buy_period_ms(v6), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_buy_per_period_cap(v6), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_buy_per_trade_cap(v6), v7),
            allowed_dex                  : v5,
            allowed_pools                : 0x2::vec_set::empty<0x2::object::ID>(),
            resell_royalty_bps           : 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_resell_royalty_bps(v6),
            allowed_strategy_caps        : 0x2::vec_set::empty<0x2::object::ID>(),
            aux_marks                    : 0x2::vec_map::empty<0x1::type_name::TypeName, Mark>(),
            custody_marks                : 0x2::vec_map::empty<0x2::object::ID, Mark>(),
            reward_allowlist             : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            drips                        : 0x2::bag::new(arg2),
            drip_meta                    : 0x2::vec_map::empty<0x1::type_name::TypeName, DripMeta>(),
            setup_finalized              : false,
            paused                       : false,
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_vault_created(v1, 0x1::type_name::with_defining_ids<T0>(), 0x2::tx_context::sender(arg2));
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_minted(v1, 0x2::object::id<VaultAdminCap<T0>>(&v2), 0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_minted(v1, 0x2::object::id<VaultOperatorCap<T0>>(&v3), 0);
        (v8, v2, v3)
    }

    public fun owner<T0>(arg0: &Vault<T0>) : address {
        arg0.owner
    }

    public fun pause_flag<T0>(arg0: &Vault<T0>) : bool {
        arg0.paused
    }

    public fun pending_performance_fee_value<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.pending_performance_fee)
    }

    fun phase_allows_trading<T0>(arg0: &Vault<T0>) : bool {
        !is_locked<T0>(arg0) || 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::locked::trading_open(locked_mode<T0>(arg0))
    }

    public fun prices_shares<T0>(arg0: &Vault<T0>) : bool {
        !is_private<T0>(arg0) && !is_locked<T0>(arg0)
    }

    public fun private_deposit<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::direct_deposit_enabled(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::direct_deposit_disabled());
        assert_private_depositor<T0>(arg0, arg4);
        let v0 = 0x2::coin::value<T0>(&arg3);
        assert!(v0 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_deposit_size(v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_deposit_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)));
        assert_within_cap<T0>(arg0, v0);
        0x2::balance::join<T0>(&mut arg0.quote, 0x2::coin::into_balance<T0>(arg3));
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, v0);
        let v1 = private_mode_mut<T0>(arg0);
        v1.contributed = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(v1.contributed, v0);
        assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_deposit(0x2::object::uid_to_inner(&arg0.id), 0x2::tx_context::sender(arg4), v0, v1.contributed, arg0.nav_quote_value);
    }

    public fun private_depositor<T0>(arg0: &Vault<T0>) : address {
        private_mode<T0>(arg0).depositor
    }

    public fun private_fee_bps<T0>(arg0: &Vault<T0>) : u64 {
        private_mode<T0>(arg0).perf_fee_bps
    }

    public fun private_flows<T0>(arg0: &Vault<T0>) : (u64, u64) {
        let v0 = private_mode<T0>(arg0);
        (v0.contributed, v0.withdrawn)
    }

    public fun private_gain_fee(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::realized_gain_fee(arg0, arg1, arg2, arg3)
    }

    fun private_mode<T0>(arg0: &Vault<T0>) : &PrivateMode {
        assert!(is_private<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_private_vault());
        let v0 = PrivateModeKey{dummy_field: false};
        0x2::dynamic_field::borrow<PrivateModeKey, PrivateMode>(&arg0.id, v0)
    }

    fun private_mode_mut<T0>(arg0: &mut Vault<T0>) : &mut PrivateMode {
        assert!(is_private<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::not_private_vault());
        let v0 = PrivateModeKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<PrivateModeKey, PrivateMode>(&mut arg0.id, v0)
    }

    public fun private_pause<T0>(arg0: &mut Vault<T0>, arg1: &0x2::tx_context::TxContext) {
        assert_private_depositor<T0>(arg0, arg1);
        arg0.paused = true;
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_vault_paused(0x2::object::uid_to_inner(&arg0.id), 0x2::tx_context::sender(arg1));
    }

    public fun private_pending_depositor<T0>(arg0: &Vault<T0>) : 0x1::option::Option<address> {
        private_mode<T0>(arg0).pending_depositor
    }

    public fun private_withdraw<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_not_paused(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_private_depositor<T0>(arg0, arg4);
        assert!(arg3 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert!(0x2::balance::value<T0>(&arg0.quote) >= arg3, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v0 = private_mode_mut<T0>(arg0);
        let v1 = private_gain_fee(v0.contributed, v0.withdrawn, arg3, v0.perf_fee_bps);
        v0.withdrawn = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(v0.withdrawn, arg3);
        arg0.nav_quote_value = saturating_sub(arg0.nav_quote_value, arg3);
        if (v1 > 0) {
            0x2::balance::join<T0>(&mut arg0.pending_performance_fee, 0x2::balance::split<T0>(&mut arg0.quote, v1));
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_performance_fee(0x2::object::uid_to_inner(&arg0.id), 0x1::type_name::with_defining_ids<T0>(), v1);
        };
        assert_solvent<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_withdraw(0x2::object::uid_to_inner(&arg0.id), 0x2::tx_context::sender(arg4), arg3, v1, v0.withdrawn, arg0.nav_quote_value);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.quote, arg3 - v1), arg4)
    }

    public fun propose_private_depositor<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: address, arg4: &0x2::tx_context::TxContext) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_version(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert_private_depositor<T0>(arg0, arg4);
        let v0 = 0x2::tx_context::sender(arg4);
        let v1 = if (arg3 == v0) {
            0x1::option::none<address>()
        } else {
            0x1::option::some<address>(arg3)
        };
        let v2 = private_mode_mut<T0>(arg0);
        v2.pending_depositor = v1;
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_private_depositor_proposed(0x2::object::uid_to_inner(&arg0.id), v0, v1);
    }

    public fun pump_drip<T0, T1>(arg0: &mut Vault<T0>, arg1: &0x2::clock::Clock) {
        let v0 = reward_key<T1>();
        assert!(0x2::bag::contains<0x1::type_name::TypeName>(&arg0.drips, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::drip_missing());
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::drip<T1>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&mut arg0.drips, v0), arg1);
        let v2 = credit_release<T0, T1>(arg0, v0, v1);
        refresh_drip_meta<T0, T1>(arg0, v0, 0x2::clock::timestamp_ms(arg1));
        let (v3, _) = drip_state<T0, T1>(arg0, v0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_drip_pumped(0x2::object::uid_to_inner(&arg0.id), v0, 0x2::balance::value<T1>(&v1), v3, v2);
    }

    public(friend) fun put_aux<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T1>) {
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        if (0x2::bag::contains_with_type<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&arg0.aux_balances, v0)) {
            0x2::balance::join<T1>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut arg0.aux_balances, v0), arg1);
        } else {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut arg0.aux_balances, v0, arg1);
        };
    }

    public(friend) fun put_deployed_quote<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(v0, arg0.deployed_quote_value);
        let v2 = v0 - v1;
        arg0.deployed_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.deployed_quote_value, v1);
        if (v2 > 0) {
            arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, v2);
        };
        0x2::balance::join<T0>(&mut arg0.quote, arg1);
    }

    public(friend) fun put_quote<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(&mut arg0.quote, arg1);
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0.nav_quote_value, 0x2::balance::value<T0>(&arg1));
    }

    public fun quote_balance<T0>(arg0: &Vault<T0>) : u64 {
        0x2::balance::value<T0>(&arg0.quote)
    }

    fun refresh_drip_meta<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x1::type_name::TypeName, arg2: u64) {
        let v0 = 0x2::bag::borrow<0x1::type_name::TypeName, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::Drip<T1>>(&arg0.drips, arg1);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::rate_per_second<T1>(v0) > 0 && 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::drip::locked_balance<T1>(v0) > 0;
        let v2 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, DripMeta>(&mut arg0.drip_meta, &arg1);
        v2.last_pump_ms = arg2;
        v2.active = v1;
    }

    public(friend) fun register_custody<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64) {
        assert_venues_mutable<T0>(arg0);
        if (!0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1)) {
            let v0 = Mark{
                value_quote  : 0,
                marked_at_ms : arg2,
                retired      : false,
                max_age_ms   : arg3,
            };
            0x2::vec_map::insert<0x2::object::ID, Mark>(&mut arg0.custody_marks, arg1, v0);
        };
    }

    public(friend) fun release_aux<T0, T1>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T1> {
        let (v0, v1) = take_aux_inner<T0, T1>(arg0, arg1);
        arg0.nav_quote_value = saturating_sub(arg0.nav_quote_value, v1);
        v0
    }

    public(friend) fun release_quote<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert!(0x2::balance::value<T0>(&arg0.quote) >= arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        arg0.nav_quote_value = saturating_sub(arg0.nav_quote_value, arg1);
        0x2::balance::split<T0>(&mut arg0.quote, arg1)
    }

    public fun remove_allowed_pool<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: 0x2::object::ID) {
        assert_admin<T0>(arg0, arg1);
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_pools, &arg2)) {
            0x2::vec_set::remove<0x2::object::ID>(&mut arg0.allowed_pools, &arg2);
        };
    }

    public fun remove_executor<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: 0x2::object::ID, arg3: address) {
        assert_admin<T0>(arg0, arg1);
        let v0 = ExecutorPolicyKey{desk_id: arg2};
        let v1 = 0x2::dynamic_field::borrow_mut<ExecutorPolicyKey, ExecutorPolicy>(&mut arg0.id, v0);
        if (0x2::vec_set::contains<address>(&v1.executors, &arg3)) {
            0x2::vec_set::remove<address>(&mut v1.executors, &arg3);
        };
        v1.generation = v1.generation + 1;
    }

    public fun resell_royalty_bps<T0>(arg0: &Vault<T0>) : u64 {
        arg0.resell_royalty_bps
    }

    public fun resell_share<T0>(arg0: &mut Vault<T0>, arg1: &ShareTransferCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: VaultShare<T0>, arg5: 0x2::coin::Coin<T0>, arg6: u64, arg7: address, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg2, arg3);
        assert_active_vault<T0>(arg0, arg2, arg3);
        assert_transfer_cap<T0>(arg0, arg1);
        assert!(arg4.vault_id == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(0x2::coin::value<T0>(&arg5) >= arg6, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::bps(arg6, arg0.resell_royalty_bps);
        if (v0 > 0) {
            0x2::balance::join<T0>(&mut arg0.pending_performance_fee, 0x2::coin::into_balance<T0>(0x2::coin::split<T0>(&mut arg5, v0, arg8)));
        };
        arg4.owner = arg7;
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_transferred(0x2::object::uid_to_inner(&arg0.id), 0x2::object::uid_to_inner(&arg4.id), arg4.owner, arg7, v0);
        0x2::transfer::public_transfer<VaultShare<T0>>(arg4, arg7);
        arg5
    }

    public(friend) fun retire_custody<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID, arg2: u64) {
        assert!(0x2::vec_map::contains<0x2::object::ID, Mark>(&arg0.custody_marks, &arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        let v0 = 0x2::vec_map::get_mut<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        assert!(v0.value_quote == 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::custody_not_empty());
        v0.retired = true;
        v0.marked_at_ms = arg2;
    }

    public fun revoke_cap<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: 0x2::object::ID) {
        assert_admin<T0>(arg0, arg1);
        assert!(0x2::object::id<VaultAdminCap<T0>>(arg1) != arg2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::cap_already_in_list());
        assert!(0x2::vec_set::contains<0x2::object::ID>(&arg0.allowed_caps, &arg2), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::cap_not_in_allowlist());
        0x2::vec_set::remove<0x2::object::ID>(&mut arg0.allowed_caps, &arg2);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_cap_revoked(0x2::object::uid_to_inner(&arg0.id), arg2);
    }

    public fun reward_allowlist_size<T0>(arg0: &Vault<T0>) : u64 {
        0x2::vec_set::size<0x1::type_name::TypeName>(&arg0.reward_allowlist)
    }

    fun reward_key<T0>() : 0x1::type_name::TypeName {
        0x1::type_name::with_defining_ids<T0>()
    }

    fun saturating_add(arg0: u64, arg1: u64) : u64 {
        let v0 = 18446744073709551615;
        if (arg0 > v0 - arg1) {
            v0
        } else {
            arg0 + arg1
        }
    }

    fun saturating_sub(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    public fun set_paused<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: bool) {
        assert_admin<T0>(arg0, arg1);
        arg0.paused = arg2;
    }

    public fun set_resell_royalty_bps<T0>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: u64) {
        assert_admin<T0>(arg0, arg1);
        assert!(arg2 <= 10000, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::bad_fee_bps());
        arg0.resell_royalty_bps = arg2;
    }

    public fun setup_finalized<T0>(arg0: &Vault<T0>) : bool {
        arg0.setup_finalized
    }

    public fun share_amount<T0>(arg0: &VaultShare<T0>) : u64 {
        arg0.shares
    }

    public fun share_cost_basis<T0>(arg0: &VaultShare<T0>) : u64 {
        arg0.cost_basis_per_share_q6
    }

    public fun share_id<T0>(arg0: &VaultShare<T0>) : 0x2::object::ID {
        0x2::object::uid_to_inner(&arg0.id)
    }

    public fun share_owner<T0>(arg0: &VaultShare<T0>) : address {
        arg0.owner
    }

    public fun share_pending_reward<T0, T1>(arg0: &VaultShare<T0>, arg1: &Vault<T0>) : u64 {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::pending_reward<T1>(&arg1.rewards, &arg0.user_reward_state)
    }

    public fun share_price_q6<T0>(arg0: &Vault<T0>) : u64 {
        if (arg0.total_shares == 0) {
            return 1000000
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div(arg0.nav_quote_value, 1000000, arg0.total_shares)
    }

    public fun share_price_scale() : u64 {
        1000000
    }

    public fun share_vault_id<T0>(arg0: &VaultShare<T0>) : 0x2::object::ID {
        arg0.vault_id
    }

    fun stamp_subscription<T0>(arg0: &mut VaultShare<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = LastSubscribeTxKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<LastSubscribeTxKey>(&arg0.id, v0)) {
            let v1 = LastSubscribeTxKey{dummy_field: false};
            0x2::dynamic_field::remove<LastSubscribeTxKey, vector<u8>>(&mut arg0.id, v1);
        };
        let v2 = LastSubscribeTxKey{dummy_field: false};
        0x2::dynamic_field::add<LastSubscribeTxKey, vector<u8>>(&mut arg0.id, v2, *0x2::tx_context::digest(arg1));
    }

    public(friend) fun strategy_put_aux<T0, T1>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T1>, arg2: u64, arg3: u64) {
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        if (0x2::vec_map::contains<0x1::type_name::TypeName, Mark>(&arg0.aux_marks, &v0)) {
            let v1 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, Mark>(&mut arg0.aux_marks, &v0);
            v1.value_quote = saturating_add(v1.value_quote, arg2);
        } else {
            let v2 = Mark{
                value_quote  : arg2,
                marked_at_ms : arg3,
                retired      : false,
                max_age_ms   : 0,
            };
            0x2::vec_map::insert<0x1::type_name::TypeName, Mark>(&mut arg0.aux_marks, v0, v2);
        };
        put_aux<T0, T1>(arg0, arg1);
    }

    public(friend) fun strategy_put_quote<T0>(arg0: &mut Vault<T0>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(&mut arg0.quote, arg1);
    }

    public(friend) fun strategy_settle_principal<T0>(arg0: &mut Vault<T0>, arg1: u64, arg2: u64) {
        arg0.deployed_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.deployed_quote_value, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(arg1, arg0.deployed_quote_value));
        if (arg2 > arg1) {
            arg0.nav_quote_value = saturating_add(arg0.nav_quote_value, arg2 - arg1);
        } else if (arg2 < arg1) {
            let v0 = arg1 - arg2;
            assert!(arg0.nav_quote_value >= v0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::boost_nav_shortfall());
            arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.nav_quote_value, v0);
        };
    }

    public(friend) fun strategy_take_aux<T0, T1>(arg0: &mut Vault<T0>, arg1: u64) : (0x2::balance::Balance<T1>, u64) {
        assert_deployable<T0>(arg0);
        let (v0, v1) = take_aux_inner<T0, T1>(arg0, arg1);
        arg0.deployed_quote_value = saturating_add(arg0.deployed_quote_value, v1);
        (v0, v1)
    }

    public(friend) fun strategy_take_aux_to_repay<T0, T1>(arg0: &mut Vault<T0>, arg1: u64) : (0x2::balance::Balance<T1>, u64) {
        assert_repayable<T0>(arg0);
        let (v0, v1) = take_aux_inner<T0, T1>(arg0, arg1);
        arg0.deployed_quote_value = saturating_add(arg0.deployed_quote_value, v1);
        (v0, v1)
    }

    public(friend) fun strategy_take_quote<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert_deployable<T0>(arg0);
        take_quote_inner<T0>(arg0, arg1)
    }

    public(friend) fun strategy_take_quote_to_repay<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert_repayable<T0>(arg0);
        take_quote_inner<T0>(arg0, arg1)
    }

    public(friend) fun strike_custody<T0>(arg0: &mut Vault<T0>, arg1: 0x2::object::ID) : u64 {
        let (_, v1) = 0x2::vec_map::remove<0x2::object::ID, Mark>(&mut arg0.custody_marks, &arg1);
        let v2 = v1;
        v2.value_quote
    }

    fun take_aux_inner<T0, T1>(arg0: &mut Vault<T0>, arg1: u64) : (0x2::balance::Balance<T1>, u64) {
        assert!(arg1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(0x2::bag::contains_with_type<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&arg0.aux_balances, v0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v1 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut arg0.aux_balances, v0);
        let v2 = 0x2::balance::value<T1>(v1);
        assert!(v2 >= arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        let v3 = 0x2::balance::split<T1>(v1, arg1);
        let v4 = 0x2::balance::value<T1>(v1) == 0;
        let v5 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, Mark>(&mut arg0.aux_marks, &v0);
        let v6 = if (v4) {
            v5.value_quote
        } else {
            let v7 = (v2 as u128);
            ((((v5.value_quote as u128) * (arg1 as u128) + v7 - 1) / v7) as u64)
        };
        let v8 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::min(v6, v5.value_quote);
        v5.value_quote = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(v5.value_quote, v8);
        if (v4) {
            let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, Mark>(&mut arg0.aux_marks, &v0);
        };
        (v3, v8)
    }

    fun take_quote_inner<T0>(arg0: &mut Vault<T0>, arg1: u64) : 0x2::balance::Balance<T0> {
        assert!(arg1 > 0, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::zero_value());
        assert!(0x2::balance::value<T0>(&arg0.quote) >= arg1, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        arg0.deployed_quote_value = saturating_add(arg0.deployed_quote_value, arg1);
        0x2::balance::split<T0>(&mut arg0.quote, arg1)
    }

    public fun top_up_reward<T0, T1>(arg0: &mut Vault<T0>, arg1: &VaultAdminCap<T0>, arg2: 0x2::coin::Coin<T1>) {
        assert_admin<T0>(arg0, arg1);
        assert_prices_shares<T0>(arg0);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::top_up<T1>(&mut arg0.rewards, 0x2::coin::into_balance<T1>(arg2));
    }

    public fun transfer_share<T0>(arg0: &mut Vault<T0>, arg1: &ShareTransferCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: VaultShare<T0>, arg5: address) {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_active(arg2, arg3);
        assert_transfer_cap<T0>(arg0, arg1);
        assert!(arg4.vault_id == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        arg4.owner = arg5;
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_share_transferred(0x2::object::uid_to_inner(&arg0.id), 0x2::object::uid_to_inner(&arg4.id), arg4.owner, arg5, 0);
        0x2::transfer::public_transfer<VaultShare<T0>>(arg4, arg5);
    }

    fun weighted_cost_basis(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0, arg2);
        let v1 = ((arg0 as u128) * (arg1 as u128) + (arg2 as u128) * (arg3 as u128) + (v0 as u128) - 1) / (v0 as u128);
        assert!(v1 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::overflow());
        (v1 as u64)
    }

    fun weighted_entry_ms(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(arg0, arg2);
        if (v0 == 0) {
            return arg3
        };
        let v1 = ((arg0 as u128) * (arg1 as u128) + (arg2 as u128) * (arg3 as u128) + (v0 as u128) - 1) / (v0 as u128);
        assert!(v1 <= 18446744073709551615, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::overflow());
        (v1 as u64)
    }

    public fun withdraw<T0>(arg0: &mut Vault<T0>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg2: u64, arg3: &mut VaultShare<T0>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::assert_not_paused(arg1, arg2);
        assert!(arg0.config_id == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::id(arg1), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(!arg0.paused, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::protocol_paused());
        assert_prices_shares<T0>(arg0);
        assert!(arg3.vault_id == 0x2::object::uid_to_inner(&arg0.id), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::vault_mismatch());
        assert!(arg3.owner == 0x2::tx_context::sender(arg6), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::share_owner_mismatch());
        assert!(arg4 > 0 && arg4 <= arg3.shares, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_shares());
        assert_drips_current<T0>(arg0, arg1, arg5);
        assert_marks_fresh<T0>(arg0, arg1, arg5);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::risk::assert_withdraw_size(arg4, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_max_withdraw_per_tx(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::risk_config(arg1)));
        accrue_mgmt_fee_internal<T0>(arg0, arg1, arg5);
        let v0 = share_price_q6<T0>(arg0);
        let v1 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::compute_performance_fee(arg4, v0, arg3.cost_basis_per_share_q6, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_performance_bps(0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_config(arg1)));
        let v2 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::mul_div(arg4, v0, 1000000);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        let v4 = if (v3 > arg3.entry_ms) {
            v3 - arg3.entry_ms
        } else {
            0
        };
        assert_not_subscribed_this_tx<T0>(arg3, arg6);
        let v5 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_config(arg1);
        let v6 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_early_window_ms(v5);
        let v7 = if (v4 < v6 && 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.total_shares, arg4) > 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::bps(v2, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::fee_early_withdraw_bps(v5))
        } else {
            0
        };
        let v8 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::add(v1, v7);
        let v9 = if (v2 > v8) {
            v2 - v8
        } else {
            0
        };
        let v10 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(v2, v7);
        assert!(0x2::balance::value<T0>(&arg0.quote) >= v10, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::reward_accumulator::withdraw_shares(&mut arg0.rewards, &mut arg3.user_reward_state, arg4);
        arg3.shares = arg3.shares - arg4;
        arg0.total_shares = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.total_shares, arg4);
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.nav_quote_value, v10);
        0x2::balance::join<T0>(&mut arg0.pending_performance_fee, 0x2::balance::split<T0>(&mut arg0.quote, v1));
        assert_solvent<T0>(arg0);
        if (v7 > 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_early_withdraw_fee(0x2::object::uid_to_inner(&arg0.id), 0x2::object::uid_to_inner(&arg3.id), arg4, v7, v4, v6);
        };
        if (v1 > 0) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::fees::bump_hwm(&mut arg0.hwm_per_share_q6, v0);
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_performance_fee(0x2::object::uid_to_inner(&arg0.id), 0x1::type_name::with_defining_ids<T0>(), v1);
        };
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::events::emit_withdraw(0x2::object::uid_to_inner(&arg0.id), 0x2::tx_context::sender(arg6), 0x1::type_name::with_defining_ids<T0>(), v9, arg4, v1);
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.quote, v9), arg6)
    }

    public fun write_down_deployed_quote<T0>(arg0: &mut Vault<T0>, arg1: &VaultOperatorCap<T0>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg3: u64, arg4: u64) {
        assert_active_vault<T0>(arg0, arg2, arg3);
        assert_operator<T0>(arg0, arg1);
        assert!(!is_locked<T0>(arg0), 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::locked_vault());
        assert!(arg0.deployed_quote_value >= arg4, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        assert!(arg0.nav_quote_value >= arg4, 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::errors::insufficient_balance());
        arg0.deployed_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.deployed_quote_value, arg4);
        arg0.nav_quote_value = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::math::sub(arg0.nav_quote_value, arg4);
    }

    // decompiled from Move bytecode v7
}

