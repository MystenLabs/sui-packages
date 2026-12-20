module 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::settlement {
    struct TreasuryKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PurseTreasuryKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct Treasury has copy, drop, store {
        to: address,
        share_bps: u64,
    }

    struct AgentChargeRevocationsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AgentChargeRevocations has store {
        revoked: 0x2::vec_set::VecSet<0x2::object::ID>,
    }

    struct ChargeKey has copy, drop, store {
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        kind: u8,
        slot: u64,
        period: u64,
    }

    struct TreasurySet has copy, drop {
        to: address,
        share_bps: u64,
    }

    struct PurseTreasuryCredited has copy, drop {
        purse_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct PurseTreasuryCollected has copy, drop {
        purse_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        amount: u64,
    }

    struct AgentChargeRevocationSet has copy, drop {
        id: 0x2::object::ID,
        revoked: bool,
    }

    struct Settled has copy, drop {
        kind: u8,
        purse_id: 0x2::object::ID,
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        node: u64,
        operator: address,
        earnings_purse: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        enclave: address,
        attested: bool,
        period: u64,
        units: u64,
        price: u64,
        due: u64,
        paid: u64,
        unpaid: u64,
        platform_fee: u64,
    }

    struct Charged has copy, drop {
        kind: u8,
        purse_id: 0x2::object::ID,
        target_kind: u8,
        target_id: 0x2::object::ID,
        lane: u8,
        slot: u64,
        period: u64,
        due_micro: u64,
        net: u64,
        platform_fee: u64,
        coin: 0x1::type_name::TypeName,
    }

    fun admit_run<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::Providers, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg4: u64, arg5: u64, arg6: u64, arg7: &0x1::string::String, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: &0x2::clock::Clock, arg15: &0x2::tx_context::TxContext) : (u64, bool, u64, u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::assert_accepted<T0>(arg0);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg15);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_trusted(arg1, v0, arg14), 1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key(arg1, v0);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_node(&v1);
        let v3 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg1, v2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_kind(&v3) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::kind_intelligence(), 1);
        assert!(0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse>(arg3) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_purse(&v3), 1);
        let v4 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_attested(arg1, v0);
        let v5 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::is_platform_operator(arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_operator(&v3));
        assert!(v4 || v5, 1);
        let v6 = if (arg4 > 0) {
            loop_due(arg1, &v3, arg4, arg5)
        } else {
            0
        };
        let v7 = 0;
        let v8 = if (arg8 > 0) {
            true
        } else if (arg9 > 0) {
            true
        } else if (arg10 > 0) {
            true
        } else if (arg11 > 0) {
            true
        } else {
            arg12 > 0
        };
        if (v8) {
            assert!(v5, 1);
            let v9 = treasury_to(arg0);
            assert!(0x1::option::is_some<address>(&v9), 21);
            v7 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::price(arg2, arg6, arg7, arg8, arg9, arg10, arg11, arg12), arg13);
        };
        assert!(v6 > 0 || v7 > 0, 2);
        (v2, v4, v6, v7)
    }

    fun assert_agent_live(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent) {
        assert!(!0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::is_removed(arg1) && !is_agent_charge_revoked(arg0, 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg1)), 22);
    }

    fun assert_minutes_node(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u64) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::grant_admits_node(arg0, arg1, arg2, arg3, true, 0), 1);
    }

    fun available<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: u64, arg3: u64, arg4: u64) : u64 {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(arg2, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(arg3, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_micro(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::spendable<T0>(arg0, arg1, arg4), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0))))
    }

    fun begin_charge<T0: drop, T1>(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: u8, arg3: u64, arg4: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg1);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_charger<T0>(arg0, arg2);
        assert!(arg2 < 64 && 1 << arg2 & arg3 != 0, 1);
        assert!(arg4 > 0, 2);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::assert_accepted<T1>(arg1);
    }

    public fun charge_agent_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = charge_agent_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        credit_purse_treasury<T1>(arg2, arg4, v1);
        v0
    }

    public fun charge_agent_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>) {
        begin_charge<T0, T1>(arg1, arg2, arg5, 1 << 4, arg8);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg3);
        assert_agent_live(arg2, arg3);
        let v1 = 0x2::clock::timestamp_ms(arg9);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg4, 3, v0, 16, 0x1::option::none<u64>(), v1);
        assert_minutes_node(arg4, 3, v0, arg6);
        use_charge_period(arg4, 3, v0, 16, arg5, arg6, arg7, arg10);
        finish_charge<T1>(arg2, arg4, 3, v0, 0x1::option::none<0x2::object::ID>(), 3, v0, 16, arg5, arg6, arg7, arg8, v1)
    }

    public fun charge_group_agent_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg7: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg8: u8, arg9: u8, arg10: u8, arg11: 0x1::option::Option<address>, arg12: u64, arg13: u64, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = charge_group_agent_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16);
        credit_purse_treasury<T1>(arg2, arg7, v1);
        v0
    }

    public fun charge_group_agent_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg7: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg8: u8, arg9: u8, arg10: u8, arg11: 0x1::option::Option<address>, arg12: u64, arg13: u64, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>) {
        begin_charge<T0, T1>(arg1, arg2, arg10, 1 << 7, arg14);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg6);
        assert_agent_live(arg2, arg6);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::serves(arg3, arg4, arg5, arg6), 1);
        use_charge_period(arg7, 3, v0, 16, arg10, arg12, arg13, arg16);
        group_charge<T1>(arg1, arg2, arg3, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, 3, v0, arg15, arg16)
    }

    public fun charge_group_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u8, arg7: u8, arg8: 0x1::option::Option<address>, arg9: u64, arg10: u64, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = charge_group_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
        credit_purse_treasury<T1>(arg2, arg4, v1);
        v0
    }

    public fun charge_group_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg5: u8, arg6: u8, arg7: u8, arg8: 0x1::option::Option<address>, arg9: u64, arg10: u64, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>) {
        begin_charge<T0, T1>(arg1, arg2, arg7, 1 << 5, arg11);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        use_charge_period(arg4, 1, v0, arg6, arg7, arg9, arg10, arg13);
        group_charge<T1>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, 1, v0, arg12, arg13)
    }

    public fun charge_self_for<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u8, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        let (v0, v1) = charge_self_for_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        credit_purse_treasury<T1>(arg2, arg3, v1);
        v0
    }

    public fun charge_self_for_v2<T0: drop, T1>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u8, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T1>) {
        begin_charge<T0, T1>(arg1, arg2, arg4, 1 << 5, arg7);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::is_account(arg3), 1);
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::controller_id(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg8);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg3, 4, v0, 1, 0x1::option::none<u64>(), v1);
        use_charge_period(arg3, 4, v0, 1, arg4, arg5, arg6, arg9);
        finish_charge<T1>(arg2, arg3, 4, v0, 0x1::option::none<0x2::object::ID>(), 4, v0, 1, arg4, arg5, arg6, arg7, v1)
    }

    public(friend) entry fun collect_purse_treasury<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg3: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault) : u64 {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = purse_treasury_share<T0>(arg2);
        if (v0 == 0) {
            return 0
        };
        assert!(treasury_to(arg0) == 0x1::option::some<address>(0x2::object::id_address<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault>(arg3)), 21);
        let v1 = PurseTreasuryKey<T0>{dummy_field: false};
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::deposit_treasury_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness, T0>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg1, arg3, 0x2::dynamic_field::remove<PurseTreasuryKey<T0>, 0x2::balance::Balance<T0>>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid_mut(arg2), v1));
        let v2 = PurseTreasuryCollected{
            purse_id : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2),
            coin     : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
            amount   : v0,
        };
        0x2::event::emit<PurseTreasuryCollected>(v2);
        v0
    }

    public(friend) fun credit_purse_treasury<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: 0x2::balance::Balance<T0>) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::balance::value<T0>(&arg2);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T0>(arg2);
            return
        };
        let v1 = treasury_to(arg0);
        assert!(0x1::option::is_some<address>(&v1), 21);
        let v2 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid_mut(arg1);
        let v3 = PurseTreasuryKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<PurseTreasuryKey<T0>>(v2, v3)) {
            let v4 = PurseTreasuryKey<T0>{dummy_field: false};
            0x2::balance::join<T0>(0x2::dynamic_field::borrow_mut<PurseTreasuryKey<T0>, 0x2::balance::Balance<T0>>(v2, v4), arg2);
        } else {
            let v5 = PurseTreasuryKey<T0>{dummy_field: false};
            0x2::dynamic_field::add<PurseTreasuryKey<T0>, 0x2::balance::Balance<T0>>(v2, v5, arg2);
        };
        let v6 = PurseTreasuryCredited{
            purse_id : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg1),
            coin     : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
            amount   : v0,
        };
        0x2::event::emit<PurseTreasuryCredited>(v6);
    }

    public fun debit_agent_compute() : u8 {
        2
    }

    public fun debit_agent_gas() : u8 {
        3
    }

    public fun debit_agent_workbench() : u8 {
        4
    }

    public fun debit_compute() : u8 {
        0
    }

    public fun debit_gas() : u8 {
        1
    }

    public fun debit_group_agent_compute() : u8 {
        8
    }

    public fun debit_group_agent_run() : u8 {
        6
    }

    public fun debit_group_workbench() : u8 {
        7
    }

    public fun debit_storage() : u8 {
        5
    }

    public fun default_platform_fee_bps() : u64 {
        500
    }

    fun finish_charge<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg2: u8, arg3: 0x2::object::ID, arg4: 0x1::option::Option<0x2::object::ID>, arg5: u8, arg6: 0x2::object::ID, arg7: u8, arg8: u8, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::room(arg1, arg2, arg3, arg4, arg12) >= arg11, 3);
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(arg11, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0));
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::spendable<T0>(arg0, arg1, arg12) >= v0, 3);
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::take_funds<T0>(arg1, v0);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::record_debit(arg1, arg2, arg3, arg4, arg11, arg12);
        let v2 = &mut v1;
        let v3 = take_fee_balance<T0>(arg0, v2);
        let v4 = Charged{
            kind         : arg8,
            purse_id     : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg1),
            target_kind  : arg5,
            target_id    : arg6,
            lane         : arg7,
            slot         : arg9,
            period       : arg10,
            due_micro    : arg11,
            net          : 0x2::balance::value<T0>(&v1),
            platform_fee : 0x2::balance::value<T0>(&v3),
            coin         : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
        };
        0x2::event::emit_authenticated<Charged>(v4);
        (v1, v3)
    }

    fun group_charge<T0>(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: u8, arg5: u8, arg6: u8, arg7: 0x1::option::Option<address>, arg8: u64, arg9: u64, arg10: u64, arg11: u8, arg12: 0x2::object::ID, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg2, arg4);
        let v1 = 0x2::clock::timestamp_ms(arg13);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::assert_settle_payer(arg2, arg5, arg3, arg4, arg7);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg3, arg4, v0, arg5, 0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg2)), v1);
        if (arg11 == 3) {
            assert_minutes_node(arg3, arg4, v0, arg8);
        };
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::assert_room(arg2, arg5, arg7, arg10, v1);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::record(arg0, arg2, arg5, arg7, arg10, v1, arg14);
        let v2 = if (arg11 == 3) {
            16
        } else {
            arg5
        };
        finish_charge<T0>(arg1, arg3, arg4, v0, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2)), arg11, arg12, v2, arg6, arg8, arg9, arg10, v1)
    }

    public fun is_agent_charge_revoked(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: 0x2::object::ID) : bool {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid(arg0);
        let v1 = AgentChargeRevocationsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<AgentChargeRevocationsKey>(v0, v1)) {
            let v3 = AgentChargeRevocationsKey{dummy_field: false};
            0x2::vec_set::contains<0x2::object::ID>(&0x2::dynamic_field::borrow<AgentChargeRevocationsKey, AgentChargeRevocations>(v0, v3).revoked, &arg1)
        } else {
            false
        }
    }

    public fun last_charge_period(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u8, arg5: u64) : u64 {
        let v0 = ChargeKey{
            target_kind : arg1,
            target_id   : arg2,
            lane        : arg3,
            kind        : arg4,
            slot        : arg5,
            period      : 0,
        };
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid(arg0);
        if (0x2::dynamic_field::exists<ChargeKey>(v1, v0)) {
            *0x2::dynamic_field::borrow<ChargeKey, u64>(v1, v0)
        } else {
            0
        }
    }

    fun listed_scope(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: u8, arg2: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg3: u64) : u8 {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::lane_payers(arg0, arg1);
        let v1 = 0x1::option::none<u8>();
        let v2 = 0;
        while (v2 < 0x1::vector::length<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::PayerEntry>(&v0)) {
            let v3 = 0x1::vector::borrow<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::PayerEntry>(&v0, v2);
            if (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::entry_purse_id(v3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2))) {
                let v4 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::entry_scope_kind(v3);
                if (0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::grant_live(arg2, v4, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg0, v4), arg1, 0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg0)), arg3)) {
                    return v4
                };
                if (0x1::option::is_none<u8>(&v1)) {
                    v1 = 0x1::option::some<u8>(v4);
                };
            };
            v2 = v2 + 1;
        };
        0x1::option::destroy_with_default<u8>(v1, 1)
    }

    fun loop_due(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Node, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg2 > 0) {
            if (arg2 <= 1000000000000) {
                arg3 > 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        assert!(arg3 <= 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_price(arg1), 24);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::price_cap(arg0);
        assert!(v1 == 0 || arg3 <= v1, 24);
        let v2 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::micro_down((arg2 as u128) * (arg3 as u128));
        assert!(v2 > 0, 2);
        v2
    }

    public fun max_period_step() : u64 {
        1000
    }

    public fun max_platform_fee_bps() : u64 {
        1000
    }

    public fun max_units() : u64 {
        1000000000000
    }

    fun pay_run<T0>(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg3: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: u8, arg6: 0x2::object::ID, arg7: 0x1::option::Option<0x2::object::ID>, arg8: u8, arg9: 0x2::object::ID, arg10: u8, arg11: u64, arg12: bool, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u64, arg18: u64, arg19: u64, arg20: &0x2::tx_context::TxContext) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg1);
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::take_funds<T0>(arg2, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(arg18, v0));
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::record_debit(arg2, arg5, arg6, arg7, arg18, arg19);
        let v2 = arg18 - 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(arg16, arg18);
        let v3 = 0x2::balance::split<T0>(&mut v1, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(v2, v0));
        if (0x2::balance::value<T0>(&v3) > 0) {
            let v4 = treasury_to(arg1);
            assert!(0x1::option::is_some<address>(&v4), 21);
        };
        let v5 = &mut v1;
        let v6 = take_fee_balance<T0>(arg1, v5);
        0x2::balance::join<T0>(&mut v3, v6);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::credit_treasury_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness, T0>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg0, arg3, v3);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::credit_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness, T0>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg0, arg3, v1);
        let v7 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::sat_add(arg16, arg17);
        let v8 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg4, arg11);
        let v9 = Settled{
            kind           : arg8,
            purse_id       : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg2),
            target_kind    : 3,
            target_id      : arg9,
            lane           : arg10,
            node           : arg11,
            operator       : 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_operator(&v8),
            earnings_purse : 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse>(arg3),
            coin           : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
            enclave        : 0x2::tx_context::sender(arg20),
            attested       : arg12,
            period         : arg13,
            units          : arg14,
            price          : arg15,
            due            : v7,
            paid           : arg18,
            unpaid         : v7 - arg18,
            platform_fee   : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_micro(0x2::balance::value<T0>(&v6), v0) + v2,
        };
        0x2::event::emit_authenticated<Settled>(v9);
    }

    public fun platform_fee_bps(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig) : u64 {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid(arg0);
        let v1 = TreasuryKey{dummy_field: false};
        if (0x2::dynamic_field::exists<TreasuryKey>(v0, v1)) {
            let v3 = TreasuryKey{dummy_field: false};
            0x2::dynamic_field::borrow<TreasuryKey, Treasury>(v0, v3).share_bps
        } else {
            500
        }
    }

    public fun purse_treasury_share<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse) : u64 {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid(arg0);
        let v1 = PurseTreasuryKey<T0>{dummy_field: false};
        if (0x2::dynamic_field::exists<PurseTreasuryKey<T0>>(v0, v1)) {
            let v3 = PurseTreasuryKey<T0>{dummy_field: false};
            0x2::balance::value<T0>(0x2::dynamic_field::borrow<PurseTreasuryKey<T0>, 0x2::balance::Balance<T0>>(v0, v3))
        } else {
            0
        }
    }

    fun put_treasury(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: Treasury) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid_mut(arg0);
        let v1 = TreasuryKey{dummy_field: false};
        if (0x2::dynamic_field::exists<TreasuryKey>(v0, v1)) {
            let v2 = TreasuryKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<TreasuryKey, Treasury>(v0, v2) = arg1;
        } else {
            let v3 = TreasuryKey{dummy_field: false};
            0x2::dynamic_field::add<TreasuryKey, Treasury>(v0, v3, arg1);
        };
        let v4 = TreasurySet{
            to        : arg1.to,
            share_bps : arg1.share_bps,
        };
        0x2::event::emit_authenticated<TreasurySet>(v4);
    }

    fun revoke(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: 0x2::object::ID, arg2: bool) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid_mut(arg0);
        let v1 = AgentChargeRevocationsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<AgentChargeRevocationsKey>(v0, v1)) {
            let v2 = AgentChargeRevocationsKey{dummy_field: false};
            let v3 = AgentChargeRevocations{revoked: 0x2::vec_set::empty<0x2::object::ID>()};
            0x2::dynamic_field::add<AgentChargeRevocationsKey, AgentChargeRevocations>(v0, v2, v3);
        };
        let v4 = AgentChargeRevocationsKey{dummy_field: false};
        let v5 = &mut 0x2::dynamic_field::borrow_mut<AgentChargeRevocationsKey, AgentChargeRevocations>(v0, v4).revoked;
        if (arg2 && !0x2::vec_set::contains<0x2::object::ID>(v5, &arg1)) {
            0x2::vec_set::insert<0x2::object::ID>(v5, arg1);
        };
        if (!arg2 && 0x2::vec_set::contains<0x2::object::ID>(v5, &arg1)) {
            0x2::vec_set::remove<0x2::object::ID>(v5, &arg1);
        };
        let v6 = AgentChargeRevocationSet{
            id      : arg1,
            revoked : arg2,
        };
        0x2::event::emit_authenticated<AgentChargeRevocationSet>(v6);
    }

    public(friend) entry fun set_agent_charge_revoked(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: 0x2::object::ID, arg3: bool) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        revoke(arg0, arg2, arg3);
    }

    public(friend) entry fun set_treasury(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault, arg3: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        assert!(arg3 <= 1000, 20);
        let v0 = Treasury{
            to        : 0x2::object::id_address<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::TreasuryVault>(arg2),
            share_bps : arg3,
        };
        put_treasury(arg0, v0);
    }

    public(friend) entry fun settle_agent_run<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::Providers, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg6: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: 0x1::string::String, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u64, arg18: &0x2::clock::Clock, arg19: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg2);
        assert_agent_live(arg0, arg2);
        let (v1, v2, v3, v4) = admit_run<T0>(arg0, arg5, arg4, arg6, arg8, arg9, arg10, &arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19);
        let v5 = 0x2::clock::timestamp_ms(arg18);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg3, 3, v0, 16, 0x1::option::none<u64>(), v5);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::grant_admits_node(arg3, 3, v0, v1, v2, arg9), 1);
        use_charge_period(arg3, 3, v0, 16, 2, v1, arg7, arg19);
        let v6 = available<T0>(arg0, arg3, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::sat_add(v3, v4), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::room(arg3, 3, v0, 0x1::option::none<0x2::object::ID>(), v5), v5);
        pay_run<T0>(arg1, arg0, arg3, arg6, arg5, 3, v0, 0x1::option::none<0x2::object::ID>(), 2, v0, 16, v1, v2, arg7, arg8, arg9, v3, v4, v6, v5, arg19);
    }

    public(friend) entry fun settle_compute<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg6: u8, arg7: u8, arg8: 0x1::option::Option<address>, arg9: u64, arg10: u64, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::assert_accepted<T0>(arg0);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg4);
        assert!(arg7 != 16, 9);
        assert!(0x1::option::is_some<address>(&arg8) == arg7 == 1, 33);
        let v0 = 0x2::tx_context::sender(arg13);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg2, arg4, v0, arg12), 1);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key(arg4, v0);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_node(&v1);
        let v3 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg4, v2);
        let v4 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_attested(arg4, v0);
        assert!(0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse>(arg5) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_purse(&v3), 1);
        let v5 = loop_due(arg4, &v3, arg10, arg11);
        let v6 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2);
        let v7 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg2, arg6);
        let v8 = 0x2::clock::timestamp_ms(arg12);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::assert_payer(arg2, arg7, arg3, arg6, arg8);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg3, arg6, v7, arg7, 0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg2)), v8);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::grant_admits_node(arg3, arg6, v7, v2, v4, arg11), 1);
        let v9 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::max_price(arg2, arg7);
        assert!(v9 == 0 || arg11 <= v9, 24);
        use_group_period(arg1, arg2, arg7, v2, arg9, arg13);
        let v10 = available<T0>(arg0, arg3, v5, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::room(arg3, arg6, v7, 0x1::option::some<0x2::object::ID>(v6), v8), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::room(arg2, arg7, arg8, v8)), v8);
        let v11 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::take_funds<T0>(arg3, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units(v10, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0)));
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::record_debit(arg3, arg6, v7, 0x1::option::some<0x2::object::ID>(v6), v10, v8);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::record(arg1, arg2, arg7, arg8, v10, v8, arg13);
        let v12 = &mut v11;
        let v13 = take_fee_balance<T0>(arg0, v12);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::credit_treasury_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness, T0>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg1, arg5, v13);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::credit_for<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::BillingWitness, T0>(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::witness::w(), arg1, arg5, v11);
        let v14 = Settled{
            kind           : 0,
            purse_id       : 0x2::object::id<0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse>(arg3),
            target_kind    : 1,
            target_id      : v6,
            lane           : arg7,
            node           : v2,
            operator       : 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_operator(&v3),
            earnings_purse : 0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse>(arg5),
            coin           : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::name<T0>(),
            enclave        : v0,
            attested       : v4,
            period         : arg9,
            units          : arg10,
            price          : arg11,
            due            : v5,
            paid           : v10,
            unpaid         : v5 - v10,
            platform_fee   : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_micro(0x2::balance::value<T0>(&v13), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0)),
        };
        0x2::event::emit_authenticated<Settled>(v14);
    }

    public(friend) entry fun settle_group_agent_compute<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: 0x1::option::Option<address>, arg7: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg9: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg10: u64, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::assert_accepted<T0>(arg0);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg8);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg2);
        let v1 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        assert_agent_live(arg0, arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::serves(arg3, arg4, arg5, arg2), 1);
        let v2 = 0x2::tx_context::sender(arg14);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg3, arg8, v2, arg13), 1);
        let v3 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key(arg8, v2);
        let v4 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_node(&v3);
        let v5 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg8, v4);
        let v6 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_attested(arg8, v2);
        assert!(0x2::object::id<0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse>(arg9) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_purse(&v5), 1);
        let v7 = loop_due(arg8, &v5, arg11, arg12);
        let v8 = 0x2::clock::timestamp_ms(arg13);
        let v9 = listed_scope(arg3, 16, arg7, v8);
        let v10 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg3, v9);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::assert_settle_payer(arg3, 16, arg7, v9, arg6);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg7, v9, v10, 16, 0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg3)), v8);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::grant_admits_node(arg7, v9, v10, v4, v6, arg12), 1);
        let v11 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::max_price(arg3, 16);
        assert!(v11 == 0 || arg12 <= v11, 24);
        use_charge_period(arg7, 3, v0, 16, 8, v4, arg10, arg14);
        let v12 = available<T0>(arg0, arg7, v7, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::room(arg7, v9, v10, 0x1::option::some<0x2::object::ID>(v1), v8), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::room(arg3, 16, arg6, v8)), v8);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::record(arg1, arg3, 16, arg6, v12, v8, arg14);
        pay_run<T0>(arg1, arg0, arg7, arg9, arg8, v9, v10, 0x1::option::some<0x2::object::ID>(v1), 8, v0, 16, v4, v6, arg10, arg11, arg12, v7, 0, v12, v8, arg14);
    }

    public(friend) entry fun settle_group_agent_run<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent, arg3: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: u8, arg7: 0x1::option::Option<address>, arg8: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::providers::Providers, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg11: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::earnings_purse::EarningsPurse, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: 0x1::string::String, arg17: u64, arg18: u64, arg19: u64, arg20: u64, arg21: u64, arg22: u64, arg23: &0x2::clock::Clock, arg24: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg0);
        let v0 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::Agent>(arg2);
        let v1 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        assert!(arg6 == 16, 9);
        assert_agent_live(arg0, arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::agents::serves(arg3, arg4, arg5, arg2), 1);
        let (v2, v3, v4, v5) = admit_run<T0>(arg0, arg10, arg9, arg11, arg13, arg14, arg15, &arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23, arg24);
        let v6 = 0x2::clock::timestamp_ms(arg23);
        let v7 = listed_scope(arg3, arg6, arg8, v6);
        let v8 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::scope_id(arg3, v7);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::assert_settle_payer(arg3, arg6, arg8, v7, arg7);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::assert_grant_live(arg8, v7, v8, arg6, 0x1::option::some<u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner_epoch(arg3)), v6);
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::grant_admits_node(arg8, v7, v8, v2, v3, arg14), 1);
        let v9 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::max_price(arg3, arg6);
        assert!(v9 == 0 || arg14 <= v9, 24);
        use_charge_period(arg8, 3, v0, 16, 6, v2, arg12, arg24);
        let v10 = available<T0>(arg0, arg8, 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::sat_add(v4, v5), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::min(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::room(arg8, v7, v8, 0x1::option::some<0x2::object::ID>(v1), v6), 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::room(arg3, arg6, arg7, v6)), v6);
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::record(arg1, arg3, arg6, arg7, v10, v6, arg24);
        pay_run<T0>(arg1, arg0, arg8, arg11, arg10, v7, v8, 0x1::option::some<0x2::object::ID>(v1), 6, v0, 16, v2, v3, arg12, arg13, arg14, v4, v5, v10, v6, arg24);
    }

    fun take_fee_balance<T0>(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg1: &mut 0x2::balance::Balance<T0>) : 0x2::balance::Balance<T0> {
        let v0 = treasury_to(arg0);
        if (0x1::option::is_none<address>(&v0)) {
            return 0x2::balance::zero<T0>()
        };
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::scale<T0>(arg0);
        let v2 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_units((((0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::coins::to_micro(0x2::balance::value<T0>(arg1), v1) as u128) * (platform_fee_bps(arg0) as u128) / (10000 as u128)) as u64), v1);
        if (v2 > 0) {
            0x2::balance::split<T0>(arg1, v2)
        } else {
            0x2::balance::zero<T0>()
        }
    }

    public fun treasury_to(arg0: &0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig) : 0x1::option::Option<address> {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::uid(arg0);
        let v1 = TreasuryKey{dummy_field: false};
        if (0x2::dynamic_field::exists<TreasuryKey>(v0, v1)) {
            let v3 = TreasuryKey{dummy_field: false};
            0x1::option::some<address>(0x2::dynamic_field::borrow<TreasuryKey, Treasury>(v0, v3).to)
        } else {
            0x1::option::none<address>()
        }
    }

    fun use_charge_period(arg0: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::Purse, arg1: u8, arg2: 0x2::object::ID, arg3: u8, arg4: u8, arg5: u64, arg6: u64, arg7: &0x2::tx_context::TxContext) {
        let v0 = ChargeKey{
            target_kind : arg1,
            target_id   : arg2,
            lane        : arg3,
            kind        : arg4,
            slot        : arg5,
            period      : 0,
        };
        let v1 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::purse::uid_mut(arg0);
        let v2 = if (0x2::dynamic_field::exists<ChargeKey>(v1, v0)) {
            *0x2::dynamic_field::borrow<ChargeKey, u64>(v1, v0)
        } else {
            0
        };
        assert!(arg6 > v2, 25);
        assert!(arg6 - v2 <= 1000, 26);
        if (0x2::dynamic_field::exists<ChargeKey>(v1, v0)) {
            *0x2::dynamic_field::borrow_mut<ChargeKey, u64>(v1, v0) = arg6;
        } else {
            0x2::dynamic_field::add<ChargeKey, u64>(v1, v0, arg6);
        };
    }

    fun use_group_period(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: u8, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::group_policy::use_period(arg0, arg1, arg2, arg3, arg4, 1000, arg5);
        assert!(v0 != 1, 25);
        assert!(v0 != 2, 26);
    }

    // decompiled from Move bytecode v7
}

