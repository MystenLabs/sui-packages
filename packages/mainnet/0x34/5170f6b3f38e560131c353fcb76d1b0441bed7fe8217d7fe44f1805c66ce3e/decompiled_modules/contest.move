module 0x345170f6b3f38e560131c353fcb76d1b0441bed7fe8217d7fe44f1805c66ce3e::contest {
    struct OneVOneWitness has drop {
        dummy_field: bool,
    }

    struct OneVOneRegistry has key {
        id: 0x2::object::UID,
        version: u64,
        tournaments: 0x2::table::Table<0x2::object::ID, bool>,
    }

    struct OneVOneMigrated has copy, drop {
        registry_id: 0x2::object::ID,
        old_version: u64,
        new_version: u64,
    }

    struct OneVOneCreated has copy, drop {
        tournament_id: 0x2::object::ID,
        creator_account: 0x2::object::ID,
        entry_ticket: u64,
    }

    struct OneVOneJoined has copy, drop {
        tournament_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        entry_ticket: u64,
        team_funded: bool,
    }

    struct OneVOneSettled has copy, drop {
        tournament_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        team_funded: bool,
    }

    struct OneVOneResolved has copy, drop {
        tournament_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        resolution: u8,
        team_funded: bool,
    }

    struct OneVOneCancelled has copy, drop {
        tournament_id: 0x2::object::ID,
        reason: 0x1::string::String,
    }

    fun assert_alone(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament) {
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_count(arg0) == 1, 4);
    }

    fun assert_one_v_one(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament) {
        assert_version(arg0);
        assert!(0x2::table::contains<0x2::object::ID, bool>(&arg0.tournaments, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg1)), 2);
    }

    fun assert_seat_free(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament) {
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_count(arg0) < 2, 3);
    }

    fun assert_version(arg0: &OneVOneRegistry) {
        let v0 = arg0.version;
        assert!(v0 == 1 || v0 == 1 - 1, 5);
    }

    public fun cancel_1v1(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg5: 0x1::string::String, arg6: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::cancel_tournament(arg2, arg3, arg4, arg5, arg6);
        let v0 = OneVOneCancelled{
            tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg2),
            reason        : arg5,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneCancelled>(arg1, witness(), v0);
    }

    public fun create_1v1(arg0: &mut OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &0x2::clock::Clock, arg5: address, arg6: 0x2::object::ID, arg7: 0x1::string::String, arg8: vector<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Condition>, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_version(arg0);
        assert!(arg9 > 0, 1);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::create_tournament_crowdfunded_capped<OneVOneWitness>(arg2, witness(), arg1, arg3, arg4, arg5, arg6, 1, arg7, arg8, arg9, arg10, arg11, arg12, true, 2, arg13);
        0x2::table::add<0x2::object::ID, bool>(&mut arg0.tournaments, v0, true);
        let v1 = OneVOneCreated{
            tournament_id   : v0,
            creator_account : arg6,
            entry_ticket    : arg9,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneCreated>(arg2, witness(), v1);
        v0
    }

    fun emit_resolved(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg2: 0x2::object::ID, arg3: u8, arg4: bool) {
        let v0 = OneVOneResolved{
            tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg1),
            account_id    : arg2,
            resolution    : arg3,
            team_funded   : arg4,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneResolved>(arg0, witness(), v0);
    }

    public fun forfeit_1v1(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: 0x2::object::ID, arg5: &0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg3);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::forfeit_participant(arg1, arg3, arg4, arg5);
        emit_resolved(arg2, arg3, arg4, 0, false);
    }

    public fun forfeit_1v1_team(arg0: &OneVOneRegistry, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &0x2::clock::Clock, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg7: 0x2::object::ID, arg8: &0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg6);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::contest::forfeit_participant_team(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        emit_resolved(arg2, arg6, arg7, 0, true);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = OneVOneRegistry{
            id          : 0x2::object::new(arg0),
            version     : 1,
            tournaments : 0x2::table::new<0x2::object::ID, bool>(arg0),
        };
        0x2::transfer::share_object<OneVOneRegistry>(v0);
    }

    public fun join_1v1(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &0x2::clock::Clock, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg8: 0x1::string::String, arg9: 0x1::option::Option<0x1::string::String>, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg5);
        assert_seat_free(arg5);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::join_tournament_personal(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14);
        let v0 = OneVOneJoined{
            tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg5),
            account_id    : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6),
            entry_ticket  : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::entry_ticket(arg5),
            team_funded   : false,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneJoined>(arg2, witness(), v0);
    }

    public fun join_1v1_team(arg0: &OneVOneRegistry, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &0x2::clock::Clock, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg6: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg8: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg9: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg10: 0x1::string::String, arg11: u64, arg12: u64, arg13: vector<u8>, arg14: vector<u8>, arg15: &mut 0x2::tx_context::TxContext) : u64 {
        assert_one_v_one(arg0, arg7);
        assert_seat_free(arg7);
        let v0 = 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::contest::enter_tournament_team(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        let v1 = OneVOneJoined{
            tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg7),
            account_id    : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg8),
            entry_ticket  : v0,
            team_funded   : true,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneJoined>(arg2, witness(), v1);
        v0
    }

    public fun leave_1v1(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg4);
        assert_alone(arg4);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::leave_tournament(arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        emit_resolved(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg5), 1, false);
    }

    public fun leave_1v1_team(arg0: &OneVOneRegistry, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &0x2::clock::Clock, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg6: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg8: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg9: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg7);
        assert_alone(arg7);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::contest::leave_tournament_team(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        emit_resolved(arg2, arg7, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg8), 1, true);
    }

    public fun migrate(arg0: &mut OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg2, arg3);
        let v0 = arg0.version;
        assert!(v0 < 1, 6);
        arg0.version = 1;
        let v1 = OneVOneMigrated{
            registry_id : 0x2::object::id<OneVOneRegistry>(arg0),
            old_version : v0,
            new_version : 1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneMigrated>(arg1, witness(), v1);
    }

    public fun refund_1v1(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg3);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::refund_participant(arg1, arg3, arg4, arg5);
        emit_resolved(arg2, arg3, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4), 3, false);
    }

    public fun refund_1v1_team(arg0: &OneVOneRegistry, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &0x2::clock::Clock, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg7: 0x2::object::ID, arg8: &0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg6);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::contest::refund_participant_team(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        emit_resolved(arg2, arg6, arg7, 3, true);
    }

    public fun settle_1v1(arg0: &OneVOneRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg6: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg3);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::distribute_prize_personal(arg1, arg2, arg3, arg4, arg5, arg6);
        let v0 = OneVOneSettled{
            tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3),
            account_id    : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4),
            team_funded   : false,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneSettled>(arg2, witness(), v0);
    }

    public fun settle_1v1_team(arg0: &OneVOneRegistry, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &0x2::clock::Clock, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg8: &mut 0x2::tx_context::TxContext) {
        assert_one_v_one(arg0, arg6);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::contest::distribute_prize_team(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        let v0 = OneVOneSettled{
            tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg6),
            account_id    : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg7),
            team_funded   : true,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<OneVOneWitness, OneVOneSettled>(arg2, witness(), v0);
    }

    public(friend) fun witness() : OneVOneWitness {
        OneVOneWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

