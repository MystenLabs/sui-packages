module 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse {
    struct Purse has key {
        id: 0x2::object::UID,
        controller_kind: u8,
        controller_id: 0x2::object::ID,
        owner: address,
        coins: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        daily_limit: 0x1::option::Option<u64>,
        max_price_pico: u64,
        today: DaySpend,
        paid: u128,
        grant_epoch: u64,
        created_ms: u64,
    }

    struct DaySpend has copy, drop, store {
        day: u64,
        spent: u64,
    }

    struct IndexCreatedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PurseIndex has key {
        id: 0x2::object::UID,
        by_account: 0x2::table::Table<address, 0x2::object::ID>,
    }

    struct GrantsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GrantKey has copy, drop, store {
        scope_kind: u8,
        scope_id: 0x2::object::ID,
    }

    struct SpendingGrant has store {
        lane_mask: u8,
        daily_cap: u64,
        per_group_daily_cap: u64,
        max_price_pico: u64,
        allowed_nodes: vector<u64>,
        allow_dev: bool,
        owner_epoch_bound: 0x1::option::Option<u64>,
        expires_ms: u64,
        today: DaySpend,
        by_group_today: 0x2::table::Table<0x2::object::ID, DaySpend>,
        active: bool,
        epoch: u64,
    }

    struct HeldKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Held has copy, drop, store {
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        slot: u64,
        grant: GrantKey,
        amount_micro: u64,
        expires_ms: u64,
    }

    struct UnitsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PurseIndexCreated has copy, drop {
        index_id: 0x2::object::ID,
    }

    struct PurseCreated has copy, drop {
        purse_id: 0x2::object::ID,
        controller_kind: u8,
        controller_id: 0x2::object::ID,
        owner: address,
    }

    struct Deposited has copy, drop {
        purse_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        by: address,
    }

    struct Withdrawn has copy, drop {
        purse_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
        to: address,
        by: address,
    }

    struct GrantSet has copy, drop {
        purse_id: 0x2::object::ID,
        scope_kind: u8,
        scope_id: 0x2::object::ID,
        lane_mask: u8,
        daily_cap: u64,
        per_group_daily_cap: u64,
        max_price_pico: u64,
        allow_dev: bool,
        owner_epoch_bound: 0x1::option::Option<u64>,
        expires_ms: u64,
        by: address,
    }

    struct GrantRevoked has copy, drop {
        purse_id: 0x2::object::ID,
        scope_kind: u8,
        scope_id: 0x2::object::ID,
        by: address,
    }

    struct GrantEpochBumped has copy, drop {
        purse_id: 0x2::object::ID,
        grant_epoch: u64,
        by: address,
    }

    struct LimitsSet has copy, drop {
        purse_id: 0x2::object::ID,
        daily_limit: 0x1::option::Option<u64>,
        max_price_pico: u64,
        by: address,
    }

    public(friend) fun add(arg0: &mut DaySpend, arg1: u64, arg2: u64) {
        if (arg0.day != arg1) {
            arg0.day = arg1;
            arg0.spent = 0;
        };
        arg0.spent = sat_add(arg0.spent, arg2);
    }

    public fun has_grant(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : bool {
        let v0 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        0x2::table::contains<GrantKey, SpendingGrant>(grants(arg0), v0)
    }

    public fun owner(arg0: &Purse) : address {
        arg0.owner
    }

    public fun deposit_cap(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig) : 0x1::option::Option<u64> {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::get(arg0);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::deposit_cap(&v0)
    }

    public fun coins(arg0: &Purse) : vector<0x1::type_name::TypeName> {
        *0x2::vec_set::keys<0x1::type_name::TypeName>(&arg0.coins)
    }

    public fun funds<T0>(arg0: &Purse) : u64 {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::funds<T0>(&arg0.id)
    }

    public fun action_tag_purse_withdraw() : u8 {
        16
    }

    public(friend) entry fun allow_agent(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg3: u64, arg4: u64, arg5: vector<u64>, arg6: bool, arg7: u64, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg2);
        let v1 = if (arg1.controller_kind == 0) {
            arg1.owner
        } else {
            assert!(arg1.controller_kind == 2 && arg1.controller_id == v0, 10);
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::account(arg2)
        };
        let v2 = assert_may_set(v1, grant_raised(arg1, 3, v0, 16, arg3, 0, arg4, &arg5, arg6, arg7, 0x1::option::none<u64>()), arg8, arg9, arg10);
        check_grant(arg1, 16, &arg5);
        put_grant(arg1, 3, v0, 16, arg3, 0, arg4, arg5, arg6, 0x1::option::none<u64>(), arg7, v2, arg10);
    }

    public(friend) entry fun allow_agent_with_passkey(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: u64, arg5: u64, arg6: vector<u64>, arg7: bool, arg8: u64, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: vector<u8>, arg15: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg3);
        let v1 = if (arg1.controller_kind == 0) {
            arg1.owner
        } else {
            assert!(arg1.controller_kind == 2 && arg1.controller_id == v0, 10);
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::account(arg3)
        };
        let v2 = raise_approver(v1, 0x2::object::id<Purse>(arg1), arg2, 4, grant_args(v0, 16, arg4, 0, arg5, &arg6, arg7, arg8), arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17);
        check_grant(arg1, 16, &arg6);
        put_grant(arg1, 3, v0, 16, arg4, 0, arg5, arg6, arg7, 0x1::option::none<u64>(), arg8, v2, arg17);
    }

    public(friend) entry fun allow_app(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: vector<u64>, arg8: u64, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2);
        let v1 = if (arg1.controller_kind == 0) {
            arg1.owner
        } else {
            assert!(arg1.controller_kind == 3 && arg1.controller_id == v0, 10);
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg2)
        };
        let v2 = assert_may_set(v1, grant_raised(arg1, 2, v0, arg3, arg4, arg5, arg6, &arg7, false, arg8, 0x1::option::none<u64>()), arg9, arg10, arg11);
        check_grant(arg1, arg3, &arg7);
        put_grant(arg1, 2, v0, arg3, arg4, arg5, arg6, arg7, false, 0x1::option::none<u64>(), arg8, v2, arg11);
    }

    public(friend) entry fun allow_app_with_passkey(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: u8, arg5: u64, arg6: u64, arg7: u64, arg8: vector<u64>, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: vector<u8>, arg15: vector<u8>, arg16: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg17: &0x2::clock::Clock, arg18: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg3);
        let v1 = if (arg1.controller_kind == 0) {
            arg1.owner
        } else {
            assert!(arg1.controller_kind == 3 && arg1.controller_id == v0, 10);
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg3)
        };
        let v2 = raise_approver(v1, 0x2::object::id<Purse>(arg1), arg2, 3, grant_args(v0, arg4, arg5, arg6, arg7, &arg8, false, arg9), arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18);
        check_grant(arg1, arg4, &arg8);
        put_grant(arg1, 2, v0, arg4, arg5, arg6, arg7, arg8, false, 0x1::option::none<u64>(), arg9, v2, arg18);
    }

    public(friend) entry fun allow_group(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: u8, arg4: u64, arg5: u64, arg6: vector<u64>, arg7: bool, arg8: u64, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let (v0, v1) = group_grantor(arg1, arg2);
        let v2 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2);
        let v3 = assert_may_set(v0, grant_raised(arg1, 1, v2, arg3, arg4, 0, arg5, &arg6, arg7, arg8, v1), arg9, arg10, arg11);
        check_grant(arg1, arg3, &arg6);
        put_grant(arg1, 1, v2, arg3, arg4, 0, arg5, arg6, arg7, v1, arg8, v3, arg11);
    }

    public(friend) entry fun allow_group_with_passkey(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: u8, arg5: u64, arg6: u64, arg7: vector<u64>, arg8: bool, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: vector<u8>, arg15: vector<u8>, arg16: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg17: &0x2::clock::Clock, arg18: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let (v0, v1) = group_grantor(arg1, arg3);
        let v2 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        let v3 = raise_approver(v0, 0x2::object::id<Purse>(arg1), arg2, 2, grant_args(v2, arg4, arg5, 0, arg6, &arg7, arg8, arg9), arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18);
        check_grant(arg1, arg4, &arg7);
        put_grant(arg1, 1, v2, arg4, arg5, 0, arg6, arg7, arg8, v1, arg9, v3, arg18);
    }

    public(friend) entry fun allow_self(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: u64, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 0, 1);
        let v0 = assert_may_set(arg1.owner, self_raised(arg1, arg2), arg3, arg4, arg5);
        apply_self(arg0, arg1, arg2, v0);
    }

    public(friend) entry fun allow_self_with_passkey(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: u64, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 0, 1);
        let v0 = raise_approver(arg1.owner, 0x2::object::id<Purse>(arg1), arg2, 5, 0x2::bcs::to_bytes<u64>(&arg3), arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        apply_self(arg0, arg1, arg3, v0);
    }

    fun apply_limits(arg0: &mut Purse, arg1: 0x1::option::Option<u64>, arg2: u64, arg3: address) {
        arg0.daily_limit = arg1;
        arg0.max_price_pico = arg2;
        let v0 = LimitsSet{
            purse_id       : 0x2::object::id<Purse>(arg0),
            daily_limit    : arg1,
            max_price_pico : arg2,
            by             : arg3,
        };
        0x2::event::emit_authenticated<LimitsSet>(v0);
    }

    fun apply_self(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: u64, arg3: address) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::get(arg0);
        assert!(arg2 <= 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::default_daily_limit(&v0), 10);
        let v1 = GrantKey{
            scope_kind : 4,
            scope_id   : arg1.controller_id,
        };
        let v2 = arg1.grant_epoch;
        let v3 = 0x2::object::id<Purse>(arg1);
        let v4 = 0x2::table::borrow_mut<GrantKey, SpendingGrant>(grants_mut(arg1), v1);
        v4.daily_cap = arg2;
        v4.active = true;
        v4.epoch = v2;
        let v5 = GrantSet{
            purse_id            : v3,
            scope_kind          : 4,
            scope_id            : v1.scope_id,
            lane_mask           : 1,
            daily_cap           : arg2,
            per_group_daily_cap : 0,
            max_price_pico      : v4.max_price_pico,
            allow_dev           : false,
            owner_epoch_bound   : 0x1::option::none<u64>(),
            expires_ms          : 0,
            by                  : arg3,
        };
        0x2::event::emit_authenticated<GrantSet>(v5);
    }

    fun assert_account_owner(arg0: &Purse, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        assert!(arg0.controller_kind == 0, 1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg1, arg2, arg3);
        assert!(v0 == arg0.owner, 1);
        v0
    }

    public(friend) fun assert_grant_live(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: 0x1::option::Option<u64>, arg5: u64) {
        let v0 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        assert!(0x2::table::contains<GrantKey, SpendingGrant>(grants(arg0), v0), 13);
        let v1 = grant_of(arg0, arg1, arg2);
        assert!(v1.active && v1.epoch == arg0.grant_epoch, 13);
        assert!(v1.expires_ms == 0 || arg5 < v1.expires_ms, 14);
        assert!(v1.lane_mask & arg3 != 0, 9);
        assert!(0x1::option::is_none<u64>(&v1.owner_epoch_bound) || v1.owner_epoch_bound == arg4, 15);
    }

    fun assert_may_set(arg0: address, arg1: bool, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : address {
        if (!arg1) {
            let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4);
            assert!(v0 == arg0, 1);
            return v0
        };
        let v1 = 0x2::tx_context::sender(arg4);
        if (v1 == arg0 && !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg2, v1)) {
            return arg0
        } else {
            assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4) != arg0, 35);
            abort 1
        };
    }

    fun assert_signs(arg0: address, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        let v0 = 0x2::tx_context::sender(arg3);
        if (v0 == arg0 && !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg1, v0)) {
            return arg0
        } else {
            assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg1, arg2, arg3) != arg0, 6);
            abort 1
        };
    }

    public fun balance_in<T0>(arg0: &Purse) : u64 {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::funds<T0>(&arg0.id)
    }

    public(friend) entry fun bump_grant_epoch(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        arg1.grant_epoch = arg1.grant_epoch + 1;
        let v0 = GrantEpochBumped{
            purse_id    : 0x2::object::id<Purse>(arg1),
            grant_epoch : arg1.grant_epoch,
            by          : assert_account_owner(arg1, arg2, arg3, arg4),
        };
        0x2::event::emit_authenticated<GrantEpochBumped>(v0);
    }

    fun cap_not_raised(arg0: u64, arg1: u64) : bool {
        arg0 == 0 || arg1 != 0 && arg1 <= arg0
    }

    fun check_grant(arg0: &Purse, arg1: u8, arg2: &vector<u64>) {
        assert!(arg1 != 0 && arg1 & 31 == arg1, 9);
        assert!(arg1 & 2 == 0 || arg1 == 2, 7);
        assert!(arg0.controller_kind != 0 || arg1 & 2 == 0, 8);
        assert!(0x1::vector::length<u64>(arg2) <= 64, 11);
    }

    public fun controller_account() : u8 {
        0
    }

    public fun controller_agent() : u8 {
        2
    }

    public fun controller_app() : u8 {
        3
    }

    public fun controller_group() : u8 {
        1
    }

    public fun controller_id(arg0: &Purse) : 0x2::object::ID {
        arg0.controller_id
    }

    public fun controller_kind(arg0: &Purse) : u8 {
        arg0.controller_kind
    }

    public(friend) entry fun create(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut PurseIndex, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4);
        share(new_account(arg0, arg1, v0, arg3, arg4));
    }

    public(friend) entry fun create_agent_purse(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4) == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::account(arg1), 1);
        share(new_purse(arg0, 2, 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg1), @0x0, arg3, arg4));
    }

    public(friend) entry fun create_app_purse(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4) == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg1), 1);
        share(new_purse(arg0, 3, 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg1), @0x0, arg3, arg4));
    }

    public(friend) entry fun create_group_purse(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4) == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg1), 1);
        share(new_purse(arg0, 1, 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1), @0x0, arg3, arg4));
    }

    public(friend) entry fun create_index(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg1);
        let v0 = IndexCreatedKey{dummy_field: false};
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::mark<IndexCreatedKey>(arg1, v0), 29);
        let v1 = PurseIndex{
            id         : 0x2::object::new(arg2),
            by_account : 0x2::table::new<address, 0x2::object::ID>(arg2),
        };
        let v2 = PurseIndexCreated{index_id: 0x2::object::id<PurseIndex>(&v1)};
        0x2::event::emit_authenticated<PurseIndexCreated>(v2);
        0x2::transfer::share_object<PurseIndex>(v1);
    }

    public fun created_ms(arg0: &Purse) : u64 {
        arg0.created_ms
    }

    public fun daily_limit(arg0: &Purse) : 0x1::option::Option<u64> {
        arg0.daily_limit
    }

    public(friend) fun day_of(arg0: u64) : u64 {
        arg0 / 86400000
    }

    public(friend) entry fun deposit<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        deposit_checked<T0>(arg0, arg1, 0x2::coin::into_balance<T0>(arg2), 0x2::tx_context::sender(arg3));
    }

    public fun deposit_balance_for<T0, T1: drop>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: T1, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut Purse, arg4: 0x2::balance::Balance<T0>, arg5: address) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_onramp<T1>(arg2);
        deposit_checked<T0>(arg0, arg3, arg4, arg5);
    }

    fun deposit_checked<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: 0x2::balance::Balance<T0>, arg3: address) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::assert_accepted<T0>(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        assert!(v0 > 0, 2);
        let v1 = deposit_cap(arg0);
        if (0x1::option::is_some<u64>(&v1)) {
            let v2 = (balance_in<T0>(arg1) as u128) + (v0 as u128);
            assert!(v2 <= (18446744073709551615 as u128) && 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::within_cap((v2 as u64), *0x1::option::borrow<u64>(&v1), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0)), 4);
        };
        put_funds<T0>(arg1, arg2);
        let v3 = Deposited{
            purse_id : 0x2::object::id<Purse>(arg1),
            coin     : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
            amount   : v0,
            by       : arg3,
        };
        0x2::event::emit<Deposited>(v3);
    }

    public(friend) entry fun deposit_new_for<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut PurseIndex, arg2: address, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg2 != @0x0, 5);
        let v0 = new_account(arg0, arg1, arg2, arg4, arg5);
        let v1 = &mut v0;
        deposit_checked<T0>(arg0, v1, 0x2::coin::into_balance<T0>(arg3), 0x2::tx_context::sender(arg5));
        share(v0)
    }

    fun finish_withdraw<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: address, arg3: u64, arg4: address, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg4 != @0x0) {
            if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg5, arg4)) {
                !0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_passkey_binding(arg5, arg4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        assert!(arg3 > 0, 2);
        assert!(spendable<T0>(arg0, arg1, 0x2::clock::timestamp_ms(arg6)) >= arg3, 3);
        let v1 = take_funds<T0>(arg1, arg3);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v1, arg7), arg4);
        let v2 = Withdrawn{
            purse_id : 0x2::object::id<Purse>(arg1),
            coin     : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
            amount   : arg3,
            to       : arg4,
            by       : arg2,
        };
        0x2::event::emit_authenticated<Withdrawn>(v2);
    }

    public(friend) fun forget_hold(arg0: &mut Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64) {
        let v0 = held_mut(arg0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<Held>(v0)) {
            let v2 = 0x1::vector::borrow<Held>(v0, v1);
            let v3 = if (v2.target_kind == arg1) {
                if (v2.target_id == arg2) {
                    if (v2.lane == arg3) {
                        v2.slot == arg4
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (v3) {
                0x1::vector::swap_remove<Held>(v0, v1);
                return
            };
            v1 = v1 + 1;
        };
    }

    public(friend) fun free_micro(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &Purse, arg2: u64) : u64 {
        let v0 = UnitsKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow<UnitsKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>>(&arg1.id, v0);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x2::vec_map::length<0x1::type_name::TypeName, u64>(v1)) {
            let (v4, v5) = 0x2::vec_map::get_entry_by_idx<0x1::type_name::TypeName, u64>(v1, v3);
            let v6 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::open_scale_by_name(arg0, v4);
            if (v6 > 0) {
                v2 = max(v2, *v5 / v6);
            };
            v3 = v3 + 1;
        };
        let v7 = held_live(arg1, 0x1::option::none<GrantKey>(), arg2);
        if (v7 >= v2) {
            0
        } else {
            v2 - v7
        }
    }

    public fun grant_active(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : bool {
        let v0 = grant_of(arg0, arg1, arg2);
        v0.active && v0.epoch == arg0.grant_epoch
    }

    public(friend) fun grant_admits_node(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u64, arg4: bool, arg5: u64) : bool {
        let v0 = grant_of(arg0, arg1, arg2);
        let v1 = arg4 && (0x1::vector::is_empty<u64>(&v0.allowed_nodes) || 0x1::vector::contains<u64>(&v0.allowed_nodes, &arg3)) || v0.allow_dev && 0x1::vector::contains<u64>(&v0.allowed_nodes, &arg3);
        let v2 = if (v0.max_price_pico > 0) {
            v0.max_price_pico
        } else {
            arg0.max_price_pico
        };
        v1 && (v2 == 0 || arg5 <= v2)
    }

    public fun grant_allow_dev(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : bool {
        grant_of(arg0, arg1, arg2).allow_dev
    }

    public fun grant_allowed_nodes(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : vector<u64> {
        grant_of(arg0, arg1, arg2).allowed_nodes
    }

    fun grant_args(arg0: 0x2::object::ID, arg1: u8, arg2: u64, arg3: u64, arg4: u64, arg5: &vector<u64>, arg6: bool, arg7: u64) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg0);
        0x1::vector::push_back<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u64>>(arg5));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<bool>(&arg6));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg7));
        v0
    }

    public fun grant_daily_cap(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : u64 {
        grant_of(arg0, arg1, arg2).daily_cap
    }

    public fun grant_epoch(arg0: &Purse) : u64 {
        arg0.grant_epoch
    }

    public fun grant_expires_ms(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : u64 {
        grant_of(arg0, arg1, arg2).expires_ms
    }

    public(friend) fun grant_key(arg0: u8, arg1: 0x2::object::ID) : GrantKey {
        GrantKey{
            scope_kind : arg0,
            scope_id   : arg1,
        }
    }

    public fun grant_lane_mask(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : u8 {
        grant_of(arg0, arg1, arg2).lane_mask
    }

    public(friend) fun grant_live(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: 0x1::option::Option<u64>, arg5: u64) : bool {
        let v0 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        if (!0x2::table::contains<GrantKey, SpendingGrant>(grants(arg0), v0)) {
            return false
        };
        let v1 = grant_of(arg0, arg1, arg2);
        if (v1.active) {
            if (v1.epoch == arg0.grant_epoch) {
                if (v1.expires_ms == 0 || arg5 < v1.expires_ms) {
                    if (v1.lane_mask & arg3 != 0) {
                        0x1::option::is_none<u64>(&v1.owner_epoch_bound) || v1.owner_epoch_bound == arg4
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun grant_max_price_pico(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : u64 {
        grant_of(arg0, arg1, arg2).max_price_pico
    }

    fun grant_of(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : &SpendingGrant {
        let v0 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        0x2::table::borrow<GrantKey, SpendingGrant>(grants(arg0), v0)
    }

    public fun grant_owner_epoch_bound(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : 0x1::option::Option<u64> {
        grant_of(arg0, arg1, arg2).owner_epoch_bound
    }

    public fun grant_per_group_daily_cap(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID) : u64 {
        grant_of(arg0, arg1, arg2).per_group_daily_cap
    }

    fun grant_raised(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: &vector<u64>, arg8: bool, arg9: u64, arg10: 0x1::option::Option<u64>) : bool {
        let v0 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        if (!0x2::table::contains<GrantKey, SpendingGrant>(grants(arg0), v0)) {
            return true
        };
        let v1 = 0x2::table::borrow<GrantKey, SpendingGrant>(grants(arg0), v0);
        if (!v1.active) {
            true
        } else if (v1.epoch != arg0.grant_epoch) {
            true
        } else if (arg3 | v1.lane_mask != v1.lane_mask) {
            true
        } else if (arg4 > v1.daily_cap) {
            true
        } else if (arg5 > v1.per_group_daily_cap) {
            true
        } else if (!cap_not_raised(price_cap_of(arg0, v1.max_price_pico), price_cap_of(arg0, arg6))) {
            true
        } else if (nodes_widened(&v1.allowed_nodes, v1.allow_dev, arg7, arg8)) {
            true
        } else if (!cap_not_raised(v1.expires_ms, arg9)) {
            true
        } else {
            0x1::option::is_some<u64>(&v1.owner_epoch_bound) && v1.owner_epoch_bound != arg10
        }
    }

    public fun grant_spent_today(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) : u64 {
        spent_on(&grant_of(arg0, arg1, arg2).today, day_of(0x2::clock::timestamp_ms(arg3)))
    }

    fun grants(arg0: &Purse) : &0x2::table::Table<GrantKey, SpendingGrant> {
        let v0 = GrantsKey{dummy_field: false};
        0x2::dynamic_field::borrow<GrantsKey, 0x2::table::Table<GrantKey, SpendingGrant>>(&arg0.id, v0)
    }

    fun grants_mut(arg0: &mut Purse) : &mut 0x2::table::Table<GrantKey, SpendingGrant> {
        let v0 = GrantsKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<GrantsKey, 0x2::table::Table<GrantKey, SpendingGrant>>(&mut arg0.id, v0)
    }

    fun group_grantor(arg0: &Purse, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup) : (address, 0x1::option::Option<u64>) {
        if (arg0.controller_kind == 0) {
            let v0 = if (arg0.owner == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg1)) {
                0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg1))
            } else {
                0x1::option::none<u64>()
            };
            return (arg0.owner, v0)
        };
        assert!(arg0.controller_kind == 1 && arg0.controller_id == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1), 10);
        (0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg1), 0x1::option::none<u64>())
    }

    public(friend) fun held_amount(arg0: &Held) : u64 {
        arg0.amount_micro
    }

    public fun held_in<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &Purse, arg2: &0x2::clock::Clock) : u64 {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(held_live(arg1, 0x1::option::none<GrantKey>(), 0x2::clock::timestamp_ms(arg2)), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0))
    }

    public(friend) fun held_lane(arg0: &Held) : u8 {
        arg0.lane
    }

    public(friend) fun held_live(arg0: &Purse, arg1: 0x1::option::Option<GrantKey>, arg2: u64) : u64 {
        let v0 = HeldKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow<HeldKey, vector<Held>>(&arg0.id, v0);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<Held>(v1)) {
            let v4 = 0x1::vector::borrow<Held>(v1, v3);
            if (v4.expires_ms > arg2 && (0x1::option::is_none<GrantKey>(&arg1) || *0x1::option::borrow<GrantKey>(&arg1) == v4.grant)) {
                v2 = sat_add(v2, v4.amount_micro);
            };
            v3 = v3 + 1;
        };
        v2
    }

    fun held_live_for(arg0: &Purse, arg1: GrantKey, arg2: u8, arg3: 0x2::object::ID, arg4: u64) : u64 {
        let v0 = HeldKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow<HeldKey, vector<Held>>(&arg0.id, v0);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<Held>(v1)) {
            let v4 = 0x1::vector::borrow<Held>(v1, v3);
            let v5 = if (v4.expires_ms > arg4) {
                if (v4.grant == arg1) {
                    if (v4.target_kind == arg2) {
                        v4.target_id == arg3
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (v5) {
                v2 = sat_add(v2, v4.amount_micro);
            };
            v3 = v3 + 1;
        };
        v2
    }

    public fun held_micro(arg0: &Purse, arg1: &0x2::clock::Clock) : u64 {
        held_live(arg0, 0x1::option::none<GrantKey>(), 0x2::clock::timestamp_ms(arg1))
    }

    fun held_mut(arg0: &mut Purse) : &mut vector<Held> {
        let v0 = HeldKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<HeldKey, vector<Held>>(&mut arg0.id, v0)
    }

    public(friend) fun held_slot(arg0: &Held) : u64 {
        arg0.slot
    }

    public(friend) fun held_target_id(arg0: &Held) : 0x2::object::ID {
        arg0.target_id
    }

    public(friend) fun held_target_kind(arg0: &Held) : u8 {
        arg0.target_kind
    }

    public(friend) fun holds_on_record(arg0: &Purse) : u64 {
        let v0 = HeldKey{dummy_field: false};
        0x1::vector::length<Held>(0x2::dynamic_field::borrow<HeldKey, vector<Held>>(&arg0.id, v0))
    }

    public(friend) fun is_account(arg0: &Purse) : bool {
        arg0.controller_kind == 0
    }

    public fun lane_agent() : u8 {
        16
    }

    public fun lane_member() : u8 {
        1
    }

    public fun lane_public() : u8 {
        2
    }

    public fun lane_schedule() : u8 {
        8
    }

    public fun lane_webhook() : u8 {
        4
    }

    public(friend) fun left(arg0: 0x1::option::Option<u64>, arg1: u64) : u64 {
        if (0x1::option::is_none<u64>(&arg0)) {
            return 18446744073709551615
        };
        let v0 = *0x1::option::borrow<u64>(&arg0);
        if (arg1 >= v0) {
            0
        } else {
            v0 - arg1
        }
    }

    fun limit_not_raised(arg0: 0x1::option::Option<u64>, arg1: 0x1::option::Option<u64>) : bool {
        0x1::option::is_none<u64>(&arg0) || 0x1::option::is_some<u64>(&arg1) && *0x1::option::borrow<u64>(&arg1) <= *0x1::option::borrow<u64>(&arg0)
    }

    fun limits_raised(arg0: &Purse, arg1: 0x1::option::Option<u64>, arg2: u64) : bool {
        !limit_not_raised(arg0.daily_limit, arg1) || !cap_not_raised(arg0.max_price_pico, arg2)
    }

    public(friend) fun live_holds_of(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u64) : u64 {
        let v0 = HeldKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow<HeldKey, vector<Held>>(&arg0.id, v0);
        let v2 = 0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<Held>(v1)) {
            let v4 = 0x1::vector::borrow<Held>(v1, v3);
            let v5 = if (v4.expires_ms > arg3) {
                if (v4.target_kind == arg1) {
                    v4.target_id == arg2
                } else {
                    false
                }
            } else {
                false
            };
            if (v5) {
                v2 = v2 + 1;
            };
            v3 = v3 + 1;
        };
        v2
    }

    public(friend) fun max(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun max_allowed_nodes() : u64 {
        64
    }

    public fun max_price_pico(arg0: &Purse) : u64 {
        arg0.max_price_pico
    }

    public(friend) fun min(arg0: u64, arg1: u64) : u64 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun new_account(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut PurseIndex, arg2: address, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : Purse {
        assert!(!0x2::table::contains<address, 0x2::object::ID>(&arg1.by_account, arg2), 28);
        let v0 = new_purse(arg0, 0, 0x2::object::id_from_address(arg2), arg2, arg3, arg4);
        0x2::table::add<address, 0x2::object::ID>(&mut arg1.by_account, arg2, 0x2::object::id<Purse>(&v0));
        let v1 = &mut v0;
        put_self_grant(arg0, v1, arg4);
        v0
    }

    public(friend) fun new_day() : DaySpend {
        DaySpend{
            day   : 0,
            spent : 0,
        }
    }

    fun new_purse(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: u8, arg2: 0x2::object::ID, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : Purse {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::get(arg0);
        let v1 = Purse{
            id              : 0x2::object::new(arg5),
            controller_kind : arg1,
            controller_id   : arg2,
            owner           : arg3,
            coins           : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            daily_limit     : 0x1::option::some<u64>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::default_daily_limit(&v0)),
            max_price_pico  : 0,
            today           : new_day(),
            paid            : 0,
            grant_epoch     : 0,
            created_ms      : 0x2::clock::timestamp_ms(arg4),
        };
        let v2 = GrantsKey{dummy_field: false};
        0x2::dynamic_field::add<GrantsKey, 0x2::table::Table<GrantKey, SpendingGrant>>(&mut v1.id, v2, 0x2::table::new<GrantKey, SpendingGrant>(arg5));
        let v3 = HeldKey{dummy_field: false};
        0x2::dynamic_field::add<HeldKey, vector<Held>>(&mut v1.id, v3, 0x1::vector::empty<Held>());
        let v4 = UnitsKey{dummy_field: false};
        0x2::dynamic_field::add<UnitsKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>>(&mut v1.id, v4, 0x2::vec_map::empty<0x1::type_name::TypeName, u64>());
        v1
    }

    fun nodes_widened(arg0: &vector<u64>, arg1: bool, arg2: &vector<u64>, arg3: bool) : bool {
        let v0 = !0x1::vector::is_empty<u64>(arg0) && (0x1::vector::is_empty<u64>(arg2) || !within(arg2, arg0));
        let v1 = arg3 && (!arg1 || !within(arg2, arg0));
        v0 || v1
    }

    public(friend) fun note_hold(arg0: &mut Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64, arg5: u8, arg6: 0x2::object::ID, arg7: u64, arg8: u64) {
        forget_hold(arg0, arg1, arg2, arg3, arg4);
        let v0 = GrantKey{
            scope_kind : arg5,
            scope_id   : arg6,
        };
        let v1 = Held{
            target_kind  : arg1,
            target_id    : arg2,
            lane         : arg3,
            slot         : arg4,
            grant        : v0,
            amount_micro : arg7,
            expires_ms   : arg8,
        };
        0x1::vector::push_back<Held>(held_mut(arg0), v1);
    }

    public fun paid(arg0: &Purse) : u128 {
        arg0.paid
    }

    fun price_cap_of(arg0: &Purse, arg1: u64) : u64 {
        if (arg1 > 0) {
            arg1
        } else {
            arg0.max_price_pico
        }
    }

    public fun purse_of(arg0: &PurseIndex, arg1: address) : 0x1::option::Option<0x2::object::ID> {
        if (0x2::table::contains<address, 0x2::object::ID>(&arg0.by_account, arg1)) {
            0x1::option::some<0x2::object::ID>(*0x2::table::borrow<address, 0x2::object::ID>(&arg0.by_account, arg1))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public(friend) fun put_funds<T0>(arg0: &mut Purse, arg1: 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>();
        if (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::put<T0>(&mut arg0.id, arg1)) {
            0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg0.coins, v1);
        };
        let v2 = UnitsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<UnitsKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>>(&mut arg0.id, v2);
        if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v3, &v1)) {
            let v4 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(v3, &v1);
            *v4 = *v4 + v0;
        } else if (v0 > 0) {
            0x2::vec_map::insert<0x1::type_name::TypeName, u64>(v3, v1, v0);
        };
    }

    fun put_grant(arg0: &mut Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: vector<u64>, arg8: bool, arg9: 0x1::option::Option<u64>, arg10: u64, arg11: address, arg12: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 != 2 || !arg8, 12);
        let v0 = arg0.grant_epoch;
        let v1 = 0x2::object::id<Purse>(arg0);
        let v2 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        let v3 = grants_mut(arg0);
        if (!0x2::table::contains<GrantKey, SpendingGrant>(v3, v2)) {
            let v4 = SpendingGrant{
                lane_mask           : arg3,
                daily_cap           : arg4,
                per_group_daily_cap : arg5,
                max_price_pico      : arg6,
                allowed_nodes       : arg7,
                allow_dev           : arg8,
                owner_epoch_bound   : arg9,
                expires_ms          : arg10,
                today               : new_day(),
                by_group_today      : 0x2::table::new<0x2::object::ID, DaySpend>(arg12),
                active              : true,
                epoch               : v0,
            };
            0x2::table::add<GrantKey, SpendingGrant>(v3, v2, v4);
        } else {
            let v5 = 0x2::table::borrow_mut<GrantKey, SpendingGrant>(v3, v2);
            v5.lane_mask = arg3;
            v5.daily_cap = arg4;
            v5.per_group_daily_cap = arg5;
            v5.max_price_pico = arg6;
            v5.allowed_nodes = arg7;
            v5.allow_dev = arg8;
            v5.owner_epoch_bound = arg9;
            v5.expires_ms = arg10;
            v5.active = true;
            v5.epoch = v0;
        };
        let v6 = GrantSet{
            purse_id            : v1,
            scope_kind          : arg1,
            scope_id            : arg2,
            lane_mask           : arg3,
            daily_cap           : arg4,
            per_group_daily_cap : arg5,
            max_price_pico      : arg6,
            allow_dev           : arg8,
            owner_epoch_bound   : arg9,
            expires_ms          : arg10,
            by                  : arg11,
        };
        0x2::event::emit_authenticated<GrantSet>(v6);
    }

    fun put_self_grant(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::get(arg0);
        let v1 = arg1.controller_id;
        let v2 = arg1.owner;
        put_grant(arg1, 4, v1, 1, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::default_daily_limit(&v0), 0, 0, vector[], false, 0x1::option::none<u64>(), 0, v2, arg2);
    }

    fun raise_approver(arg0: address, arg1: 0x2::object::ID, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: u8, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) : address {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg1);
        0x1::vector::push_back<u8>(&mut v0, arg3);
        0x1::vector::append<u8>(&mut v0, arg4);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg2, arg11, 18, v0, arg5, arg6, arg7, arg8, arg9, arg10, arg12, arg13);
        assert!(v1 == arg0, 1);
        v1
    }

    public fun receive_coin_for<T0, T1: drop>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: T1, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut Purse, arg4: 0x2::transfer::Receiving<0x2::coin::Coin<T0>>) : 0x2::coin::Coin<T0> {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_onramp<T1>(arg2);
        0x2::transfer::public_receive<0x2::coin::Coin<T0>>(&mut arg3.id, arg4)
    }

    public(friend) fun record_debit(arg0: &mut Purse, arg1: u8, arg2: 0x2::object::ID, arg3: 0x1::option::Option<0x2::object::ID>, arg4: u64, arg5: u64) {
        if (arg4 == 0) {
            return
        };
        let v0 = day_of(arg5);
        let v1 = &mut arg0.today;
        add(v1, v0, arg4);
        arg0.paid = arg0.paid + (arg4 as u128);
        let v2 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        let v3 = 0x2::table::borrow_mut<GrantKey, SpendingGrant>(grants_mut(arg0), v2);
        let v4 = &mut v3.today;
        add(v4, v0, arg4);
        if (arg1 == 2 && 0x1::option::is_some<0x2::object::ID>(&arg3)) {
            let v5 = *0x1::option::borrow<0x2::object::ID>(&arg3);
            if (!0x2::table::contains<0x2::object::ID, DaySpend>(&v3.by_group_today, v5)) {
                0x2::table::add<0x2::object::ID, DaySpend>(&mut v3.by_group_today, v5, new_day());
            };
            let v6 = 0x2::table::borrow_mut<0x2::object::ID, DaySpend>(&mut v3.by_group_today, v5);
            add(v6, v0, arg4);
        };
    }

    public(friend) entry fun revoke_grant(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: u8, arg3: 0x2::object::ID, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = assert_account_owner(arg1, arg4, arg5, arg6);
        let v1 = GrantKey{
            scope_kind : arg2,
            scope_id   : arg3,
        };
        assert!(0x2::table::contains<GrantKey, SpendingGrant>(grants(arg1), v1), 13);
        let v2 = grants_mut(arg1);
        0x2::table::borrow_mut<GrantKey, SpendingGrant>(v2, v1).active = false;
        let v3 = GrantRevoked{
            purse_id   : 0x2::object::id<Purse>(arg1),
            scope_kind : arg2,
            scope_id   : arg3,
            by         : v0,
        };
        0x2::event::emit_authenticated<GrantRevoked>(v3);
    }

    public(friend) fun room(arg0: &Purse, arg1: u8, arg2: 0x2::object::ID, arg3: 0x1::option::Option<0x2::object::ID>, arg4: u64) : u64 {
        let v0 = day_of(arg4);
        let v1 = GrantKey{
            scope_kind : arg1,
            scope_id   : arg2,
        };
        let v2 = grant_of(arg0, arg1, arg2);
        let v3 = left(0x1::option::some<u64>(v2.daily_cap), sat_add(spent_on(&v2.today, v0), held_live(arg0, 0x1::option::some<GrantKey>(v1), arg4)));
        let v4 = v3;
        if (arg1 == 2 && 0x1::option::is_some<0x2::object::ID>(&arg3)) {
            let v5 = *0x1::option::borrow<0x2::object::ID>(&arg3);
            let v6 = if (0x2::table::contains<0x2::object::ID, DaySpend>(&v2.by_group_today, v5)) {
                spent_on(0x2::table::borrow<0x2::object::ID, DaySpend>(&v2.by_group_today, v5), v0)
            } else {
                0
            };
            v4 = min(v3, left(0x1::option::some<u64>(v2.per_group_daily_cap), sat_add(v6, held_live_for(arg0, v1, 1, v5, arg4))));
        };
        min(v4, left(arg0.daily_limit, sat_add(spent_on(&arg0.today, v0), held_live(arg0, 0x1::option::none<GrantKey>(), arg4))))
    }

    public(friend) fun sat_add(arg0: u64, arg1: u64) : u64 {
        if (18446744073709551615 - arg0 < arg1) {
            18446744073709551615
        } else {
            arg0 + arg1
        }
    }

    public fun scope_agent() : u8 {
        3
    }

    public fun scope_app() : u8 {
        2
    }

    public fun scope_group() : u8 {
        1
    }

    public fun scope_self() : u8 {
        4
    }

    fun self_raised(arg0: &Purse, arg1: u64) : bool {
        let v0 = grant_of(arg0, 4, arg0.controller_id);
        if (!v0.active) {
            true
        } else if (v0.epoch != arg0.grant_epoch) {
            true
        } else {
            arg1 > v0.daily_cap
        }
    }

    public(friend) entry fun set_limits(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: 0x1::option::Option<u64>, arg3: u64, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 0, 1);
        let v0 = assert_may_set(arg1.owner, limits_raised(arg1, arg2, arg3), arg4, arg5, arg6);
        apply_limits(arg1, arg2, arg3, v0);
    }

    public(friend) entry fun set_limits_with_passkey(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 0, 1);
        let v0 = 0x2::bcs::to_bytes<0x1::option::Option<u64>>(&arg3);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg4));
        let v1 = raise_approver(arg1.owner, 0x2::object::id<Purse>(arg1), arg2, 1, v0, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
        apply_limits(arg1, arg3, arg4, v1);
    }

    fun share(arg0: Purse) : 0x2::object::ID {
        let v0 = 0x2::object::id<Purse>(&arg0);
        let v1 = PurseCreated{
            purse_id        : v0,
            controller_kind : arg0.controller_kind,
            controller_id   : arg0.controller_id,
            owner           : arg0.owner,
        };
        0x2::event::emit_authenticated<PurseCreated>(v1);
        0x2::transfer::share_object<Purse>(arg0);
        v0
    }

    public(friend) fun spendable<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &Purse, arg2: u64) : u64 {
        let v0 = balance_in<T0>(arg1);
        let v1 = (held_live(arg1, 0x1::option::none<GrantKey>(), arg2) as u128) * (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0) as u128);
        if (v1 >= (v0 as u128)) {
            0
        } else {
            v0 - (v1 as u64)
        }
    }

    public fun spendable_in<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &Purse, arg2: &0x2::clock::Clock) : u64 {
        spendable<T0>(arg0, arg1, 0x2::clock::timestamp_ms(arg2))
    }

    public(friend) fun spent_on(arg0: &DaySpend, arg1: u64) : u64 {
        if (arg0.day == arg1) {
            arg0.spent
        } else {
            0
        }
    }

    public fun spent_today(arg0: &Purse, arg1: &0x2::clock::Clock) : u64 {
        spent_on(&arg0.today, day_of(0x2::clock::timestamp_ms(arg1)))
    }

    public(friend) fun take_funds<T0>(arg0: &mut Purse, arg1: u64) : 0x2::balance::Balance<T0> {
        let (v0, v1) = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::take<T0>(&mut arg0.id, arg1);
        let v2 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>();
        if (v1) {
            0x2::vec_set::remove<0x1::type_name::TypeName>(&mut arg0.coins, &v2);
        };
        let v3 = UnitsKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<UnitsKey, 0x2::vec_map::VecMap<0x1::type_name::TypeName, u64>>(&mut arg0.id, v3);
        if (v1) {
            if (0x2::vec_map::contains<0x1::type_name::TypeName, u64>(v4, &v2)) {
                let (_, _) = 0x2::vec_map::remove<0x1::type_name::TypeName, u64>(v4, &v2);
            };
        } else if (arg1 > 0) {
            let v7 = 0x2::vec_map::get_mut<0x1::type_name::TypeName, u64>(v4, &v2);
            *v7 = *v7 - arg1;
        };
        v0
    }

    public(friend) fun take_lapsed(arg0: &mut Purse, arg1: u64) : vector<Held> {
        let v0 = held_mut(arg0);
        let v1 = 0x1::vector::empty<Held>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<Held>(v0)) {
            if (0x1::vector::borrow<Held>(v0, v2).expires_ms <= arg1) {
                0x1::vector::push_back<Held>(&mut v1, 0x1::vector::swap_remove<Held>(v0, v2));
                continue
            };
            v2 = v2 + 1;
        };
        v1
    }

    public(friend) fun uid(arg0: &Purse) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Purse) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public(friend) entry fun withdraw_agent_purse<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg3: u64, arg4: address, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 2 && arg1.controller_id == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg2), 1);
        let v0 = assert_signs(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::account(arg2), arg5, arg6, arg7);
        finish_withdraw<T0>(arg0, arg1, v0, arg3, arg4, arg5, arg6, arg7);
    }

    public(friend) entry fun withdraw_app_purse<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: u64, arg4: address, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 3 && arg1.controller_id == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2), 1);
        let v0 = assert_signs(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg2), arg5, arg6, arg7);
        finish_withdraw<T0>(arg0, arg1, v0, arg3, arg4, arg5, arg6, arg7);
    }

    public(friend) entry fun withdraw_group_purse<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: u64, arg4: address, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 1 && arg1.controller_id == 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2), 1);
        let v0 = assert_signs(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg2), arg5, arg6, arg7);
        finish_withdraw<T0>(arg0, arg1, v0, arg3, arg4, arg5, arg6, arg7);
    }

    public fun withdraw_object_funds_for<T0, T1: drop>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: T1, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut Purse, arg4: u64) : 0x2::balance::Balance<T0> {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_onramp<T1>(arg2);
        0x2::balance::redeem_funds<T0>(0x2::balance::withdraw_funds_from_object<T0>(&mut arg3.id, arg4))
    }

    fun withdraw_payload<T0>(arg0: 0x2::object::ID, arg1: u64, arg2: address) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg0);
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>();
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::type_name::TypeName>(&v1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg2));
        v0
    }

    public(friend) entry fun withdraw_to<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: u64, arg3: address, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 0, 1);
        let v0 = assert_signs(arg1.owner, arg4, arg5, arg6);
        finish_withdraw<T0>(arg0, arg1, v0, arg2, arg3, arg4, arg5, arg6);
    }

    public(friend) entry fun withdraw_to_with_passkey<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut Purse, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: u64, arg4: address, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg1.controller_kind == 0, 1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg2, arg11, 16, withdraw_payload<T0>(0x2::object::id<Purse>(arg1), arg3, arg4), arg5, arg6, arg7, arg8, arg9, arg10, arg12, arg13);
        assert!(v0 == arg1.owner, 1);
        finish_withdraw<T0>(arg0, arg1, v0, arg3, arg4, arg11, arg12, arg13);
    }

    fun within(arg0: &vector<u64>, arg1: &vector<u64>) : bool {
        let v0 = 0;
        let v1;
        while (v0 < 0x1::vector::length<u64>(arg0)) {
            if (!0x1::vector::contains<u64>(arg1, 0x1::vector::borrow<u64>(arg0, v0))) {
                v1 = false;
                return v1
            };
            v0 = v0 + 1;
        };
        v1 = true;
        v1
    }

    // decompiled from Move bytecode v7
}

