module 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_games {
    struct PrivacyGamePayout<phantom T0> has key {
        id: 0x2::object::UID,
        match_id: 0x2::object::ID,
        player: address,
        amount: 0x2::balance::Balance<T0>,
    }

    struct PrivacyPayoutCreatedEvent has copy, drop {
        payout_id: 0x2::object::ID,
        match_id: 0x2::object::ID,
        player: address,
        amount: u64,
    }

    struct PrivacyPayoutClaimedEvent has copy, drop {
        payout_id: 0x2::object::ID,
        match_id: 0x2::object::ID,
        player: address,
        amount: u64,
    }

    struct BattlefieldShotEvent has copy, drop {
        match_id: 0x2::object::ID,
        sequence: u64,
        shooter: address,
        shot_cell: u8,
        hit: bool,
    }

    struct DominoesPlayEvent has copy, drop {
        match_id: 0x2::object::ID,
        sequence: u64,
        player: address,
        played_tile: u8,
        open_left: u8,
        open_right: u8,
    }

    struct HangmanGuessEvent has copy, drop {
        match_id: 0x2::object::ID,
        sequence: u64,
        letter: u8,
        revealed_mask: u64,
        misses_remaining: u8,
    }

    struct BattlefieldMatch<phantom T0> has key {
        id: 0x2::object::UID,
        match_nonce: u256,
        host: address,
        guest: address,
        stake: u64,
        phase: u8,
        host_fleet_commitment: u256,
        guest_fleet_commitment: u256,
        host_fleet_ready: bool,
        guest_fleet_ready: bool,
        shots_by_host_mask: u64,
        shots_by_guest_mask: u64,
        host_hits: u8,
        guest_hits: u8,
        pending_shot_cell: u8,
        awaiting_proof: bool,
        turn_is_host: bool,
        action_seq: u64,
        lobby_deadline_ms: u64,
        setup_deadline_ms: u64,
        turn_deadline_ms: u64,
        pot: 0x2::balance::Balance<T0>,
    }

    struct DominoesMatch<phantom T0> has key {
        id: 0x2::object::UID,
        match_nonce: u256,
        host: address,
        guest: address,
        stake: u64,
        phase: u8,
        deal_transcript_hash: vector<u8>,
        host_hand_commitment: u256,
        guest_hand_commitment: u256,
        host_tiles_left: u8,
        guest_tiles_left: u8,
        open_left: u8,
        open_right: u8,
        consecutive_passes: u8,
        turn_is_host: bool,
        action_seq: u64,
        lobby_deadline_ms: u64,
        setup_deadline_ms: u64,
        turn_deadline_ms: u64,
        pot: 0x2::balance::Balance<T0>,
    }

    struct HangmanMatch<phantom T0> has key {
        id: 0x2::object::UID,
        match_nonce: u256,
        setter: address,
        guesser: address,
        stake: u64,
        phase: u8,
        word_commitment: u256,
        guessed_letters_mask: u64,
        revealed_mask: u64,
        misses_remaining: u8,
        pending_letter: u8,
        awaiting_proof: bool,
        action_seq: u64,
        lobby_deadline_ms: u64,
        setup_deadline_ms: u64,
        turn_deadline_ms: u64,
        pot: 0x2::balance::Balance<T0>,
    }

    struct HangmanRevealRequestKey has copy, drop, store {
        marker: bool,
    }

    entry fun claim_jason_privacy_payout(arg0: PrivacyGamePayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut 0x2::tx_context::TxContext) {
        claim_payout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1);
    }

    fun claim_payout<T0>(arg0: PrivacyGamePayout<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let PrivacyGamePayout {
            id       : v0,
            match_id : v1,
            player   : v2,
            amount   : v3,
        } = arg0;
        let v4 = v3;
        let v5 = v0;
        assert!(v2 == 0x2::tx_context::sender(arg1), 9);
        0x2::object::delete(v5);
        let v6 = PrivacyPayoutClaimedEvent{
            payout_id : 0x2::object::uid_to_inner(&v5),
            match_id  : v1,
            player    : v2,
            amount    : 0x2::balance::value<T0>(&v4),
        };
        0x2::event::emit<PrivacyPayoutClaimedEvent>(v6);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v4, arg1), v2);
    }

    entry fun claim_sui_privacy_payout(arg0: PrivacyGamePayout<0x2::sui::SUI>, arg1: &mut 0x2::tx_context::TxContext) {
        claim_payout<0x2::sui::SUI>(arg0, arg1);
    }

    entry fun claim_timeout_battlefield<T0>(arg0: &mut BattlefieldMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2, 1);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.turn_deadline_ms, 5);
        let v0 = if (arg0.awaiting_proof) {
            if (arg0.turn_is_host) {
                arg0.host
            } else {
                arg0.guest
            }
        } else if (arg0.turn_is_host) {
            arg0.guest
        } else {
            arg0.host
        };
        arg0.phase = 3;
        let v1 = &mut arg0.pot;
        settle_winner<T0>(0x2::object::uid_to_inner(&arg0.id), v0, v1, arg2);
    }

    entry fun claim_timeout_dominoes<T0>(arg0: &mut DominoesMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2, 1);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.turn_deadline_ms, 5);
        let v0 = if (arg0.turn_is_host) {
            arg0.guest
        } else {
            arg0.host
        };
        arg0.phase = 3;
        let v1 = &mut arg0.pot;
        settle_winner<T0>(0x2::object::uid_to_inner(&arg0.id), v0, v1, arg2);
    }

    entry fun claim_timeout_hangman<T0>(arg0: &mut HangmanMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2, 1);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.turn_deadline_ms, 5);
        let v0 = HangmanRevealRequestKey{marker: true};
        let v1 = 0x2::dynamic_field::exists_<HangmanRevealRequestKey>(&arg0.id, v0);
        if (v1) {
            0x2::dynamic_field::remove<HangmanRevealRequestKey, bool>(&mut arg0.id, v0);
        };
        let v2 = if (arg0.awaiting_proof || v1) {
            arg0.guesser
        } else {
            arg0.setter
        };
        arg0.phase = 3;
        let v3 = &mut arg0.pot;
        settle_winner<T0>(0x2::object::uid_to_inner(&arg0.id), v2, v3, arg2);
    }

    entry fun commit_dominoes_hand<T0>(arg0: &mut DominoesMatch<T0>, arg1: vector<u8>, arg2: u256, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        abort 4
    }

    entry fun commit_dominoes_verified_deal<T0>(arg0: &mut DominoesMatch<T0>, arg1: vector<u8>, arg2: u256, arg3: u256, arg4: u256, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 1, 1);
        let v0 = 0x2::clock::timestamp_ms(arg6);
        assert!(v0 < arg0.setup_deadline_ms, 5);
        let v1 = 0x2::tx_context::sender(arg7);
        assert!(v1 == arg0.host || v1 == arg0.guest, 2);
        assert!(0x1::vector::length<u8>(&arg1) == 32, 7);
        assert!(arg2 != 0 && arg3 != 0, 7);
        assert!(arg0.host_hand_commitment == 0 && arg0.guest_hand_commitment == 0, 6);
        assert!(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::verify_dominoes_deal_v1(arg0.match_nonce, arg2, arg3, arg4, arg5), 4);
        arg0.deal_transcript_hash = arg1;
        arg0.host_hand_commitment = arg2;
        arg0.guest_hand_commitment = arg3;
        arg0.phase = 2;
        arg0.turn_is_host = true;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    fun commit_hangman_word<T0>(arg0: &mut HangmanMatch<T0>, arg1: u256, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 1, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(v0 < arg0.setup_deadline_ms, 5);
        assert!(0x2::tx_context::sender(arg4) == arg0.setter, 3);
        assert!(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::verify_hangman_word_v1(arg0.match_nonce, arg1, arg2), 4);
        arg0.word_commitment = arg1;
        arg0.phase = 2;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    entry fun commit_jason_hangman_word(arg0: &mut HangmanMatch<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: u256, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        commit_hangman_word<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun commit_sui_hangman_word(arg0: &mut HangmanMatch<0x2::sui::SUI>, arg1: u256, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        commit_hangman_word<0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4);
    }

    fun create_battlefield<T0>(arg0: u256, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 >= 1000000 && v0 <= 10000000000, 0);
        let v1 = BattlefieldMatch<T0>{
            id                     : 0x2::object::new(arg3),
            match_nonce            : arg0,
            host                   : 0x2::tx_context::sender(arg3),
            guest                  : @0x0,
            stake                  : v0,
            phase                  : 0,
            host_fleet_commitment  : 0,
            guest_fleet_commitment : 0,
            host_fleet_ready       : false,
            guest_fleet_ready      : false,
            shots_by_host_mask     : 0,
            shots_by_guest_mask    : 0,
            host_hits              : 0,
            guest_hits             : 0,
            pending_shot_cell      : 255,
            awaiting_proof         : false,
            turn_is_host           : true,
            action_seq             : 0,
            lobby_deadline_ms      : 0x2::clock::timestamp_ms(arg2) + 300000,
            setup_deadline_ms      : 0,
            turn_deadline_ms       : 0,
            pot                    : 0x2::coin::into_balance<T0>(arg1),
        };
        0x2::transfer::share_object<BattlefieldMatch<T0>>(v1);
    }

    entry fun create_dominoes<T0>(arg0: u256, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 >= 1000000 && v0 <= 10000000000, 0);
        let v1 = DominoesMatch<T0>{
            id                    : 0x2::object::new(arg3),
            match_nonce           : arg0,
            host                  : 0x2::tx_context::sender(arg3),
            guest                 : @0x0,
            stake                 : v0,
            phase                 : 0,
            deal_transcript_hash  : 0x1::vector::empty<u8>(),
            host_hand_commitment  : 0,
            guest_hand_commitment : 0,
            host_tiles_left       : 7,
            guest_tiles_left      : 7,
            open_left             : 255,
            open_right            : 255,
            consecutive_passes    : 0,
            turn_is_host          : true,
            action_seq            : 0,
            lobby_deadline_ms     : 0x2::clock::timestamp_ms(arg2) + 300000,
            setup_deadline_ms     : 0,
            turn_deadline_ms      : 0,
            pot                   : 0x2::coin::into_balance<T0>(arg1),
        };
        0x2::transfer::share_object<DominoesMatch<T0>>(v1);
    }

    fun create_hangman<T0>(arg0: u256, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 >= 1000000 && v0 <= 10000000000, 0);
        let v1 = HangmanMatch<T0>{
            id                   : 0x2::object::new(arg3),
            match_nonce          : arg0,
            setter               : 0x2::tx_context::sender(arg3),
            guesser              : @0x0,
            stake                : v0,
            phase                : 0,
            word_commitment      : 0,
            guessed_letters_mask : 0,
            revealed_mask        : 0,
            misses_remaining     : 6,
            pending_letter       : 0,
            awaiting_proof       : false,
            action_seq           : 0,
            lobby_deadline_ms    : 0x2::clock::timestamp_ms(arg2) + 300000,
            setup_deadline_ms    : 0,
            turn_deadline_ms     : 0,
            pot                  : 0x2::coin::into_balance<T0>(arg1),
        };
        0x2::transfer::share_object<HangmanMatch<T0>>(v1);
    }

    entry fun create_jason_battlefield(arg0: u256, arg1: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        create_battlefield<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun create_jason_hangman(arg0: u256, arg1: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        create_hangman<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun create_sui_battlefield(arg0: u256, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        create_battlefield<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    entry fun create_sui_hangman(arg0: u256, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        create_hangman<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    fun domino_tile_pips(arg0: u8) : (u8, u8) {
        if (arg0 < 7) {
            (0, arg0)
        } else {
            let (v2, v3) = if (arg0 < 13) {
                (arg0 - 6, 1)
            } else {
                let (v4, v5) = if (arg0 < 18) {
                    (2, arg0 - 11)
                } else if (arg0 < 22) {
                    (3, arg0 - 15)
                } else if (arg0 < 25) {
                    (4, arg0 - 18)
                } else if (arg0 < 27) {
                    (5, arg0 - 20)
                } else {
                    (6, 6)
                };
                (v5, v4)
            };
            (v3, v2)
        }
    }

    fun fire_battlefield_shot<T0>(arg0: &mut BattlefieldMatch<T0>, arg1: u8, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2 && !arg0.awaiting_proof, 1);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        assert!(arg1 < 25, 7);
        let v1 = if (arg0.turn_is_host) {
            arg0.host
        } else {
            arg0.guest
        };
        assert!(0x2::tx_context::sender(arg3) == v1, 3);
        let v2 = 1 << arg1;
        if (arg0.turn_is_host) {
            assert!(arg0.shots_by_host_mask & v2 == 0, 6);
            arg0.shots_by_host_mask = arg0.shots_by_host_mask | v2;
        } else {
            assert!(arg0.shots_by_guest_mask & v2 == 0, 6);
            arg0.shots_by_guest_mask = arg0.shots_by_guest_mask | v2;
        };
        arg0.pending_shot_cell = arg1;
        arg0.awaiting_proof = true;
        arg0.action_seq = arg0.action_seq + 1;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    entry fun fire_jason_battlefield_shot(arg0: &mut BattlefieldMatch<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: u8, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        fire_battlefield_shot<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun fire_sui_battlefield_shot(arg0: &mut BattlefieldMatch<0x2::sui::SUI>, arg1: u8, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        fire_battlefield_shot<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    entry fun guess_hangman_letter<T0>(arg0: &mut HangmanMatch<T0>, arg1: u8, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2 && !arg0.awaiting_proof, 1);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        assert!(0x2::tx_context::sender(arg3) == arg0.guesser, 3);
        assert!(arg1 >= 1 && arg1 <= 26, 7);
        let v1 = 1 << arg1 - 1;
        assert!(arg0.guessed_letters_mask & v1 == 0, 6);
        arg0.guessed_letters_mask = arg0.guessed_letters_mask | v1;
        arg0.pending_letter = arg1;
        arg0.awaiting_proof = true;
        arg0.action_seq = arg0.action_seq + 1;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    fun is_valid_domino_transition(arg0: u64, arg1: u8, arg2: u8, arg3: u8, arg4: u8, arg5: u8) : bool {
        let v0 = if (arg3 >= 28) {
            true
        } else if (arg4 > 6) {
            true
        } else {
            arg5 > 6
        };
        if (v0) {
            return false
        };
        let (v1, v2) = domino_tile_pips(arg3);
        if (arg0 == 0) {
            return arg4 == v1 && arg5 == v2 || arg4 == v2 && arg5 == v1
        };
        if (arg1 > 6 || arg2 > 6) {
            return false
        };
        let v3 = if (v1 == arg1) {
            if (arg4 == v2) {
                arg5 == arg2
            } else {
                false
            }
        } else {
            false
        };
        let v4 = if (v3) {
            true
        } else if (v2 == arg1) {
            if (arg4 == v1) {
                arg5 == arg2
            } else {
                false
            }
        } else {
            false
        };
        let v5 = if (v1 == arg2) {
            if (arg4 == arg1) {
                arg5 == v2
            } else {
                false
            }
        } else {
            false
        };
        let v6 = if (v5) {
            true
        } else if (v2 == arg2) {
            if (arg4 == arg1) {
                arg5 == v1
            } else {
                false
            }
        } else {
            false
        };
        v4 || v6
    }

    fun issue_payout<T0>(arg0: 0x2::object::ID, arg1: address, arg2: 0x2::balance::Balance<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = PrivacyGamePayout<T0>{
            id       : 0x2::object::new(arg3),
            match_id : arg0,
            player   : arg1,
            amount   : arg2,
        };
        let v1 = PrivacyPayoutCreatedEvent{
            payout_id : 0x2::object::uid_to_inner(&v0.id),
            match_id  : arg0,
            player    : arg1,
            amount    : 0x2::balance::value<T0>(&v0.amount),
        };
        0x2::event::emit<PrivacyPayoutCreatedEvent>(v1);
        0x2::transfer::transfer<PrivacyGamePayout<T0>>(v0, arg1);
    }

    fun join_battlefield<T0>(arg0: &mut BattlefieldMatch<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 1);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < arg0.lobby_deadline_ms, 5);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(v1 != arg0.host, 8);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.stake, 0);
        0x2::balance::join<T0>(&mut arg0.pot, 0x2::coin::into_balance<T0>(arg1));
        arg0.guest = v1;
        arg0.phase = 1;
        arg0.setup_deadline_ms = v0 + 180000;
    }

    entry fun join_dominoes<T0>(arg0: &mut DominoesMatch<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 1);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < arg0.lobby_deadline_ms, 5);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(v1 != arg0.host, 8);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.stake, 0);
        0x2::balance::join<T0>(&mut arg0.pot, 0x2::coin::into_balance<T0>(arg1));
        arg0.guest = v1;
        arg0.phase = 1;
        arg0.setup_deadline_ms = v0 + 180000;
    }

    fun join_hangman<T0>(arg0: &mut HangmanMatch<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 1);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < arg0.lobby_deadline_ms, 5);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(v1 != arg0.setter, 8);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.stake, 0);
        0x2::balance::join<T0>(&mut arg0.pot, 0x2::coin::into_balance<T0>(arg1));
        arg0.guesser = v1;
        arg0.phase = 1;
        arg0.setup_deadline_ms = v0 + 180000;
    }

    entry fun join_jason_battlefield(arg0: &mut BattlefieldMatch<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        join_battlefield<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun join_jason_hangman(arg0: &mut HangmanMatch<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        join_hangman<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun join_sui_battlefield(arg0: &mut BattlefieldMatch<0x2::sui::SUI>, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        join_battlefield<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    entry fun join_sui_hangman(arg0: &mut HangmanMatch<0x2::sui::SUI>, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        join_hangman<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    entry fun pass_dominoes_turn<T0>(arg0: &mut DominoesMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2, 1);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        let v1 = if (arg0.turn_is_host) {
            arg0.host
        } else {
            arg0.guest
        };
        assert!(0x2::tx_context::sender(arg2) == v1, 3);
        arg0.consecutive_passes = arg0.consecutive_passes + 1;
        if (arg0.consecutive_passes >= 2) {
            arg0.phase = 3;
            let v2 = &mut arg0.pot;
            settle_split<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.host, arg0.guest, v2, arg2);
            return
        };
        arg0.turn_is_host = !arg0.turn_is_host;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    entry fun play_dominoes_tile<T0>(arg0: &mut DominoesMatch<T0>, arg1: u256, arg2: u8, arg3: u8, arg4: u8, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2, 1);
        let v0 = 0x2::clock::timestamp_ms(arg6);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        let v1 = 0x2::tx_context::sender(arg7);
        let v2 = if (arg0.turn_is_host) {
            arg0.host
        } else {
            arg0.guest
        };
        assert!(v1 == v2, 3);
        let v3 = if (arg2 < 28) {
            if (arg3 <= 6) {
                arg4 <= 6
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 7);
        let (v4, v5) = if (arg0.action_seq == 0) {
            assert!(arg0.open_left == 255 && arg0.open_right == 255, 7);
            (255, 255)
        } else {
            assert!(arg0.open_left <= 6 && arg0.open_right <= 6, 7);
            ((arg0.open_left as u256), (arg0.open_right as u256))
        };
        assert!(is_valid_domino_transition(arg0.action_seq, arg0.open_left, arg0.open_right, arg2, arg3, arg4), 7);
        let v6 = if (arg0.turn_is_host) {
            arg0.host_hand_commitment
        } else {
            arg0.guest_hand_commitment
        };
        let v7 = arg0.action_seq + 1;
        assert!(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::verify_dominoes_play_v1(arg0.match_nonce, (v7 as u256), v6, arg1, (arg2 as u256), v4, v5, arg5), 4);
        arg0.action_seq = v7;
        arg0.open_left = arg3;
        arg0.open_right = arg4;
        arg0.consecutive_passes = 0;
        let v8 = 0x2::object::uid_to_inner(&arg0.id);
        let v9 = DominoesPlayEvent{
            match_id    : v8,
            sequence    : v7,
            player      : v1,
            played_tile : arg2,
            open_left   : arg3,
            open_right  : arg4,
        };
        0x2::event::emit<DominoesPlayEvent>(v9);
        if (arg0.turn_is_host) {
            arg0.host_hand_commitment = arg1;
            arg0.host_tiles_left = arg0.host_tiles_left - 1;
            if (arg0.host_tiles_left == 0) {
                arg0.phase = 3;
                let v10 = &mut arg0.pot;
                settle_winner<T0>(v8, arg0.host, v10, arg7);
                return
            };
        } else {
            arg0.guest_hand_commitment = arg1;
            arg0.guest_tiles_left = arg0.guest_tiles_left - 1;
            if (arg0.guest_tiles_left == 0) {
                arg0.phase = 3;
                let v11 = &mut arg0.pot;
                settle_winner<T0>(v8, arg0.guest, v11, arg7);
                return
            };
        };
        arg0.turn_is_host = !arg0.turn_is_host;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    fun refund_both<T0>(arg0: 0x2::object::ID, arg1: address, arg2: address, arg3: u64, arg4: &mut 0x2::balance::Balance<T0>, arg5: &mut 0x2::tx_context::TxContext) {
        issue_payout<T0>(arg0, arg1, 0x2::balance::split<T0>(arg4, arg3), arg5);
        issue_payout<T0>(arg0, arg2, 0x2::balance::split<T0>(arg4, arg3), arg5);
    }

    entry fun refund_expired_battlefield<T0>(arg0: &mut BattlefieldMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        if (arg0.phase == 0) {
            assert!(0x2::clock::timestamp_ms(arg1) >= arg0.lobby_deadline_ms, 5);
            arg0.phase = 4;
            let v0 = 0x2::balance::value<T0>(&arg0.pot);
            if (v0 > 0) {
                issue_payout<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.host, 0x2::balance::split<T0>(&mut arg0.pot, v0), arg2);
            };
        } else {
            assert!(arg0.phase == 1, 1);
            assert!(0x2::clock::timestamp_ms(arg1) >= arg0.setup_deadline_ms, 5);
            arg0.phase = 4;
            let v1 = &mut arg0.pot;
            refund_both<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.host, arg0.guest, arg0.stake, v1, arg2);
        };
    }

    entry fun refund_expired_dominoes<T0>(arg0: &mut DominoesMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        if (arg0.phase == 0) {
            assert!(0x2::clock::timestamp_ms(arg1) >= arg0.lobby_deadline_ms, 5);
            arg0.phase = 4;
            let v0 = 0x2::balance::value<T0>(&arg0.pot);
            if (v0 > 0) {
                issue_payout<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.host, 0x2::balance::split<T0>(&mut arg0.pot, v0), arg2);
            };
        } else {
            assert!(arg0.phase == 1, 1);
            assert!(0x2::clock::timestamp_ms(arg1) >= arg0.setup_deadline_ms, 5);
            arg0.phase = 4;
            let v1 = &mut arg0.pot;
            refund_both<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.host, arg0.guest, arg0.stake, v1, arg2);
        };
    }

    entry fun refund_expired_hangman<T0>(arg0: &mut HangmanMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        if (arg0.phase == 0) {
            assert!(0x2::clock::timestamp_ms(arg1) >= arg0.lobby_deadline_ms, 5);
            arg0.phase = 4;
            let v0 = 0x2::balance::value<T0>(&arg0.pot);
            if (v0 > 0) {
                issue_payout<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.setter, 0x2::balance::split<T0>(&mut arg0.pot, v0), arg2);
            };
        } else {
            assert!(arg0.phase == 1, 1);
            assert!(0x2::clock::timestamp_ms(arg1) >= arg0.setup_deadline_ms, 5);
            arg0.phase = 4;
            let v1 = &mut arg0.pot;
            refund_both<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.setter, arg0.guesser, arg0.stake, v1, arg2);
        };
    }

    entry fun request_hangman_word_reveal<T0>(arg0: &mut HangmanMatch<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2 && !arg0.awaiting_proof, 1);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        assert!(0x2::tx_context::sender(arg2) == arg0.guesser, 3);
        let v1 = HangmanRevealRequestKey{marker: true};
        assert!(!0x2::dynamic_field::exists_<HangmanRevealRequestKey>(&arg0.id, v1), 6);
        0x2::dynamic_field::add<HangmanRevealRequestKey, bool>(&mut arg0.id, v1, true);
        arg0.turn_deadline_ms = v0 + 120000;
    }

    fun resolve_battlefield_shot<T0>(arg0: &mut BattlefieldMatch<T0>, arg1: bool, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2 && arg0.awaiting_proof, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        let v1 = if (arg0.turn_is_host) {
            arg0.guest
        } else {
            arg0.host
        };
        let v2 = if (arg0.turn_is_host) {
            arg0.host
        } else {
            arg0.guest
        };
        assert!(0x2::tx_context::sender(arg4) == v1, 3);
        let v3 = if (arg0.turn_is_host) {
            arg0.guest_fleet_commitment
        } else {
            arg0.host_fleet_commitment
        };
        let v4 = if (arg1) {
            1
        } else {
            0
        };
        assert!(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::verify_battlefield_shot_v1(arg0.match_nonce, (arg0.action_seq as u256), v3, (arg0.pending_shot_cell as u256), v4, arg2), 4);
        let v5 = 0x2::object::uid_to_inner(&arg0.id);
        let v6 = BattlefieldShotEvent{
            match_id  : v5,
            sequence  : arg0.action_seq,
            shooter   : v2,
            shot_cell : arg0.pending_shot_cell,
            hit       : arg1,
        };
        0x2::event::emit<BattlefieldShotEvent>(v6);
        arg0.awaiting_proof = false;
        arg0.pending_shot_cell = 255;
        if (arg1) {
            if (arg0.turn_is_host) {
                arg0.host_hits = arg0.host_hits + 1;
                if (arg0.host_hits == 3) {
                    arg0.phase = 3;
                    let v7 = &mut arg0.pot;
                    settle_winner<T0>(v5, arg0.host, v7, arg4);
                    return
                };
            } else {
                arg0.guest_hits = arg0.guest_hits + 1;
                if (arg0.guest_hits == 3) {
                    arg0.phase = 3;
                    let v8 = &mut arg0.pot;
                    settle_winner<T0>(v5, arg0.guest, v8, arg4);
                    return
                };
            };
        };
        arg0.turn_is_host = !arg0.turn_is_host;
        arg0.turn_deadline_ms = v0 + 120000;
    }

    entry fun resolve_hangman_guess<T0>(arg0: &mut HangmanMatch<T0>, arg1: u64, arg2: u8, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2 && arg0.awaiting_proof, 1);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 < arg0.turn_deadline_ms, 5);
        assert!(0x2::tx_context::sender(arg5) == arg0.setter, 3);
        assert!(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::verify_hangman_guess_v1(arg0.match_nonce, (arg0.action_seq as u256), arg0.word_commitment, (arg0.pending_letter as u256), (arg0.revealed_mask as u256) + (arg0.misses_remaining as u256) * 4096, (arg1 as u256) + (arg2 as u256) * 4096, arg3), 4);
        let v1 = 0x2::object::uid_to_inner(&arg0.id);
        arg0.revealed_mask = arg1;
        arg0.misses_remaining = arg2;
        arg0.awaiting_proof = false;
        arg0.pending_letter = 0;
        let v2 = HangmanGuessEvent{
            match_id         : v1,
            sequence         : arg0.action_seq,
            letter           : arg0.pending_letter,
            revealed_mask    : arg1,
            misses_remaining : arg2,
        };
        0x2::event::emit<HangmanGuessEvent>(v2);
        if (arg0.misses_remaining == 0) {
            arg0.phase = 3;
            let v3 = &mut arg0.pot;
            settle_winner<T0>(v1, arg0.setter, v3, arg5);
            return
        };
        arg0.turn_deadline_ms = v0 + 120000;
    }

    entry fun resolve_jason_battlefield_shot(arg0: &mut BattlefieldMatch<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: bool, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        resolve_battlefield_shot<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun resolve_sui_battlefield_shot(arg0: &mut BattlefieldMatch<0x2::sui::SUI>, arg1: bool, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        resolve_battlefield_shot<0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun reveal_and_settle_hangman<T0>(arg0: &mut HangmanMatch<T0>, arg1: vector<u256>, arg2: u8, arg3: u256, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 2, 1);
        let v0 = if (0x1::vector::length<u256>(&arg1) == 12) {
            if (arg2 >= 4) {
                arg2 <= 12
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 7);
        let v1 = 0x1::vector::empty<u256>();
        let v2 = &mut v1;
        0x1::vector::push_back<u256>(v2, 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::domain_hangman_word_v1());
        0x1::vector::push_back<u256>(v2, arg0.match_nonce);
        0x1::vector::push_back<u256>(v2, 0x2::poseidon::poseidon_bn254(&arg1));
        0x1::vector::push_back<u256>(v2, (arg2 as u256));
        0x1::vector::push_back<u256>(v2, arg3);
        assert!(0x2::poseidon::poseidon_bn254(&v1) == arg0.word_commitment, 10);
        assert!(arg0.revealed_mask == (1 << arg2) - 1, 7);
        let v3 = HangmanRevealRequestKey{marker: true};
        if (0x2::dynamic_field::exists_<HangmanRevealRequestKey>(&arg0.id, v3)) {
            0x2::dynamic_field::remove<HangmanRevealRequestKey, bool>(&mut arg0.id, v3);
        };
        arg0.phase = 3;
        let v4 = &mut arg0.pot;
        settle_winner<T0>(0x2::object::uid_to_inner(&arg0.id), arg0.guesser, v4, arg4);
    }

    fun settle_split<T0>(arg0: 0x2::object::ID, arg1: address, arg2: address, arg3: &mut 0x2::balance::Balance<T0>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(arg3);
        let v1 = v0 * 250 / 10000;
        let v2 = v0 - v1;
        let v3 = v2 / 2;
        let v4 = v2 - v3 * 2;
        if (v3 + v4 > 0) {
            issue_payout<T0>(arg0, arg1, 0x2::balance::split<T0>(arg3, v3 + v4), arg4);
        };
        if (v3 > 0) {
            issue_payout<T0>(arg0, arg2, 0x2::balance::split<T0>(arg3, v3), arg4);
        };
        if (v1 > 0) {
            issue_payout<T0>(arg0, @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4, 0x2::balance::split<T0>(arg3, v1), arg4);
        };
    }

    fun settle_winner<T0>(arg0: 0x2::object::ID, arg1: address, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(arg2);
        let v1 = v0 * 250 / 10000;
        let v2 = v0 - v1;
        if (v2 > 0) {
            issue_payout<T0>(arg0, arg1, 0x2::balance::split<T0>(arg2, v2), arg3);
        };
        if (v1 > 0) {
            issue_payout<T0>(arg0, @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4, 0x2::balance::split<T0>(arg2, v1), arg3);
        };
    }

    fun submit_battlefield_fleet<T0>(arg0: &mut BattlefieldMatch<T0>, arg1: u256, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 1, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(v0 < arg0.setup_deadline_ms, 5);
        let v1 = 0x2::tx_context::sender(arg4);
        let v2 = v1 == arg0.host;
        assert!(v2 || v1 == arg0.guest, 2);
        let v3 = if (v2) {
            0
        } else {
            1
        };
        if (v2) {
            assert!(!arg0.host_fleet_ready, 6);
        } else {
            assert!(!arg0.guest_fleet_ready, 6);
        };
        assert!(0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::privacy_verifiers::verify_battlefield_fleet_v1(arg0.match_nonce, v3, arg1, arg2), 4);
        if (v2) {
            arg0.host_fleet_commitment = arg1;
            arg0.host_fleet_ready = true;
        } else {
            arg0.guest_fleet_commitment = arg1;
            arg0.guest_fleet_ready = true;
        };
        if (arg0.host_fleet_ready && arg0.guest_fleet_ready) {
            arg0.phase = 2;
            arg0.turn_is_host = true;
            arg0.turn_deadline_ms = v0 + 120000;
        };
    }

    entry fun submit_jason_battlefield_fleet(arg0: &mut BattlefieldMatch<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: u256, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        submit_battlefield_fleet<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun submit_sui_battlefield_fleet(arg0: &mut BattlefieldMatch<0x2::sui::SUI>, arg1: u256, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        submit_battlefield_fleet<0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

