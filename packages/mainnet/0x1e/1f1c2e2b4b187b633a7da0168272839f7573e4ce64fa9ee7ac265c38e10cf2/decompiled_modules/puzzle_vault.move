module 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::puzzle_vault {
    struct PuzzleVault has key {
        id: 0x2::object::UID,
        solution_hash: vector<u8>,
        solution_hash_set: bool,
        solved: bool,
        attempts: 0x2::table::Table<address, Attempt>,
        wallet_cooldown: 0x2::table::Table<address, u64>,
        bot_cooldown: 0x2::table::Table<0x2::object::ID, u64>,
        attempt_count: 0x2::table::Table<address, u64>,
        bot_attempt_count: 0x2::table::Table<0x2::object::ID, u64>,
    }

    struct Attempt has drop, store {
        bot_id: 0x2::object::ID,
        commit: vector<u8>,
        committed_at_ms: u64,
    }

    struct CrackerWon has copy, drop {
        winner: address,
        bot_id: 0x2::object::ID,
    }

    struct RevealFailed has copy, drop {
        who: address,
        bot_id: 0x2::object::ID,
    }

    fun append_bytes(arg0: &mut vector<u8>, arg1: &vector<u8>) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg1)) {
            0x1::vector::push_back<u8>(arg0, *0x1::vector::borrow<u8>(arg1, v0));
            v0 = v0 + 1;
        };
    }

    fun append_len_prefixed(arg0: &mut vector<u8>, arg1: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg1);
        let v1 = 0x2::bcs::to_bytes<u64>(&v0);
        append_bytes(arg0, &v1);
        append_bytes(arg0, arg1);
    }

    public fun attempt_count(arg0: &PuzzleVault, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.attempt_count, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.attempt_count, arg1)
        } else {
            0
        }
    }

    public fun bot_attempt_count(arg0: &PuzzleVault, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.bot_attempt_count, arg1)) {
            *0x2::table::borrow<0x2::object::ID, u64>(&arg0.bot_attempt_count, arg1)
        } else {
            0
        }
    }

    fun bot_count_of(arg0: &0x2::table::Table<0x2::object::ID, u64>, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, u64>(arg0, arg1)) {
            *0x2::table::borrow<0x2::object::ID, u64>(arg0, arg1)
        } else {
            0
        }
    }

    fun bot_id_in_kiosk(arg0: &0x2::kiosk::Kiosk, arg1: &0x2::kiosk::KioskOwnerCap, arg2: 0x2::object::ID) : 0x2::object::ID {
        let v0 = 0x2::kiosk::borrow<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg0, arg1, arg2);
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::slot(v0);
        0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(v0)
    }

    fun bump_bot(arg0: &mut PuzzleVault, arg1: 0x2::object::ID, arg2: u64) {
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.bot_attempt_count, arg1)) {
            *0x2::table::borrow_mut<0x2::object::ID, u64>(&mut arg0.bot_attempt_count, arg1) = arg2;
        } else {
            0x2::table::add<0x2::object::ID, u64>(&mut arg0.bot_attempt_count, arg1, arg2);
        };
    }

    fun bump_wallet(arg0: &mut PuzzleVault, arg1: address, arg2: u64) {
        if (0x2::table::contains<address, u64>(&arg0.attempt_count, arg1)) {
            *0x2::table::borrow_mut<address, u64>(&mut arg0.attempt_count, arg1) = arg2;
        } else {
            0x2::table::add<address, u64>(&mut arg0.attempt_count, arg1, arg2);
        };
    }

    public entry fun commit_attempt(arg0: &mut PuzzleVault, arg1: &mut 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::CollectionState, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::assert_version(arg1);
        assert!(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::cracker_unlocked(arg1), 60);
        assert!(arg0.solution_hash_set, 66);
        assert!(!arg0.solved, 65);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 63);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2);
        let v2 = 0x2::clock::timestamp_ms(arg5);
        cooldown_ok(arg0, v0, v1, v2);
        let v3 = count_of(&arg0.attempt_count, v0) + 1;
        let v4 = bot_count_of(&arg0.bot_attempt_count, v1) + 1;
        let v5 = if (v3 > v4) {
            v3
        } else {
            v4
        };
        let v6 = 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::boombox::take_fee_payment(arg1, arg3, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::fees::puzzle_fee_mist(v5), arg6);
        if (0x2::coin::value<0x2::sui::SUI>(&v6) == 0) {
            0x2::coin::destroy_zero<0x2::sui::SUI>(v6);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(v6, 0x2::tx_context::sender(arg6));
        };
        bump_wallet(arg0, v0, v3);
        bump_bot(arg0, v1, v4);
        touch_cooldown(arg0, v0, v1, v2);
        let v7 = Attempt{
            bot_id          : v1,
            commit          : arg4,
            committed_at_ms : v2,
        };
        if (0x2::table::contains<address, Attempt>(&arg0.attempts, v0)) {
            *0x2::table::borrow_mut<address, Attempt>(&mut arg0.attempts, v0) = v7;
        } else {
            0x2::table::add<address, Attempt>(&mut arg0.attempts, v0, v7);
        };
    }

    fun cooldown_ok(arg0: &PuzzleVault, arg1: address, arg2: 0x2::object::ID, arg3: u64) {
        if (0x2::table::contains<address, u64>(&arg0.wallet_cooldown, arg1)) {
            assert!(arg3 >= *0x2::table::borrow<address, u64>(&arg0.wallet_cooldown, arg1) + 300000, 62);
        };
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.bot_cooldown, arg2)) {
            assert!(arg3 >= *0x2::table::borrow<0x2::object::ID, u64>(&arg0.bot_cooldown, arg2) + 300000, 62);
        };
    }

    fun count_of(arg0: &0x2::table::Table<address, u64>, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(arg0, arg1)) {
            *0x2::table::borrow<address, u64>(arg0, arg1)
        } else {
            0
        }
    }

    public(friend) fun create(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = PuzzleVault{
            id                : 0x2::object::new(arg0),
            solution_hash     : b"",
            solution_hash_set : false,
            solved            : false,
            attempts          : 0x2::table::new<address, Attempt>(arg0),
            wallet_cooldown   : 0x2::table::new<address, u64>(arg0),
            bot_cooldown      : 0x2::table::new<0x2::object::ID, u64>(arg0),
            attempt_count     : 0x2::table::new<address, u64>(arg0),
            bot_attempt_count : 0x2::table::new<0x2::object::ID, u64>(arg0),
        };
        0x2::transfer::share_object<PuzzleVault>(v0);
    }

    public fun is_solved(arg0: &PuzzleVault) : bool {
        arg0.solved
    }

    fun pieces_match_vault(arg0: &PuzzleVault, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>, arg5: &vector<u8>) : bool {
        solution_hash_of(arg1, arg2, arg3, arg4, arg5) == arg0.solution_hash
    }

    fun reveal_and_lock(arg0: &mut PuzzleVault, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: 0x2::object::ID, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &mut 0x2::kiosk::Kiosk, arg10: &0x2::kiosk::KioskOwnerCap, arg11: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        if (reveal_inner(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg12, arg13)) {
            0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::kiosk_ops::lock_item<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>(arg9, arg10, arg11, 0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::mint_cracker(0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::render::standalone(arg1, b"module:cracker", b"FREQUENCY CRACKER"), arg13));
            let v0 = CrackerWon{
                winner : 0x2::tx_context::sender(arg13),
                bot_id : arg2,
            };
            0x2::event::emit<CrackerWon>(v0);
        };
    }

    public entry fun reveal_attempt(arg0: &mut PuzzleVault, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &mut 0x2::kiosk::Kiosk, arg10: &0x2::kiosk::KioskOwnerCap, arg11: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        reveal_and_lock(arg0, arg1, 0x2::object::id<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot>(arg2), arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
    }

    public entry fun reveal_attempt_in_kiosk(arg0: &mut PuzzleVault, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        let v0 = bot_id_in_kiosk(arg2, arg3, arg4);
        reveal_and_lock(arg0, arg1, v0, arg5, arg6, arg7, arg8, arg9, arg10, arg2, arg3, arg11, arg12, arg13);
    }

    fun reveal_inner(arg0: &mut PuzzleVault, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: 0x2::object::ID, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : bool {
        assert!(!arg0.solved, 65);
        assert!(0x1::vector::length<u8>(&arg3) >= 8, 69);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(0x2::table::contains<address, Attempt>(&arg0.attempts, v0), 67);
        let v1 = 0x2::table::borrow<address, Attempt>(&arg0.attempts, v0);
        assert!(v1.bot_id == arg2, 63);
        assert!(0x2::clock::timestamp_ms(arg9) >= v1.committed_at_ms + 10000, 61);
        let v2 = salted_commit(v0, &arg3, &arg4, &arg5, &arg6, &arg7, &arg8) == v1.commit && pieces_match_vault(arg0, &arg4, &arg5, &arg6, &arg7, &arg8);
        0x2::table::remove<address, Attempt>(&mut arg0.attempts, v0);
        if (v2) {
            arg0.solved = true;
            true
        } else {
            let v4 = RevealFailed{
                who    : v0,
                bot_id : arg2,
            };
            0x2::event::emit<RevealFailed>(v4);
            false
        }
    }

    public entry fun reveal_or_fail(arg0: &mut PuzzleVault, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::BoomboxBot, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: &mut 0x2::kiosk::Kiosk, arg10: &0x2::kiosk::KioskOwnerCap, arg11: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        reveal_attempt(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
    }

    public entry fun reveal_or_fail_in_kiosk(arg0: &mut PuzzleVault, arg1: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::registry::TraitRegistry, arg2: &mut 0x2::kiosk::Kiosk, arg3: &0x2::kiosk::KioskOwnerCap, arg4: 0x2::object::ID, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::transfer_policy::TransferPolicy<0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::nft::FrequencyCracker>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        reveal_attempt_in_kiosk(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
    }

    public fun salted_commit(arg0: address, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>, arg5: &vector<u8>, arg6: &vector<u8>) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<address>(&arg0);
        let v1 = &mut v0;
        append_len_prefixed(v1, arg1);
        let v2 = &mut v0;
        append_len_prefixed(v2, arg2);
        let v3 = &mut v0;
        append_len_prefixed(v3, arg3);
        let v4 = &mut v0;
        append_len_prefixed(v4, arg4);
        let v5 = &mut v0;
        append_len_prefixed(v5, arg5);
        let v6 = &mut v0;
        append_len_prefixed(v6, arg6);
        0x2::hash::blake2b256(&v0)
    }

    entry fun set_solution_hash(arg0: &0x1e1f1c2e2b4b187b633a7da0168272839f7573e4ce64fa9ee7ac265c38e10cf2::admin::AdminCap, arg1: &mut PuzzleVault, arg2: vector<u8>) {
        assert!(!arg1.solved, 65);
        assert!(!arg1.solution_hash_set, 68);
        assert!(0x1::vector::length<u8>(&arg2) == 32, 66);
        arg1.solution_hash = arg2;
        arg1.solution_hash_set = true;
    }

    public fun solution_hash_of(arg0: &vector<u8>, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>, arg4: &vector<u8>) : vector<u8> {
        let v0 = b"";
        let v1 = &mut v0;
        append_len_prefixed(v1, arg0);
        let v2 = &mut v0;
        append_len_prefixed(v2, arg1);
        let v3 = &mut v0;
        append_len_prefixed(v3, arg2);
        let v4 = &mut v0;
        append_len_prefixed(v4, arg3);
        let v5 = &mut v0;
        append_len_prefixed(v5, arg4);
        0x2::hash::blake2b256(&v0)
    }

    public fun solution_hash_set(arg0: &PuzzleVault) : bool {
        arg0.solution_hash_set
    }

    fun touch_cooldown(arg0: &mut PuzzleVault, arg1: address, arg2: 0x2::object::ID, arg3: u64) {
        if (0x2::table::contains<address, u64>(&arg0.wallet_cooldown, arg1)) {
            *0x2::table::borrow_mut<address, u64>(&mut arg0.wallet_cooldown, arg1) = arg3;
        } else {
            0x2::table::add<address, u64>(&mut arg0.wallet_cooldown, arg1, arg3);
        };
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.bot_cooldown, arg2)) {
            *0x2::table::borrow_mut<0x2::object::ID, u64>(&mut arg0.bot_cooldown, arg2) = arg3;
        } else {
            0x2::table::add<0x2::object::ID, u64>(&mut arg0.bot_cooldown, arg2, arg3);
        };
    }

    public fun wallet_cooldown_ms(arg0: &PuzzleVault, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.wallet_cooldown, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.wallet_cooldown, arg1)
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

