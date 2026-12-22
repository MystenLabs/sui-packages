module 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet {
    struct ManagersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MembersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StatsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DisputePenaltyKey has copy, drop, store {
        challenge_id: 0x2::object::ID,
    }

    struct TeamStats has copy, drop, store {
        challenges_entered: u64,
        challenges_won: u64,
        challenges_lost: u64,
        tournaments_entered: u64,
        tournaments_settled: u64,
        contests_forfeited: u64,
        contests_voided: u64,
        disputes_accepted: u64,
    }

    struct TeamWallet has key {
        id: 0x2::object::UID,
        team_id: 0x1::string::String,
        handle: 0x1::string::String,
        balance: u64,
        outstanding: u64,
        creator_account: 0x2::object::ID,
        state: u8,
        officer_daily_limit: u64,
        day: u64,
        spent_today: u64,
        sponsor_accept: bool,
        last_activity_ms: u64,
        reputation: u64,
        reputation_negative: u64,
        idle_threshold_ms: u64,
    }

    struct TeamWalletCreated has copy, drop {
        team_id: 0x1::string::String,
        handle: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        creator_account: 0x2::object::ID,
        managers: vector<0x2::object::ID>,
        members: vector<0x2::object::ID>,
        officer_daily_limit: u64,
        sponsor_accept: bool,
        idle_threshold_ms: u64,
        balance: u64,
    }

    struct TeamDeposit has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        donor_account: 0x2::object::ID,
        amount: u64,
        new_balance: u64,
    }

    struct TeamMemberDeposit has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        member_account: 0x2::object::ID,
        amount: u64,
        new_balance: u64,
    }

    struct TeamTransferOut has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        actor_account: 0x2::object::ID,
        recipient_account: 0x2::object::ID,
        amount: u64,
        new_balance: u64,
        new_spent_today: u64,
    }

    struct TeamDisband has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        actor_account: 0x2::object::ID,
        recipients: vector<address>,
        amounts: vector<u64>,
        new_balance: u64,
    }

    struct TeamPolicyChanged has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        actor_account: 0x2::object::ID,
        managers: vector<0x2::object::ID>,
        members: vector<0x2::object::ID>,
        officer_daily_limit: u64,
        sponsor_accept: bool,
        idle_threshold_ms: u64,
    }

    struct TeamReputationChanged has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        delta: u64,
        is_reward: bool,
        new_reputation: u64,
        new_reputation_negative: u64,
    }

    struct TeamMarkedIdle has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        marked_by: address,
        last_activity_ms: u64,
        idle_threshold_ms: u64,
    }

    struct TeamSuperAdminDisband has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        admin_account: 0x2::object::ID,
        recipients: vector<address>,
        amounts: vector<u64>,
        new_balance: u64,
    }

    struct TeamAchievementReceived has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        achievement_id: 0x2::object::ID,
    }

    public(friend) fun adjust_team_rep(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut TeamWallet, arg2: u64, arg3: bool) {
        if (arg2 == 0) {
            return
        };
        if (arg3) {
            arg1.reputation = arg1.reputation + arg2;
        } else {
            arg1.reputation_negative = arg1.reputation_negative + arg2;
        };
        let v0 = TeamReputationChanged{
            team_id                 : arg1.team_id,
            wallet_id               : 0x2::object::id<TeamWallet>(arg1),
            delta                   : arg2,
            is_reward               : arg3,
            new_reputation          : arg1.reputation,
            new_reputation_negative : arg1.reputation_negative,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamReputationChanged>(arg0, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v0);
    }

    fun assert_disbandable(arg0: &TeamWallet) {
        assert!(arg0.state != 2 || arg0.balance > 0, 1);
        assert!(arg0.outstanding == 0, 7);
    }

    fun assert_distribution(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg1: &vector<address>, arg2: &vector<u64>, arg3: u64) {
        let v0 = 0x1::vector::length<address>(arg1);
        assert!(v0 == 0x1::vector::length<u64>(arg2), 8);
        assert!(v0 > 0 || arg3 == 0, 14);
        let v1 = 0;
        let v2 = 0x2::vec_set::empty<address>();
        let v3 = 0;
        while (v3 < v0) {
            let v4 = *0x1::vector::borrow<u64>(arg2, v3);
            assert!(v4 > 0, 2);
            let v5 = *0x1::vector::borrow<address>(arg1, v3);
            assert!(!0x2::vec_set::contains<address>(&v2, &v5), 9);
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg0, v5);
            0x2::vec_set::insert<address>(&mut v2, v5);
            let v6 = 0x1::u64::checked_add(v1, v4);
            assert!(0x1::option::is_some<u64>(&v6), 8);
            v1 = v1 + v4;
            v3 = v3 + 1;
        };
        assert!(v1 == arg3, 8);
    }

    public(friend) fun assert_financial_authority(arg0: &TeamWallet, arg1: 0x2::object::ID) {
        assert!(is_owner(arg0, arg1) || is_manager(arg0, arg1), 17);
    }

    public(friend) fun assert_not_disbanded(arg0: &TeamWallet) {
        assert!(arg0.state != 2, 1);
    }

    fun assert_roster_size(arg0: 0x2::object::ID, arg1: &vector<0x2::object::ID>, arg2: &vector<0x2::object::ID>) {
        assert!(0x1::vector::length<0x2::object::ID>(arg1) <= 50 && 0x1::vector::length<0x2::object::ID>(arg2) <= 50, 24);
        let v0 = 0x2::vec_set::singleton<0x2::object::ID>(arg0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::object::ID>(arg1)) {
            let v2 = 0x1::vector::borrow<0x2::object::ID>(arg1, v1);
            if (!0x2::vec_set::contains<0x2::object::ID>(&v0, v2)) {
                0x2::vec_set::insert<0x2::object::ID>(&mut v0, *v2);
            };
            v1 = v1 + 1;
        };
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x2::object::ID>(arg2)) {
            let v4 = 0x1::vector::borrow<0x2::object::ID>(arg2, v3);
            if (!0x2::vec_set::contains<0x2::object::ID>(&v0, v4)) {
                0x2::vec_set::insert<0x2::object::ID>(&mut v0, *v4);
            };
            v3 = v3 + 1;
        };
        assert!(0x2::vec_set::length<0x2::object::ID>(&v0) <= 50, 24);
    }

    public(friend) fun award_team_rep(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut TeamWallet, arg2: u64) {
        adjust_team_rep(arg0, arg1, arg2, true);
    }

    public(friend) fun balance(arg0: &TeamWallet) : u64 {
        arg0.balance
    }

    public fun create_wallet(arg0: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: u64, arg9: bool, arg10: u64, arg11: vector<0x2::object::ID>, arg12: vector<0x2::object::ID>, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg2, arg4, arg5);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4);
        assert_roster_size(v0, &arg11, &arg12);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg4, arg13);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        let v2 = TeamWallet{
            id                  : 0x2::object::new(arg14),
            team_id             : arg6,
            handle              : arg7,
            balance             : 0,
            outstanding         : 0,
            creator_account     : v0,
            state               : 0,
            officer_daily_limit : arg8,
            day                 : v1 / 86400000,
            spent_today         : 0,
            sponsor_accept      : arg9,
            last_activity_ms    : v1,
            reputation          : 0,
            reputation_negative : 0,
            idle_threshold_ms   : arg10,
        };
        let v3 = 0x2::object::id<TeamWallet>(&v2);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::register_team(arg0, &arg7, &arg6, v3);
        let v4 = ManagersKey{dummy_field: false};
        0x2::dynamic_field::add<ManagersKey, 0x2::vec_set::VecSet<0x2::object::ID>>(&mut v2.id, v4, 0x2::vec_set::from_keys<0x2::object::ID>(arg11));
        let v5 = MembersKey{dummy_field: false};
        0x2::dynamic_field::add<MembersKey, 0x2::vec_set::VecSet<0x2::object::ID>>(&mut v2.id, v5, 0x2::vec_set::from_keys<0x2::object::ID>(arg12));
        let v6 = StatsKey{dummy_field: false};
        let v7 = TeamStats{
            challenges_entered  : 0,
            challenges_won      : 0,
            challenges_lost     : 0,
            tournaments_entered : 0,
            tournaments_settled : 0,
            contests_forfeited  : 0,
            contests_voided     : 0,
            disputes_accepted   : 0,
        };
        0x2::dynamic_field::add<StatsKey, TeamStats>(&mut v2.id, v6, v7);
        0x2::transfer::share_object<TeamWallet>(v2);
        let v8 = TeamWalletCreated{
            team_id             : arg6,
            handle              : arg7,
            wallet_id           : v3,
            creator_account     : v0,
            managers            : arg11,
            members             : arg12,
            officer_daily_limit : arg8,
            sponsor_accept      : arg9,
            idle_threshold_ms   : arg10,
            balance             : 0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamWalletCreated>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v8);
    }

    fun credit_send(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &TeamWallet, arg2: 0x2::object::ID, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: u64, arg5: vector<u8>, arg6: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::return_purchased_credits_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg0, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg3, arg4, 0x1::string::utf8(arg5), arg6);
        let v0 = TeamTransferOut{
            team_id           : arg1.team_id,
            wallet_id         : 0x2::object::id<TeamWallet>(arg1),
            actor_account     : arg2,
            recipient_account : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg3),
            amount            : arg4,
            new_balance       : arg1.balance,
            new_spent_today   : arg1.spent_today,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamTransferOut>(arg0, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v0);
    }

    fun debit_send(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: u64, arg8: u64) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg2, arg5, arg6);
        assert_not_disbanded(arg4);
        assert_financial_authority(arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg5));
        assert!(arg7 > 0, 2);
        assert!(arg7 <= arg4.balance, 3);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = v0 / 86400000;
        if (v1 != arg4.day) {
            arg4.day = v1;
            arg4.spent_today = 0;
        };
        let v2 = 0x1::u64::saturating_add(arg4.spent_today, arg7);
        assert!(v2 <= arg4.officer_daily_limit, 5);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg5, arg8);
        arg4.balance = arg4.balance - arg7;
        arg4.spent_today = v2;
        arg4.last_activity_ms = v0;
    }

    public fun deposit(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut TeamWallet, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: u64, arg7: u64, arg8: &0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg2, arg4, arg5);
        assert_not_disbanded(arg3);
        assert!(arg3.sponsor_accept, 13);
        assert!(arg6 > 0, 2);
        let v0 = 0x1::u64::checked_add(arg3.balance, arg6);
        assert!(0x1::option::is_some<u64>(&v0), 27);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg4, arg7);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::spend_purchased_credits_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg4, arg6, 0x1::string::utf8(b"team_deposit"), arg8);
        arg3.balance = arg3.balance + arg6;
        let v1 = TeamDeposit{
            team_id       : arg3.team_id,
            wallet_id     : 0x2::object::id<TeamWallet>(arg3),
            donor_account : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4),
            amount        : arg6,
            new_balance   : arg3.balance,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamDeposit>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v1);
    }

    public fun disband(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg8: vector<address>, arg9: vector<u64>, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg2, arg6, arg7);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6);
        assert!(is_owner(arg4, v0), 18);
        assert_disbandable(arg4);
        assert_distribution(arg2, &arg8, &arg9, arg4.balance);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        let v2 = arg4.last_activity_ms;
        assert!(v1 >= v2 && v1 - v2 >= 3600000, 10);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg6, arg10);
        pay_out_and_disband(arg1, arg5, arg4, &arg8, &arg9, b"team_disband", arg11);
        let v3 = TeamDisband{
            team_id       : arg4.team_id,
            wallet_id     : 0x2::object::id<TeamWallet>(arg4),
            actor_account : v0,
            recipients    : arg8,
            amounts       : arg9,
            new_balance   : 0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamDisband>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v3);
    }

    public(friend) fun is_manager(arg0: &TeamWallet, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(managers(arg0), &arg1)
    }

    public(friend) fun is_member(arg0: &TeamWallet, arg1: 0x2::object::ID) : bool {
        0x2::vec_set::contains<0x2::object::ID>(members(arg0), &arg1)
    }

    public(friend) fun is_owner(arg0: &TeamWallet, arg1: 0x2::object::ID) : bool {
        arg0.creator_account == arg1
    }

    fun managers(arg0: &TeamWallet) : &0x2::vec_set::VecSet<0x2::object::ID> {
        let v0 = ManagersKey{dummy_field: false};
        0x2::dynamic_field::borrow<ManagersKey, 0x2::vec_set::VecSet<0x2::object::ID>>(&arg0.id, v0)
    }

    public fun mark_idle(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &TeamWallet, arg5: &0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::is_super_admin(arg2, 0x2::tx_context::sender(arg5)), 28);
        assert_not_disbanded(arg4);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = arg4.last_activity_ms;
        assert!(v0 >= v1 && v0 - v1 >= arg4.idle_threshold_ms, 25);
        let v2 = TeamMarkedIdle{
            team_id           : arg4.team_id,
            wallet_id         : 0x2::object::id<TeamWallet>(arg4),
            marked_by         : 0x2::tx_context::sender(arg5),
            last_activity_ms  : v1,
            idle_threshold_ms : arg4.idle_threshold_ms,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamMarkedIdle>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v2);
    }

    public fun member_deposit(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut TeamWallet, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: u64, arg7: u64, arg8: &0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg2, arg4, arg5);
        assert_not_disbanded(arg3);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4);
        let v1 = if (is_member(arg3, v0)) {
            true
        } else if (is_owner(arg3, v0)) {
            true
        } else {
            is_manager(arg3, v0)
        };
        assert!(v1, 19);
        assert!(arg6 > 0, 2);
        let v2 = 0x1::u64::checked_add(arg3.balance, arg6);
        assert!(0x1::option::is_some<u64>(&v2), 27);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg4, arg7);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::spend_purchased_credits_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg4, arg6, 0x1::string::utf8(b"team_member_deposit"), arg8);
        arg3.balance = arg3.balance + arg6;
        let v3 = TeamMemberDeposit{
            team_id        : arg3.team_id,
            wallet_id      : 0x2::object::id<TeamWallet>(arg3),
            member_account : v0,
            amount         : arg6,
            new_balance    : arg3.balance,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamMemberDeposit>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v3);
    }

    fun members(arg0: &TeamWallet) : &0x2::vec_set::VecSet<0x2::object::ID> {
        let v0 = MembersKey{dummy_field: false};
        0x2::dynamic_field::borrow<MembersKey, 0x2::vec_set::VecSet<0x2::object::ID>>(&arg0.id, v0)
    }

    public(friend) fun outstanding(arg0: &TeamWallet) : u64 {
        arg0.outstanding
    }

    fun pay_out_and_disband(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg2: &mut TeamWallet, arg3: &vector<address>, arg4: &vector<u64>, arg5: vector<u8>, arg6: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::distribute_earnings(arg0, arg1, arg3, arg4, arg5, arg6);
        arg2.balance = 0;
        arg2.state = 2;
    }

    public fun receive_team_achievement(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut TeamWallet, arg3: 0x2::transfer::Receiving<0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::Achievement>) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        let v0 = 0x2::transfer::public_receive<0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::Achievement>(&mut arg2.id, arg3);
        assert!(0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::recipient_id(&v0) == 0x2::object::id<TeamWallet>(arg2), 32);
        let v1 = 0x2::object::id<0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::Achievement>(&v0);
        0x2::dynamic_field::add<0x2::object::ID, 0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::Achievement>(&mut arg2.id, v1, v0);
        let v2 = TeamAchievementReceived{
            team_id        : arg2.team_id,
            wallet_id      : 0x2::object::id<TeamWallet>(arg2),
            achievement_id : v1,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamAchievementReceived>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v2);
    }

    public(friend) fun record_challenge_settled(arg0: &mut TeamWallet, arg1: bool) {
        let v0 = stats_mut(arg0);
        if (arg1) {
            v0.challenges_won = v0.challenges_won + 1;
        } else {
            v0.challenges_lost = v0.challenges_lost + 1;
        };
    }

    public(friend) fun record_dispute_accepted(arg0: &mut TeamWallet) {
        let v0 = stats_mut(arg0);
        v0.disputes_accepted = v0.disputes_accepted + 1;
    }

    public(friend) fun record_dispute_penalty(arg0: &mut TeamWallet, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = DisputePenaltyKey{challenge_id: arg1};
        if (0x2::dynamic_field::exists<DisputePenaltyKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow_mut<DisputePenaltyKey, u64>(&mut arg0.id, v0) = arg2;
        } else {
            0x2::dynamic_field::add<DisputePenaltyKey, u64>(&mut arg0.id, v0, arg2);
        };
    }

    public(friend) fun record_entry(arg0: &mut TeamWallet, arg1: bool) {
        let v0 = stats_mut(arg0);
        if (arg1) {
            v0.tournaments_entered = v0.tournaments_entered + 1;
        } else {
            v0.challenges_entered = v0.challenges_entered + 1;
        };
    }

    public(friend) fun record_forfeit(arg0: &mut TeamWallet) {
        let v0 = stats_mut(arg0);
        v0.contests_forfeited = v0.contests_forfeited + 1;
    }

    public(friend) fun record_tournament_settled(arg0: &mut TeamWallet) {
        let v0 = stats_mut(arg0);
        v0.tournaments_settled = v0.tournaments_settled + 1;
    }

    public(friend) fun record_void(arg0: &mut TeamWallet) {
        let v0 = stats_mut(arg0);
        v0.contests_voided = v0.contests_voided + 1;
    }

    public(friend) fun set_balance(arg0: &mut TeamWallet, arg1: u64) {
        arg0.balance = arg1;
    }

    public(friend) fun set_last_activity(arg0: &mut TeamWallet, arg1: u64) {
        arg0.last_activity_ms = arg1;
    }

    public(friend) fun set_outstanding(arg0: &mut TeamWallet, arg1: u64) {
        arg0.outstanding = arg1;
    }

    public fun set_policy(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut TeamWallet, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: u64, arg7: bool, arg8: u64, arg9: vector<0x2::object::ID>, arg10: vector<0x2::object::ID>, arg11: u64) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg2, arg4, arg5);
        assert_not_disbanded(arg3);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4);
        assert_financial_authority(arg3, v0);
        assert_roster_size(arg3.creator_account, &arg9, &arg10);
        let v1 = 0x2::vec_set::from_keys<0x2::object::ID>(arg9);
        if (!vec_set_eq(managers(arg3), &v1) || arg6 != arg3.officer_daily_limit) {
            assert!(is_owner(arg3, v0), 18);
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg4, arg11);
        let v2 = ManagersKey{dummy_field: false};
        *0x2::dynamic_field::borrow_mut<ManagersKey, 0x2::vec_set::VecSet<0x2::object::ID>>(&mut arg3.id, v2) = v1;
        let v3 = MembersKey{dummy_field: false};
        *0x2::dynamic_field::borrow_mut<MembersKey, 0x2::vec_set::VecSet<0x2::object::ID>>(&mut arg3.id, v3) = 0x2::vec_set::from_keys<0x2::object::ID>(arg10);
        arg3.officer_daily_limit = arg6;
        arg3.sponsor_accept = arg7;
        arg3.idle_threshold_ms = arg8;
        let v4 = TeamPolicyChanged{
            team_id             : arg3.team_id,
            wallet_id           : 0x2::object::id<TeamWallet>(arg3),
            actor_account       : v0,
            managers            : arg9,
            members             : arg10,
            officer_daily_limit : arg6,
            sponsor_accept      : arg7,
            idle_threshold_ms   : arg8,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamPolicyChanged>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v4);
    }

    fun stats_mut(arg0: &mut TeamWallet) : &mut TeamStats {
        let v0 = StatsKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<StatsKey, TeamStats>(&mut arg0.id, v0)
    }

    public fun superadmin_burn_team_achievement(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut TeamWallet, arg4: 0x2::object::ID, arg5: 0x1::string::String, arg6: &0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::is_super_admin(arg2, 0x2::tx_context::sender(arg6)), 28);
        let v0 = 0x2::dynamic_field::remove<0x2::object::ID, 0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::Achievement>(&mut arg3.id, arg4);
        assert!(0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::recipient_id(&v0) == 0x2::object::id<TeamWallet>(arg3), 32);
        0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements::admin_burn_achievement_value(arg1, arg2, v0, arg5, arg6);
    }

    public fun superadmin_disband(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut TeamWallet, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: vector<address>, arg8: vector<u64>, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::is_super_admin(arg2, 0x2::tx_context::sender(arg10)), 28);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg5, arg6);
        assert_disbandable(arg3);
        assert_distribution(arg2, &arg7, &arg8, arg3.balance);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg5, arg9);
        pay_out_and_disband(arg1, arg4, arg3, &arg7, &arg8, b"team_superadmin_disband", arg10);
        let v0 = TeamSuperAdminDisband{
            team_id       : arg3.team_id,
            wallet_id     : 0x2::object::id<TeamWallet>(arg3),
            admin_account : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg5),
            recipients    : arg7,
            amounts       : arg8,
            new_balance   : 0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamSuperAdminDisband>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v0);
    }

    public(friend) fun take_dispute_penalty(arg0: &mut TeamWallet, arg1: 0x2::object::ID) : u64 {
        let v0 = DisputePenaltyKey{challenge_id: arg1};
        0x1::option::destroy_with_default<u64>(0x2::dynamic_field::remove_opt<DisputePenaltyKey, u64>(&mut arg0.id, v0), 0)
    }

    public(friend) fun team_id(arg0: &TeamWallet) : 0x1::string::String {
        arg0.team_id
    }

    public fun transfer_out(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg8: u64, arg9: u64, arg10: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg2, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg7));
        debit_send(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg8, arg9);
        credit_send(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg5), arg7, arg8, b"team_transfer_out", arg10);
    }

    fun vec_set_eq(arg0: &0x2::vec_set::VecSet<0x2::object::ID>, arg1: &0x2::vec_set::VecSet<0x2::object::ID>) : bool {
        if (0x2::vec_set::length<0x2::object::ID>(arg0) != 0x2::vec_set::length<0x2::object::ID>(arg1)) {
            return false
        };
        let v0 = 0x2::vec_set::keys<0x2::object::ID>(arg0);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x2::object::ID>(v0)) {
            if (!0x2::vec_set::contains<0x2::object::ID>(arg1, 0x1::vector::borrow<0x2::object::ID>(v0, v1))) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    public fun withdraw(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: u64, arg8: u64, arg9: &0x2::tx_context::TxContext) {
        debit_send(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg5);
        credit_send(arg1, arg4, v0, arg5, arg7, b"team_withdraw", arg9);
    }

    // decompiled from Move bytecode v7
}

