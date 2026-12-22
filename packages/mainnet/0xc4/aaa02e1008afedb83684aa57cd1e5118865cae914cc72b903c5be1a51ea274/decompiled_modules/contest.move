module 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::contest {
    struct VaultPayoutDistributed has copy, drop {
        challenge_id: 0x2::object::ID,
        player_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        stake_amount: u64,
        profit: u64,
        player_share: u64,
        vault_share: u64,
    }

    struct VaultPrizeDistributed has copy, drop {
        tournament_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        vault_id: 0x2::object::ID,
        placement: u64,
        entry_ticket: u64,
        prize_amount: u64,
        profit: u64,
        player_share: u64,
        vault_share: u64,
    }

    public entry fun accept_dispute_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: 0x1::string::String, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::credit_refund(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg2), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::accept_dispute_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, arg4, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5), true, arg6, arg8), arg7, arg8);
    }

    public entry fun accept_dispute_vault_with_refund(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: u64, arg7: 0x1::string::String, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::credit_refund(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg2), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::accept_dispute_funded_with_refund<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, arg4, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5), true, arg6, arg7, arg9), arg8, arg9);
    }

    fun book_entry_fee(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::collect_fee_external<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg0, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::entry_fee(arg2), 0x1::string::utf8(arg3), arg4);
    }

    public entry fun create_challenge_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &0x2::clock::Clock, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg7: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg8: u64, arg9: u64, arg10: vector<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Condition>, arg11: u64, arg12: u64, arg13: 0x1::string::String, arg14: 0x1::string::String, arg15: u64, arg16: u64, arg17: vector<u8>, arg18: vector<u8>, arg19: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg5, arg7);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg5));
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_challenge_create_vault_permit(arg2, arg3, arg4, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg5), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::challenge_spec_commitment(arg8, arg9, arg11, arg12, &arg13, &arg14, &arg10), arg15, arg16, arg17, arg18);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg5, arg15);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::capped_entry_fee(arg3, arg8, arg9);
        let v1 = arg8 + v0;
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::use_vault_for_entry(arg2, arg6, arg5, arg7, v1, 0x1::string::utf8(b"challenge_entry"), arg4, arg19);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::release_committed_principal(arg2, arg6, v0, 0x1::string::utf8(b"challenge_entry_fee"), arg4, arg19);
        let (v2, v3) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::create_challenge_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg3, arg4, arg5, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg6), arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg19);
        assert!(v3 == v1, 16);
        v2
    }

    public entry fun distribute_prize_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        let v0 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5);
        let v1 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg4);
        let (v2, v3) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::distribute_prize_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg1, arg3, arg4, v0, arg8);
        if (v2 >= v3) {
            let v4 = v2 - v3;
            let v5 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::calculate_bps(v4, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::player_share_bps());
            if (v5 > 0) {
                0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::mint_and_send_earnings_external<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg6, v5, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg4), 0x1::string::utf8(b"tournament_prize_vault"), arg8);
            };
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::distribute_winnings(arg2, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v3, v2 - v5, arg7, arg8);
            let v6 = VaultPrizeDistributed{
                tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3),
                account_id    : v1,
                vault_id      : v0,
                placement     : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_placement(arg3, v1),
                entry_ticket  : v3,
                prize_amount  : v2,
                profit        : v4,
                player_share  : v5,
                vault_share   : v3 + v4 - v5,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness, VaultPrizeDistributed>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), v6);
        } else if (v2 > 0) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::record_loss(arg2, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v3 - v2, arg7, arg8);
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::return_to_vault(arg2, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v2, arg7, arg8);
            let v7 = VaultPrizeDistributed{
                tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3),
                account_id    : v1,
                vault_id      : v0,
                placement     : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_placement(arg3, v1),
                entry_ticket  : v3,
                prize_amount  : v2,
                profit        : 0,
                player_share  : 0,
                vault_share   : v2,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness, VaultPrizeDistributed>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), v7);
        } else {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::record_loss(arg2, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v3, arg7, arg8);
            let v8 = VaultPrizeDistributed{
                tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3),
                account_id    : v1,
                vault_id      : v0,
                placement     : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_placement(arg3, v1),
                entry_ticket  : v3,
                prize_amount  : 0,
                profit        : 0,
                player_share  : 0,
                vault_share   : 0,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness, VaultPrizeDistributed>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), v8);
        };
    }

    fun distribute_vault_payout(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg2: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: 0x2::object::ID, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        if (arg6 >= arg5) {
            let v0 = arg6 - arg5;
            let v1 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::calculate_bps(v0, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::player_share_bps());
            if (v1 > 0) {
                0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::mint_and_send_earnings_external<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg0, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg3, v1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_owner_address(arg1), 0x1::string::utf8(b"challenge_win_vault"), arg8);
            };
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::distribute_winnings(arg0, arg2, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1), arg5, arg6 - v1, arg7, arg8);
            let v2 = VaultPayoutDistributed{
                challenge_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1),
                player_id    : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg1),
                vault_id     : arg4,
                stake_amount : arg5,
                profit       : v0,
                player_share : v1,
                vault_share  : arg5 + v0 - v1,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness, VaultPayoutDistributed>(arg0, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), v2);
        } else if (arg6 > 0) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::record_loss(arg0, arg2, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1), arg5 - arg6, arg7, arg8);
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::return_to_vault(arg0, arg2, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1), arg6, arg7, arg8);
            let v3 = VaultPayoutDistributed{
                challenge_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1),
                player_id    : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg1),
                vault_id     : arg4,
                stake_amount : arg5,
                profit       : 0,
                player_share : 0,
                vault_share  : arg6,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness, VaultPayoutDistributed>(arg0, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), v3);
        } else {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::record_loss(arg0, arg2, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1), arg5, arg7, arg8);
            let v4 = VaultPayoutDistributed{
                challenge_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1),
                player_id    : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg1),
                vault_id     : arg4,
                stake_amount : arg5,
                profit       : 0,
                player_share : 0,
                vault_share  : 0,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness, VaultPayoutDistributed>(arg0, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), v4);
        };
    }

    public entry fun forfeit_challenge_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::forfeit_challenge_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, arg4, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5), arg7, arg8);
        book_entry_fee(arg1, arg6, arg2, b"challenge_forfeit", arg8);
        if (v0 > 0) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::record_loss(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg2), v0, arg7, arg8);
        };
    }

    public entry fun forfeit_participant_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: 0x2::object::ID, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::forfeit_participant_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, arg4, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5), arg7);
        if (v0 > 0) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::record_loss(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v0, arg6, arg7);
        };
    }

    public entry fun join_tournament_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg7: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg8: 0x1::string::String, arg9: 0x1::option::Option<0x1::string::String>, arg10: u64, arg11: u64, arg12: vector<u8>, arg13: vector<u8>, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg5, arg7);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg5));
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_join_vault_permit(arg2, arg3, arg14, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg5), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg4), arg8, arg9, arg10, arg11, arg12, arg13);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg5, arg10);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::entry_ticket(arg4);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::use_vault_for_entry(arg2, arg6, arg5, arg7, v0, 0x1::string::utf8(b"tournament_entry"), arg14, arg15);
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::join_tournament_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg2, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg14, arg4, arg5, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg6), arg8, arg9, arg15) == v0, 16);
    }

    public entry fun leave_tournament_to_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg4: &0x2::clock::Clock, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg8: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::return_to_vault(arg1, arg7, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg2), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::leave_tournament_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg3, arg4, arg2, arg5, arg6, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg7), arg8), arg4, arg8);
    }

    public entry fun refund_participant_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: 0x2::object::ID, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        let (v0, v1) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::refund_participant_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, arg4, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5), arg7);
        if (v1) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::credit_refund(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v0, arg6, arg7);
        } else {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::return_to_vault(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), v0, arg6, arg7);
        };
    }

    public entry fun settle_challenge_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg6: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg7: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: vector<0x1::string::String>, arg12: vector<u64>, arg13: u64, arg14: vector<u8>, arg15: vector<u8>, arg16: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        let v0 = 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg6);
        let (v1, v2) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::settle_challenge_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, arg4, arg5, v0, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16);
        distribute_vault_payout(arg1, arg4, arg6, arg7, v0, v2, v1, arg3, arg16);
        book_entry_fee(arg1, arg7, arg4, b"challenge", arg16);
    }

    public entry fun void_challenge_to_vault(arg0: &0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultConfig, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg5: &mut 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::SponsorVault, arg6: 0x1::string::String, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::assert_version(arg0);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::void_challenge_funded<0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::VaultWitness>(arg1, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::witness(), arg2, arg3, 0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::id(arg5), arg6, arg8);
        if (v0 > 0) {
            0xc4aaa02e1008afedb83684aa57cd1e5118865cae914cc72b903c5be1a51ea274::vault::return_to_vault(arg1, arg5, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg2), v0, arg7, arg8);
        };
        book_entry_fee(arg1, arg4, arg2, b"challenge_voided", arg8);
    }

    // decompiled from Move bytecode v7
}

