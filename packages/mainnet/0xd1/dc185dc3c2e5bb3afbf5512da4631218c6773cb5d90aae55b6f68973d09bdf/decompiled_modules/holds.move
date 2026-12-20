module 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::holds {
    struct HoldsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PeriodsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HoldKey has copy, drop, store {
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        slot: u64,
    }

    struct Hold has copy, drop, store {
        grant_scope_kind: u8,
        payer_version: u64,
        amount_micro: u64,
        expires_ms: u64,
    }

    struct HoldAcquired has copy, drop {
        purse_id: 0x2::object::ID,
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        slot: u64,
        grant_scope_kind: u8,
        payer_version: u64,
        amount_micro: u64,
        expires_ms: u64,
    }

    struct HoldReleased has copy, drop {
        purse_id: 0x2::object::ID,
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        slot: u64,
        amount_micro: u64,
        expired: bool,
    }

    struct HoldSettled has copy, drop {
        purse_id: 0x2::object::ID,
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        slot: u64,
        period: u64,
        tx_count: u64,
        gas_spent: u64,
        gas_refunded: u64,
        gas_owed: u64,
        digests_hash: vector<u8>,
        charged_micro: u64,
        platform_fee: u64,
        next_hold: u64,
    }

    fun holds(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse) : &0x2::table::Table<HoldKey, Hold> {
        let v0 = HoldsKey{dummy_field: false};
        0x2::dynamic_field::borrow<HoldsKey, 0x2::table::Table<HoldKey, Hold>>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid(arg0), v0)
    }

    public fun acquire_agent_for<T0: drop>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        begin<T0>(arg1, arg2, 3);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg7);
        authorize_agent(arg2, arg4, arg3, v1);
        let v2 = HoldKey{
            target_kind : 3,
            target_id   : v0,
            lane        : 16,
            slot        : arg5,
        };
        hold(arg2, arg4, v2, 3, v0, 0x1::option::none<0x2::object::ID>(), 0, arg6, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::left(0x1::option::none<u64>(), 0), false, v1, arg8)
    }

    public fun acquire_group_for<T0: drop>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u8, arg7: u64, arg8: u64, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : u64 {
        begin<T0>(arg1, arg2, 1);
        assert_one_lane(arg6);
        assert!(arg7 == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::payer_version(arg3), 23);
        let v0 = 0x2::clock::timestamp_ms(arg10);
        authorize_group(arg3, arg4, arg5, arg6, v0);
        let v1 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        let v2 = HoldKey{
            target_kind : 1,
            target_id   : v1,
            lane        : arg6,
            slot        : arg8,
        };
        hold(arg2, arg4, v2, arg5, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg3, arg5), 0x1::option::some<0x2::object::ID>(v1), arg7, arg9, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::room(arg3, arg6, 0x1::option::none<address>(), v0), false, v0, arg11)
    }

    public fun acquire_self_for<T0: drop>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : u64 {
        begin<T0>(arg1, arg2, 1);
        let v0 = self_id(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg6);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg3, 4, v0, 1, 0x1::option::none<u64>(), v1);
        let v2 = HoldKey{
            target_kind : 4,
            target_id   : v0,
            lane        : 1,
            slot        : arg4,
        };
        hold(arg2, arg3, v2, 4, v0, 0x1::option::none<0x2::object::ID>(), 0, arg5, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::left(0x1::option::none<u64>(), 0), false, v1, arg7)
    }

    fun assert_one_lane(arg0: u8) {
        let v0 = if (arg0 != 0) {
            if (arg0 & 31 == arg0) {
                arg0 & arg0 - 1 == 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 9);
    }

    fun authorize_agent(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg3: u64) {
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg2);
        assert!(!0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::is_removed(arg2) && !0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::is_agent_charge_revoked(arg0, v0), 22);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg1, 3, v0, 16, 0x1::option::none<u64>(), arg3);
    }

    fun authorize_group(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: u8, arg3: u8, arg4: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::assert_payer(arg0, arg3, arg1, arg2, 0x1::option::none<address>());
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg1, arg2, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg0, arg2), arg3, 0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg0)), arg4);
    }

    fun begin<T0: drop>(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: u8) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg1);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_charger<T0>(arg0, arg2);
    }

    fun bill_of<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::ChargeSettings, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : (u64, u64) {
        assert!(arg1 > 0 && arg1 <= 100000, 32);
        assert!(arg2 <= arg1 * 1000000000, 32);
        let v0 = if (arg2 > arg3) {
            arg2 - arg3
        } else {
            0
        };
        let v1 = if (arg3 > arg2) {
            arg3 - arg2
        } else {
            0
        };
        if (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>() == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<0x2::sui::SUI>()) {
            assert!(arg4 == v0, 32);
        } else {
            assert!(v0 > 0 || arg4 == 0, 32);
        };
        let v2 = (arg4 as u128) + (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::fee_of(arg0, arg1, arg4, arg5) as u128);
        assert!(v2 <= 18446744073709551615, 32);
        (v1, (v2 as u64))
    }

    fun draw<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: HoldKey, arg3: &Hold, arg4: 0x2::object::ID, arg5: 0x1::option::Option<0x2::object::ID>, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: &vector<u8>, arg12: 0x2::coin::Coin<0x2::sui::SUI>, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>, 0x2::balance::Balance<0x2::sui::SUI>, u64, u64) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0);
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::get(arg0);
        assert!(0x1::vector::length<u8>(arg11) == 32, 32);
        let (v2, v3) = bill_of<T0>(&v1, arg7, arg8, arg9, arg10, v0);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg12) == v2, 32);
        use_period(arg1, arg2, arg6, arg14);
        let v4 = if (arg3.expires_ms > arg13) {
            arg3.amount_micro
        } else {
            0
        };
        let v5 = least(v3, v4, v0, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::funds<T0>(arg1));
        let v6 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::take_funds<T0>(arg1, v5);
        let v7 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_micro_up(v5, v0);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::record_debit(arg1, arg3.grant_scope_kind, arg4, arg5, v7, arg13);
        let v8 = 0x2::balance::split<T0>(&mut v6, v5 - 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(arg10, v5));
        let v9 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::treasury_to(arg0);
        let v10 = if (0x1::option::is_some<address>(&v9)) {
            0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::platform_cut_of(&v1, 0x2::balance::value<T0>(&v8))
        } else {
            0
        };
        let v11 = if (v10 > 0) {
            0x2::balance::split<T0>(&mut v8, v10)
        } else {
            0x2::balance::zero<T0>()
        };
        let v12 = 0x2::coin::into_balance<0x2::sui::SUI>(arg12);
        if (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>() == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<0x2::sui::SUI>() && 0x2::balance::value<0x2::sui::SUI>(&v12) > 0) {
            0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::put_funds<0x2::sui::SUI>(arg1, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut v12));
        };
        (v6, v8, v11, v12, v7, v10)
    }

    public fun has_hold(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64) : bool {
        let v0 = HoldsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<HoldsKey>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid(arg0), v0)) {
            let v2 = HoldKey{
                target_kind : arg1,
                target_id   : arg2,
                lane        : arg3,
                slot        : arg4,
            };
            0x2::table::contains<HoldKey, Hold>(holds(arg0), v2)
        } else {
            false
        }
    }

    fun hold(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: HoldKey, arg3: u8, arg4: 0x2::object::ID, arg5: 0x1::option::Option<0x2::object::ID>, arg6: u64, arg7: u64, arg8: u64, arg9: bool, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::get(arg0);
        assert!(arg7 > 0, 3);
        sweep(arg1, arg10);
        let v1 = if (arg9) {
            true
        } else {
            has_hold(arg1, arg2.target_kind, arg2.target_id, arg2.lane, arg2.slot)
        };
        if (has_hold(arg1, arg2.target_kind, arg2.target_id, arg2.lane, arg2.slot)) {
            take_hold(arg1, arg2, arg10);
        };
        if (!v1) {
            assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::live_holds_of(arg1, arg2.target_kind, arg2.target_id, arg10) < 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::max_stations_per_payer(&v0), 27);
            assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::holds_on_record(arg1) < 64, 27);
        };
        assert!(arg7 <= 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::max_hold_per_station_micro(&v0), 3);
        assert!(arg7 <= 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::room(arg1, arg3, arg4, arg5, arg10), arg8), 3);
        assert!(arg7 <= 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::free_micro(arg0, arg1, arg10), 3);
        let v2 = arg10 + 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::charge_settings::hold_ttl_ms(&v0);
        let v3 = Hold{
            grant_scope_kind : arg3,
            payer_version    : arg6,
            amount_micro     : arg7,
            expires_ms       : v2,
        };
        let v4 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid_mut(arg1);
        let v5 = HoldsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<HoldsKey>(v4, v5)) {
            let v6 = HoldsKey{dummy_field: false};
            0x2::dynamic_field::add<HoldsKey, 0x2::table::Table<HoldKey, Hold>>(v4, v6, 0x2::table::new<HoldKey, Hold>(arg11));
        };
        let v7 = HoldsKey{dummy_field: false};
        0x2::table::add<HoldKey, Hold>(0x2::dynamic_field::borrow_mut<HoldsKey, 0x2::table::Table<HoldKey, Hold>>(v4, v7), arg2, v3);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::note_hold(arg1, arg2.target_kind, arg2.target_id, arg2.lane, arg2.slot, arg3, arg4, arg7, v2);
        let v8 = HoldAcquired{
            purse_id         : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg1),
            target_kind      : arg2.target_kind,
            target_id        : arg2.target_id,
            lane             : arg2.lane,
            slot             : arg2.slot,
            grant_scope_kind : arg3,
            payer_version    : arg6,
            amount_micro     : arg7,
            expires_ms       : v2,
        };
        0x2::event::emit_authenticated<HoldAcquired>(v8);
        v2
    }

    public fun hold_amount_micro(arg0: &Hold) : u64 {
        arg0.amount_micro
    }

    public fun hold_expires_ms(arg0: &Hold) : u64 {
        arg0.expires_ms
    }

    public fun hold_grant_scope_kind(arg0: &Hold) : u8 {
        arg0.grant_scope_kind
    }

    public fun hold_of(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64) : Hold {
        assert!(has_hold(arg0, arg1, arg2, arg3, arg4), 30);
        let v0 = HoldKey{
            target_kind : arg1,
            target_id   : arg2,
            lane        : arg3,
            slot        : arg4,
        };
        *0x2::table::borrow<HoldKey, Hold>(holds(arg0), v0)
    }

    public fun hold_payer_version(arg0: &Hold) : u64 {
        arg0.payer_version
    }

    fun holds_mut(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse) : &mut 0x2::table::Table<HoldKey, Hold> {
        let v0 = HoldsKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<HoldsKey, 0x2::table::Table<HoldKey, Hold>>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid_mut(arg0), v0)
    }

    public fun last_period(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u64) : u64 {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid(arg0);
        let v1 = PeriodsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PeriodsKey>(v0, v1)) {
            return 0
        };
        let v2 = PeriodsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow<PeriodsKey, 0x2::table::Table<HoldKey, u64>>(v0, v2);
        let v4 = HoldKey{
            target_kind : arg1,
            target_id   : arg2,
            lane        : arg3,
            slot        : arg4,
        };
        if (0x2::table::contains<HoldKey, u64>(v3, v4)) {
            *0x2::table::borrow<HoldKey, u64>(v3, v4)
        } else {
            0
        }
    }

    fun least(arg0: u64, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg3 < arg0) {
            arg3
        } else {
            arg0
        };
        let v1 = v0;
        let v2 = (arg1 as u128) * (arg2 as u128);
        if (v2 < (v0 as u128)) {
            v1 = (v2 as u64);
        };
        v1
    }

    public fun release_expired(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: u8, arg3: 0x2::object::ID, arg4: u8, arg5: u64, arg6: &0x2::clock::Clock) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = HoldKey{
            target_kind : arg2,
            target_id   : arg3,
            lane        : arg4,
            slot        : arg5,
        };
        let v1 = 0x2::clock::timestamp_ms(arg6);
        assert!(has_hold(arg1, arg2, arg3, arg4, arg5), 30);
        assert!(0x2::table::borrow<HoldKey, Hold>(holds(arg1), v0).expires_ms <= v1, 31);
        let v2 = take_hold(arg1, v0, v1);
        let v3 = HoldReleased{
            purse_id     : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg1),
            target_kind  : arg2,
            target_id    : arg3,
            lane         : arg4,
            slot         : arg5,
            amount_micro : v2.amount_micro,
            expired      : true,
        };
        0x2::event::emit_authenticated<HoldReleased>(v3);
    }

    public fun release_for<T0: drop>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u8, arg5: 0x2::object::ID, arg6: u8, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : u64 {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_charger<T0>(arg1, 1) || 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_charger<T0>(arg1, 3), 1);
        let v0 = HoldKey{
            target_kind : arg4,
            target_id   : arg5,
            lane        : arg6,
            slot        : arg7,
        };
        let v1 = 0x2::clock::timestamp_ms(arg8);
        let v2 = take_hold(arg3, v0, v1);
        let v3 = v2.expires_ms > v1;
        let v4 = if (v3) {
            v2.amount_micro
        } else {
            0
        };
        let v5 = HoldReleased{
            purse_id     : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3),
            target_kind  : arg4,
            target_id    : arg5,
            lane         : arg6,
            slot         : arg7,
            amount_micro : v4,
            expired      : !v3,
        };
        0x2::event::emit_authenticated<HoldReleased>(v5);
        v4
    }

    fun self_id(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse) : 0x2::object::ID {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::is_account(arg0), 10);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_id(arg0)
    }

    public fun settle_agent_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: u64, arg13: 0x2::coin::Coin<0x2::sui::SUI>, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        let (v0, v1, v2, v3) = settle_agent_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::credit_purse_treasury<T1>(arg2, arg4, v2);
        (v0, v1, v3)
    }

    public fun settle_agent_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: u64, arg13: 0x2::coin::Coin<0x2::sui::SUI>, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        begin<T0>(arg1, arg2, 3);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg14);
        let v2 = HoldKey{
            target_kind : 3,
            target_id   : v0,
            lane        : 16,
            slot        : arg5,
        };
        let v3 = take_hold(arg4, v2, v1);
        let (v4, v5, v6, v7, v8, v9) = draw<T1>(arg2, arg4, v2, &v3, v0, 0x1::option::none<0x2::object::ID>(), arg6, arg7, arg8, arg9, arg10, &arg11, arg13, v1, arg15);
        if (arg12 > 0) {
            authorize_agent(arg2, arg4, arg3, v1);
            hold(arg2, arg4, v2, 3, v0, 0x1::option::none<0x2::object::ID>(), 0, arg12, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::left(0x1::option::none<u64>(), 0), true, v1, arg15);
        };
        settled(arg4, v2, arg6, arg7, arg8, arg9, arg10, arg11, v8, v9, arg12);
        (v4, v5, v6, v7)
    }

    public fun settle_group_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<address>, arg14: vector<u64>, arg15: u64, arg16: 0x2::coin::Coin<0x2::sui::SUI>, arg17: &0x2::clock::Clock, arg18: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        let (v0, v1, v2, v3) = settle_group_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::credit_purse_treasury<T1>(arg2, arg4, v2);
        (v0, v1, v3)
    }

    public fun settle_group_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<address>, arg14: vector<u64>, arg15: u64, arg16: 0x2::coin::Coin<0x2::sui::SUI>, arg17: &0x2::clock::Clock, arg18: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        begin<T0>(arg1, arg2, 1);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg17);
        let v2 = HoldKey{
            target_kind : 1,
            target_id   : v0,
            lane        : arg5,
            slot        : arg6,
        };
        let v3 = take_hold(arg4, v2, v1);
        let v4 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg3, v3.grant_scope_kind);
        let (v5, v6, v7, v8, v9, v10) = draw<T1>(arg2, arg4, v2, &v3, v4, 0x1::option::some<0x2::object::ID>(v0), arg7, arg8, arg9, arg10, arg11, &arg12, arg16, v1, arg18);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::record(arg1, arg3, arg5, 0x1::option::none<address>(), v9, v1, arg18);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::record_members(arg1, arg3, arg5, &arg13, &arg14, v9, v1, arg18);
        if (arg15 > 0) {
            assert!(v3.payer_version == 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::payer_version(arg3), 23);
            authorize_group(arg3, arg4, v3.grant_scope_kind, arg5, v1);
            hold(arg2, arg4, v2, v3.grant_scope_kind, v4, 0x1::option::some<0x2::object::ID>(v0), v3.payer_version, arg15, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::room(arg3, arg5, 0x1::option::none<address>(), v1), true, v1, arg18);
        };
        settled(arg4, v2, arg7, arg8, arg9, arg10, arg11, arg12, v9, v10, arg15);
        (v5, v6, v7, v8)
    }

    public fun settle_self_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: u64, arg12: 0x2::coin::Coin<0x2::sui::SUI>, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        let (v0, v1, v2, v3) = settle_self_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement::credit_purse_treasury<T1>(arg2, arg3, v2);
        (v0, v1, v3)
    }

    public fun settle_self_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: u64, arg12: 0x2::coin::Coin<0x2::sui::SUI>, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<0x2::sui::SUI>) {
        begin<T0>(arg1, arg2, 1);
        let v0 = self_id(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg13);
        let v2 = HoldKey{
            target_kind : 4,
            target_id   : v0,
            lane        : 1,
            slot        : arg4,
        };
        let v3 = take_hold(arg3, v2, v1);
        let (v4, v5, v6, v7, v8, v9) = draw<T1>(arg2, arg3, v2, &v3, v0, 0x1::option::none<0x2::object::ID>(), arg5, arg6, arg7, arg8, arg9, &arg10, arg12, v1, arg14);
        if (arg11 > 0) {
            0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg3, 4, v0, 1, 0x1::option::none<u64>(), v1);
            hold(arg2, arg3, v2, 4, v0, 0x1::option::none<0x2::object::ID>(), 0, arg11, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::left(0x1::option::none<u64>(), 0), true, v1, arg14);
        };
        settled(arg3, v2, arg5, arg6, arg7, arg8, arg9, arg10, v8, v9, arg11);
        (v4, v5, v6, v7)
    }

    fun settled(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: HoldKey, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: u64, arg9: u64, arg10: u64) {
        let v0 = HoldSettled{
            purse_id      : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg0),
            target_kind   : arg1.target_kind,
            target_id     : arg1.target_id,
            lane          : arg1.lane,
            slot          : arg1.slot,
            period        : arg2,
            tx_count      : arg3,
            gas_spent     : arg4,
            gas_refunded  : arg5,
            gas_owed      : arg6,
            digests_hash  : arg7,
            charged_micro : arg8,
            platform_fee  : arg9,
            next_hold     : arg10,
        };
        0x2::event::emit_authenticated<HoldSettled>(v0);
    }

    fun sweep(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u64) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::take_lapsed(arg0, arg1);
        let v1 = 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg0);
        let v2 = 0;
        while (v2 < 0x1::vector::length<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Held>(&v0)) {
            let v3 = 0x1::vector::borrow<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Held>(&v0, v2);
            let v4 = HoldKey{
                target_kind : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::held_target_kind(v3),
                target_id   : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::held_target_id(v3),
                lane        : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::held_lane(v3),
                slot        : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::held_slot(v3),
            };
            let v5 = holds_mut(arg0);
            if (0x2::table::contains<HoldKey, Hold>(v5, v4)) {
                0x2::table::remove<HoldKey, Hold>(v5, v4);
            };
            let v6 = HoldReleased{
                purse_id     : v1,
                target_kind  : v4.target_kind,
                target_id    : v4.target_id,
                lane         : v4.lane,
                slot         : v4.slot,
                amount_micro : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::held_amount(v3),
                expired      : true,
            };
            0x2::event::emit_authenticated<HoldReleased>(v6);
            v2 = v2 + 1;
        };
    }

    fun take_hold(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: HoldKey, arg2: u64) : Hold {
        assert!(has_hold(arg0, arg1.target_kind, arg1.target_id, arg1.lane, arg1.slot), 30);
        let v0 = holds_mut(arg0);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::forget_hold(arg0, arg1.target_kind, arg1.target_id, arg1.lane, arg1.slot);
        0x2::table::remove<HoldKey, Hold>(v0, arg1)
    }

    fun use_period(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: HoldKey, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid_mut(arg0);
        let v1 = PeriodsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<PeriodsKey>(v0, v1)) {
            let v2 = PeriodsKey{dummy_field: false};
            0x2::dynamic_field::add<PeriodsKey, 0x2::table::Table<HoldKey, u64>>(v0, v2, 0x2::table::new<HoldKey, u64>(arg3));
        };
        let v3 = PeriodsKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<PeriodsKey, 0x2::table::Table<HoldKey, u64>>(v0, v3);
        let v5 = if (0x2::table::contains<HoldKey, u64>(v4, arg1)) {
            *0x2::table::borrow<HoldKey, u64>(v4, arg1)
        } else {
            0
        };
        assert!(arg2 > v5, 25);
        assert!(arg2 - v5 <= 1000, 26);
        if (0x2::table::contains<HoldKey, u64>(v4, arg1)) {
            *0x2::table::borrow_mut<HoldKey, u64>(v4, arg1) = arg2;
        } else {
            0x2::table::add<HoldKey, u64>(v4, arg1, arg2);
        };
    }

    // decompiled from Move bytecode v7
}

