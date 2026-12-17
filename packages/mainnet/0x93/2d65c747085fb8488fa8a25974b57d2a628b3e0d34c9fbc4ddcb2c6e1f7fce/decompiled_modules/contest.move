module 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::contest {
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

    public entry fun accept_dispute_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: 0x1::string::String, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::credit_refund(arg0, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::accept_dispute_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), false, arg5, arg7), arg6, arg7);
    }

    public entry fun accept_dispute_vault_with_refund(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: u64, arg6: 0x1::string::String, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::credit_refund(arg0, arg4, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::accept_dispute_funded_with_refund<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), false, arg5, arg6, arg8), arg7, arg8);
    }

    fun book_entry_fee(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg3: vector<u8>, arg4: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::collect_fee_external<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::entry_fee(arg2), 0x1::string::utf8(arg3), arg4);
    }

    public entry fun cancel_disputed_tournament_vault_funded(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: 0x1::string::String, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::cancel_disputed_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg5, arg7);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg4, v0, arg6, arg7);
        };
    }

    public entry fun cancel_tournament_vault_funded(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: 0x1::string::String, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::cancel_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg5, arg7);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg4, v0, arg6, arg7);
        };
    }

    public entry fun create_challenge_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: u64, arg8: u64, arg9: vector<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Condition>, arg10: u64, arg11: u64, arg12: 0x1::string::String, arg13: 0x1::string::String, arg14: u64, arg15: u64, arg16: vector<u8>, arg17: vector<u8>, arg18: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg4, arg6);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg0, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg4));
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_challenge_create_vault_permit(arg1, arg2, arg3, 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg4), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::challenge_spec_commitment(arg7, arg8, arg10, arg11, &arg12, &arg13, &arg9), arg14, arg15, arg16, arg17);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg4, arg14);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::capped_entry_fee(arg2, arg7, arg8);
        let v1 = arg7 + v0;
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::use_vault_for_entry(arg1, arg5, arg4, arg6, v1, 0x1::string::utf8(b"challenge_entry"), arg3, arg18);
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::release_committed_principal(arg1, arg5, v0, 0x1::string::utf8(b"challenge_entry_fee"), arg3, arg18);
        let (v2, v3) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::create_challenge_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg2, arg3, arg4, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg5), arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg18);
        assert!(v3 == v1, 16);
        v2
    }

    public entry fun create_tournament_vault_funded(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: u64, arg8: 0x1::string::String, arg9: vector<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Condition>, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: bool, arg15: u64, arg16: u64, arg17: vector<u8>, arg18: vector<u8>, arg19: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg4, arg6);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg0, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg4));
        assert!(arg7 > 0, 6);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_tournament_create_vault_permit(arg1, arg2, arg3, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg4), 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::tournament_spec_commitment(arg7, 0x1::option::none<u16>(), &arg8, &arg9, arg10, arg11, arg12, arg13, arg14), arg15, arg16, arg17, arg18);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg4, arg15);
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::use_vault_for_entry(arg1, arg5, arg4, arg6, arg7, 0x1::string::utf8(b"tournament_vault_prize"), arg3, arg19);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::create_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg5), arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg19)
    }

    public entry fun distribute_prize_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4);
        let v1 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg3);
        let (v2, v3) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::distribute_prize_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg0, arg2, arg3, v0, arg7);
        if (v2 > v3) {
            let v4 = v2 - v3;
            let v5 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::calculate_bps(v4, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::player_share_bps());
            if (v5 > 0) {
                0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::mint_and_send_earnings_external<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg5, v5, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg3), 0x1::string::utf8(b"tournament_prize_vault"), arg7);
            };
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::distribute_winnings(arg1, arg4, v3, v2 - v5, arg6, arg7);
            let v6 = VaultPrizeDistributed{
                tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg2),
                account_id    : v1,
                vault_id      : v0,
                placement     : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_placement(arg2, v1),
                entry_ticket  : v3,
                prize_amount  : v2,
                profit        : v4,
                player_share  : v5,
                vault_share   : v3 + v4 - v5,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness, VaultPrizeDistributed>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), v6);
        } else if (v2 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::record_loss(arg1, arg4, v3 - v2, arg6, arg7);
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg1, arg4, v2, arg6, arg7);
            let v7 = VaultPrizeDistributed{
                tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg2),
                account_id    : v1,
                vault_id      : v0,
                placement     : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_placement(arg2, v1),
                entry_ticket  : v3,
                prize_amount  : v2,
                profit        : 0,
                player_share  : 0,
                vault_share   : v2,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness, VaultPrizeDistributed>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), v7);
        } else {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::record_loss(arg1, arg4, v3, arg6, arg7);
            let v8 = VaultPrizeDistributed{
                tournament_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg2),
                account_id    : v1,
                vault_id      : v0,
                placement     : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::participant_placement(arg2, v1),
                entry_ticket  : v3,
                prize_amount  : 0,
                profit        : 0,
                player_share  : 0,
                vault_share   : 0,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness, VaultPrizeDistributed>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), v8);
        };
    }

    fun distribute_vault_payout(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg2: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: 0x2::object::ID, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        if (arg6 >= arg5) {
            let v0 = arg6 - arg5;
            let v1 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::calculate_bps(v0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::player_share_bps());
            if (v1 > 0) {
                0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::mint_and_send_earnings_external<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg3, v1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_owner_address(arg1), 0x1::string::utf8(b"challenge_win_vault"), arg8);
            };
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::distribute_winnings(arg0, arg2, arg5, arg6 - v1, arg7, arg8);
            let v2 = VaultPayoutDistributed{
                challenge_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1),
                player_id    : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg1),
                vault_id     : arg4,
                stake_amount : arg5,
                profit       : v0,
                player_share : v1,
                vault_share  : arg5 + v0 - v1,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness, VaultPayoutDistributed>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), v2);
        } else if (arg6 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::record_loss(arg0, arg2, arg5 - arg6, arg7, arg8);
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg2, arg6, arg7, arg8);
            let v3 = VaultPayoutDistributed{
                challenge_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1),
                player_id    : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg1),
                vault_id     : arg4,
                stake_amount : arg5,
                profit       : 0,
                player_share : 0,
                vault_share  : arg6,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness, VaultPayoutDistributed>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), v3);
        } else {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::record_loss(arg0, arg2, arg5, arg7, arg8);
            let v4 = VaultPayoutDistributed{
                challenge_id : 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge>(arg1),
                player_id    : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::player_id(arg1),
                vault_id     : arg4,
                stake_amount : arg5,
                profit       : 0,
                player_share : 0,
                vault_share  : 0,
            };
            0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness, VaultPayoutDistributed>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), v4);
        };
    }

    public entry fun expire_tournament_vault_funded(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x2::clock::Clock, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg5: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::expire_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, arg4, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg5), arg6);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg5, v0, arg2, arg6);
        };
    }

    public entry fun finalize_tournament_vault_funded(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::finalize_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg6);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg4, v0, arg5, arg6);
        };
        let v3 = if (v2) {
            b"tournament_no_contest_fee"
        } else {
            b"tournament_prize_pool"
        };
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::release_committed_principal(arg0, arg4, v1, 0x1::string::utf8(v3), arg5, arg6);
    }

    public entry fun forfeit_challenge_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::forfeit_challenge_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg6, arg7);
        book_entry_fee(arg0, arg5, arg1, b"challenge_forfeit", arg7);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg4, v0, arg6, arg7);
        };
    }

    public entry fun forfeit_participant_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg3: 0x2::object::ID, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::forfeit_participant_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg6);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::record_loss(arg0, arg4, v0, arg5, arg6);
        };
    }

    public entry fun join_tournament_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg6: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg7: 0x1::string::String, arg8: 0x1::option::Option<0x1::string::String>, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: vector<u8>, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::assert_not_paused(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::verify_auth(arg4, arg6);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_not_blacklisted(arg0, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::owner_address(arg4));
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::oracle::verify_join_vault_permit(arg1, arg2, arg13, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::id(arg4), 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament>(arg3), arg7, arg8, arg9, arg10, arg11, arg12);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::consume_nonce_external<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg4, arg9);
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::entry_ticket(arg3);
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::use_vault_for_entry(arg1, arg5, arg4, arg6, v0, 0x1::string::utf8(b"tournament_entry"), arg13, arg14);
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::join_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg1, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg13, arg3, arg4, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg5), arg7, arg8, arg14) == v0, 16);
    }

    public entry fun leave_tournament_to_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg3: &0x2::clock::Clock, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::AccountAuth, arg6: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg7: &mut 0x2::tx_context::TxContext) {
        0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg6, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::leave_tournament_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg2, arg3, arg1, arg4, arg5, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg6), arg7), arg3, arg7);
    }

    public entry fun refund_participant_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::Tournament, arg3: 0x2::object::ID, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::tournament::refund_participant_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg6);
        if (!v1) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg4, v0, arg5, arg6);
        };
    }

    public entry fun settle_challenge_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::ConfigStore, arg2: &0x2::clock::Clock, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg4: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg5: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg6: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: vector<0x1::string::String>, arg11: vector<u64>, arg12: u64, arg13: vector<u8>, arg14: vector<u8>, arg15: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg5);
        let (v1, v2) = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::settle_challenge_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, arg3, arg4, v0, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        distribute_vault_payout(arg0, arg3, arg5, arg6, v0, v2, v1, arg2, arg15);
        book_entry_fee(arg0, arg6, arg3, b"challenge", arg15);
    }

    public entry fun void_challenge_to_vault(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::SoloChallenge, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko_credits::CreditsStore, arg4: &mut 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::SponsorVault, arg5: 0x1::string::String, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::challenge::void_challenge_funded<0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::VaultWitness>(arg0, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::witness(), arg1, arg2, 0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::id(arg4), arg5, arg7);
        if (v0 > 0) {
            0x932d65c747085fb8488fa8a25974b57d2a628b3e0d34c9fbc4ddcb2c6e1f7fce::vault::return_to_vault(arg0, arg4, v0, arg6, arg7);
        };
        book_entry_fee(arg0, arg3, arg1, b"challenge_voided", arg7);
    }

    // decompiled from Move bytecode v7
}

