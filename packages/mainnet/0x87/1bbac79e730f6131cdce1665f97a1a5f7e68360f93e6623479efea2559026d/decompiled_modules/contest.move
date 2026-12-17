module 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::contest {
    struct TeamContestEntered has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        actor_account: 0x2::object::ID,
        kind: u8,
        stake_amount: u64,
        entry_fee: u64,
        new_balance: u64,
        new_outstanding: u64,
    }

    struct TeamContestSettled has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        participant_account: 0x2::object::ID,
        net_payout: u64,
        principal_released: u64,
        new_balance: u64,
        new_outstanding: u64,
    }

    struct TeamContestDisputed has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        participant_account: 0x2::object::ID,
        team_penalty: u64,
    }

    struct TeamDisputeRejected has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        team_penalty_kept: u64,
    }

    struct TeamContestResolved has copy, drop {
        team_id: 0x1::string::String,
        wallet_id: 0x2::object::ID,
        contest_id: 0x2::object::ID,
        participant_account: 0x2::object::ID,
        kind: u8,
        resolution: u8,
        amount_returned: u64,
        principal_released: u64,
        new_balance: u64,
        new_outstanding: u64,
    }

    public fun accept_dispute_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: 0x1::string::String, arg8: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert_wallet_funded(arg5, arg4);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::accept_dispute_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg5, arg6, arg2, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), true, arg7, arg8);
        finish_accept(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg5), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6), v0, 0x2::clock::timestamp_ms(arg3));
    }

    public fun accept_dispute_team_with_refund(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: u64, arg8: 0x1::string::String, arg9: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert_wallet_funded(arg5, arg4);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::accept_dispute_funded_with_refund<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg5, arg6, arg2, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), true, arg7, arg8, arg9);
        finish_accept(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg5), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6), v0, 0x2::clock::timestamp_ms(arg3));
    }

    fun apply_settlement(arg0: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::outstanding(arg0);
        let v1 = 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::balance(arg0);
        assert!(arg2 <= v0, 16);
        let v2 = 0x1::u64::checked_add(v1, arg1);
        assert!(0x1::option::is_some<u64>(&v2), 27);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::set_balance(arg0, v1 + arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::set_outstanding(arg0, v0 - arg2);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::set_last_activity(arg0, arg3);
    }

    fun assert_represents_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg1: 0x2::object::ID) {
        let v0 = if (0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::is_member(arg0, arg1)) {
            true
        } else if (0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::is_owner(arg0, arg1)) {
            true
        } else {
            0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::is_manager(arg0, arg1)
        };
        assert!(v0, 19);
    }

    fun assert_wallet_funded(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::vault_id(arg0);
        assert!(0x1::option::is_some<0x2::object::ID>(&v0), 29);
        assert!(0x1::option::destroy_some<0x2::object::ID>(v0) == 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg1), 29);
    }

    fun commit_entry(arg0: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::balance(arg0);
        assert!(arg1 <= v0, 3);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::set_balance(arg0, v0 - arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::set_outstanding(arg0, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::outstanding(arg0) + arg2);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::set_last_activity(arg0, arg3);
    }

    public fun distribute_prize_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        let (v0, v1) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::distribute_prize_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg5, arg6, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), arg7);
        apply_settlement(arg4, v0, v1, 0x2::clock::timestamp_ms(arg3));
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_play_game());
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_reward_tournament_completed());
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_tournament_settled(arg4);
        emit_resolved(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg5), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6), 1, 4, v0, v1);
    }

    fun emit_resolved(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u8, arg5: u8, arg6: u64, arg7: u64) {
        let v0 = TeamContestResolved{
            team_id             : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg1),
            wallet_id           : 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg1),
            contest_id          : arg2,
            participant_account : arg3,
            kind                : arg4,
            resolution          : arg5,
            amount_returned     : arg6,
            principal_released  : arg7,
            new_balance         : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::balance(arg1),
            new_outstanding     : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::outstanding(arg1),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamContestResolved>(arg0, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v0);
    }

    public fun enter_challenge_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg8: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg9: u64, arg10: u64, arg11: vector<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Condition>, arg12: u64, arg13: u64, arg14: 0x1::string::String, arg15: 0x1::string::String, arg16: u64, arg17: u64, arg18: vector<u8>, arg19: vector<u8>, arg20: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg4, arg7, arg8);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::assert_not_disbanded(arg5);
        assert!(arg9 > 0, 2);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg7);
        assert_represents_team(arg5, v0);
        let v1 = 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg5);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_action_permit<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg3, x"5a4e4b3a4348413a4352454154453a5445414d3a563100", v0, funded_action_bytes(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::challenge_spec_commitment(arg9, arg10, arg12, arg13, &arg14, &arg15, &arg11), v1), arg16, arg17, arg18, arg19);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg7, arg16);
        let v2 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::capped_entry_fee(arg2, arg9, arg10);
        let v3 = arg9 + v2;
        commit_entry(arg5, v3, arg9, 0x2::clock::timestamp_ms(arg3));
        let (v4, v5) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::create_challenge_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg3, arg7, v1, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg20);
        assert!(v5 == v3, 16);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::collect_fee_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg6, v2, 0x1::string::utf8(b"challenge"), arg20);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg5, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_reward_challenge_entered());
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_entry(arg5, false);
        let v6 = TeamContestEntered{
            team_id         : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg5),
            wallet_id       : v1,
            contest_id      : v4,
            actor_account   : v0,
            kind            : 0,
            stake_amount    : arg9,
            entry_fee       : v2,
            new_balance     : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::balance(arg5),
            new_outstanding : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::outstanding(arg5),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamContestEntered>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v6);
        v4
    }

    public fun enter_tournament_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg8: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg9: 0x1::string::String, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: &mut 0x2::tx_context::TxContext) : u64 {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg4, arg7, arg8);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::assert_not_disbanded(arg5);
        let v0 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg7);
        assert_represents_team(arg5, v0);
        let v1 = 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg5);
        let v2 = 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg6);
        let v3 = 0x1::option::some<0x1::string::String>(0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg5));
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_action_permit<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg3, x"5a4e4b3a54524e3a4a4f494e3a5445414d3a563100", v0, funded_action_bytes(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::join_permit_action_bytes(v2, arg9, v3), v1), arg10, arg11, arg12, arg13);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg7, arg10);
        let v4 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::entry_ticket(arg6);
        assert!(v4 > 0, 2);
        commit_entry(arg5, v4, v4, 0x2::clock::timestamp_ms(arg3));
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::join_tournament_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg3, arg6, arg7, v1, arg9, v3, arg14) == v4, 16);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg5, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_reward_tournament_entered());
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_entry(arg5, true);
        let v5 = TeamContestEntered{
            team_id         : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg5),
            wallet_id       : v1,
            contest_id      : v2,
            actor_account   : v0,
            kind            : 1,
            stake_amount    : v4,
            entry_fee       : 0,
            new_balance     : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::balance(arg5),
            new_outstanding : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::outstanding(arg5),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamContestEntered>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v5);
        v4
    }

    fun finish_accept(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: u64) {
        apply_settlement(arg1, arg4, 0, arg5);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg0, arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::take_dispute_penalty(arg1, arg2));
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_dispute_accepted(arg1);
        emit_resolved(arg0, arg1, arg2, arg3, 0, 2, arg4, 0);
    }

    public fun forfeit_challenge_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert_wallet_funded(arg5, arg4);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::forfeit_challenge_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg5, arg6, arg2, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), arg3, arg7);
        apply_settlement(arg4, 0, v0, 0x2::clock::timestamp_ms(arg3));
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_forfeit(arg4);
        emit_resolved(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg5), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6), 0, 1, 0, v0);
    }

    public fun forfeit_participant_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg6: 0x2::object::ID, arg7: &0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::forfeit_participant_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg5, arg6, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), arg7);
        apply_settlement(arg4, 0, v0, 0x2::clock::timestamp_ms(arg3));
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_forfeit(arg4);
        emit_resolved(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg5), arg6, 1, 1, 0, v0);
    }

    fun funded_action_bytes(arg0: vector<u8>, arg1: 0x2::object::ID) : vector<u8> {
        0x1::vector::append<u8>(&mut arg0, 0x2::object::id_to_bytes(&arg1));
        arg0
    }

    public fun leave_tournament_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg8: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg4, arg7, arg8);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg7, arg9);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::leave_tournament_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg3, arg6, arg7, arg8, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg5), arg10);
        apply_settlement(arg5, v0, v0, 0x2::clock::timestamp_ms(arg3));
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::adjust_team_rep(arg1, arg5, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_penalty_leave_tournament(), false);
        emit_resolved(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg6), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg7), 1, 3, v0, v0);
    }

    public fun open_dispute_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg8: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg9: 0x1::string::String, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_actor_consented(arg4, arg7, arg8);
        assert_wallet_funded(arg6, arg5);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg7, arg10);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::open_dispute(arg6, arg7, arg2, arg9, arg3, arg11);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_dispute_open();
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::adjust_team_rep(arg1, arg5, v0, false);
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_dispute_penalty(arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg6), v0);
        let v1 = TeamContestDisputed{
            team_id             : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg5),
            wallet_id           : 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg5),
            contest_id          : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg6),
            participant_account : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg7),
            team_penalty        : v0,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamContestDisputed>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v1);
    }

    public fun refund_participant_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg6: 0x2::object::ID, arg7: &0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        let (v0, v1) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::refund_participant_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg5, arg6, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), arg7);
        let v2 = if (v1) {
            0
        } else {
            v0
        };
        apply_settlement(arg4, v0, v2, 0x2::clock::timestamp_ms(arg3));
        emit_resolved(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg5), arg6, 1, 5, v0, v2);
    }

    public fun reject_dispute_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg5: 0x1::string::String, arg6: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert_wallet_funded(arg4, arg3);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::reject_dispute(arg4, arg2, arg5, arg6);
        let v0 = TeamDisputeRejected{
            team_id           : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg3),
            wallet_id         : 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg3),
            contest_id        : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg4),
            team_penalty_kept : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::take_dispute_penalty(arg3, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg4)),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamDisputeRejected>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v0);
    }

    public fun settle_challenge_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: vector<0x1::string::String>, arg11: vector<u64>, arg12: u64, arg13: vector<u8>, arg14: vector<u8>, arg15: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert_wallet_funded(arg5, arg4);
        let (v0, v1) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::settle_challenge_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg2, arg3, arg5, arg6, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        apply_settlement(arg4, v0, v1, 0x2::clock::timestamp_ms(arg3));
        let v2 = v0 >= v1;
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_play_game());
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_reward_challenge_completed());
        if (v2) {
            0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::award_team_rep(arg1, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::rep_reward_challenge_won());
        };
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_challenge_settled(arg4, v2);
        let v3 = TeamContestSettled{
            team_id             : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::team_id(arg4),
            wallet_id           : 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4),
            contest_id          : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg5),
            participant_account : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg6),
            net_payout          : v0,
            principal_released  : v1,
            new_balance         : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::balance(arg4),
            new_outstanding     : 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::outstanding(arg4),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness, TeamContestSettled>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), v3);
    }

    public fun void_challenge_team(arg0: &0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &0x2::clock::Clock, arg4: &mut 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg6: 0x1::string::String, arg7: &mut 0x2::tx_context::TxContext) {
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        assert_wallet_funded(arg5, arg4);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::void_challenge_funded<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::TeamsWitness>(arg1, 0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::teams::witness(), arg5, arg2, 0x2::object::id<0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::TeamWallet>(arg4), arg6, arg7);
        apply_settlement(arg4, v0, v0, 0x2::clock::timestamp_ms(arg3));
        0x871bbac79e730f6131cdce1665f97a1a5f7e68360f93e6623479efea2559026d::wallet::record_void(arg4);
        emit_resolved(arg1, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg5), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg5), 0, 0, v0, v0);
    }

    // decompiled from Move bytecode v7
}

