module 0xe48575025991a198b84b87c7525ea5ce657f7934a4e60973c111698d7179496d::paper_lottery {
    struct LotteryCreated has copy, drop {
        lottery_id: 0x2::object::ID,
        creator: address,
        prize_pool: u64,
        challenge_timeout_ms: u64,
        proof_timeout_ms: u64,
    }

    struct RegistrationClosed has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_count: u64,
    }

    struct ParticipantRegistered has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        player: address,
        weight: u64,
    }

    struct DelegateSet has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        delegate: address,
    }

    struct ExitRequested has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
    }

    struct LotteryFinalized has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        winner: address,
    }

    struct LotteryCancelled has copy, drop {
        lottery_id: 0x2::object::ID,
        seed: u64,
    }

    struct RegistrationWithdrawn has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        amount: u64,
    }

    struct FrontierTicketCreated has copy, drop {
        lottery_id: 0x2::object::ID,
        frontier_ticket_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        aggregate_weight: u64,
        round: u64,
        source_kind: u8,
    }

    struct FrontierTicketConsumed has copy, drop {
        lottery_id: 0x2::object::ID,
        frontier_ticket_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
    }

    struct DuelOpened has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        round: u64,
        player_a: 0x2::object::ID,
        player_b: 0x2::object::ID,
    }

    struct DuelResolved has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        winner: 0x2::object::ID,
        loser: 0x2::object::ID,
        reason: u8,
    }

    struct CommitmentSubmitted has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        participant: 0x2::object::ID,
        commitment: vector<u8>,
    }

    struct HashDuelSettled has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        round: u64,
        player_a: 0x2::object::ID,
        player_b: 0x2::object::ID,
        weight_a: u64,
        weight_b: u64,
        commitment_a: 0x1::option::Option<vector<u8>>,
        commitment_b: 0x1::option::Option<vector<u8>>,
        secret_a: 0x1::option::Option<vector<u8>>,
        secret_b: 0x1::option::Option<vector<u8>>,
        draw: 0x1::option::Option<vector<u8>>,
        winner: 0x2::object::ID,
        reason: u8,
    }

    struct SecretRevealed has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        participant: 0x2::object::ID,
    }

    struct PrizeClaimed has copy, drop {
        lottery_id: 0x2::object::ID,
        winner: address,
        amount: u64,
    }

    struct StakeToppedUp has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        amount: u64,
        new_aggregate_weight: u64,
    }

    struct SubtreePruned has copy, drop {
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        amount: u64,
    }

    struct Lottery has key {
        id: 0x2::object::UID,
        creator: address,
        prize_pool: 0x2::balance::Balance<0x2::sui::SUI>,
        state: u8,
        challenge_timeout_ms: u64,
        proof_timeout_ms: u64,
        participant_count: u64,
        active_participant_count: u64,
        final_winner: 0x1::option::Option<address>,
        duel_mode: u8,
        max_total_stake: u64,
        total_staked: u64,
        late_join_deadline_ms: u64,
        registration_deadline_ms: u64,
        log_hash: vector<u8>,
        log_len: u64,
    }

    struct Participant has store, key {
        id: 0x2::object::UID,
        lottery_id: 0x2::object::ID,
        player: address,
        initial_weight: u64,
        aggregate_weight: u64,
        vrf_public_key: vector<u8>,
        active_frontier_ticket: 0x1::option::Option<0x2::object::ID>,
        status: u8,
        wins: u64,
        round: u64,
        prize_claimed: bool,
        exit_requested: bool,
        delegate: address,
    }

    struct FrontierTicket has key {
        id: 0x2::object::UID,
        lottery_id: 0x2::object::ID,
        participant_id: 0x2::object::ID,
        aggregate_weight: u64,
        round: u64,
        source_kind: u8,
        source_duel: 0x1::option::Option<0x2::object::ID>,
        status: u8,
    }

    struct PaperGame has drop {
        dummy_field: bool,
    }

    struct FltKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FltPool has store {
        balance: 0x2::balance::Balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>,
    }

    struct AccountKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HashDuel has key {
        id: 0x2::object::UID,
        lottery_id: 0x2::object::ID,
        round: u64,
        player_a: 0x2::object::ID,
        player_b: 0x2::object::ID,
        weight_a: u64,
        weight_b: u64,
        state: u8,
        commitment_a: 0x1::option::Option<vector<u8>>,
        commitment_b: 0x1::option::Option<vector<u8>>,
        secret_a: 0x1::option::Option<vector<u8>>,
        secret_b: 0x1::option::Option<vector<u8>>,
        draw: 0x1::option::Option<vector<u8>>,
        winner: 0x1::option::Option<0x2::object::ID>,
        commit_deadline_ms: u64,
        reveal_deadline_ms: 0x1::option::Option<u64>,
    }

    public fun account_of(arg0: &Participant) : 0x2::object::ID {
        let v0 = AccountKey{dummy_field: false};
        *0x2::dynamic_field::borrow<AccountKey, 0x2::object::ID>(&arg0.id, v0)
    }

    fun acts_for(arg0: &Participant, arg1: address) : bool {
        arg0.player == arg1 || arg0.delegate == arg1
    }

    fun add_flt_participant(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 >= 100000000, 2);
        add_to_total_stake(arg0, arg3);
        let v0 = PaperGame{dummy_field: false};
        let v1 = flt_balance(arg0);
        0x2::balance::join<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(v1, 0x2::coin::into_balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::stake_for_game<PaperGame>(v0, arg1, arg2, arg3, arg4)));
        let v2 = 0x2::tx_context::sender(arg4);
        new_participant(arg0, arg3, b"", 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::owner(arg2), v2, 0x1::option::some<0x2::object::ID>(0x2::object::id<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account>(arg2)), arg4);
    }

    fun add_participant(arg0: &mut Lottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 >= 100000000, 2);
        add_to_total_stake(arg0, v0);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.prize_pool, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v1 = 0x2::tx_context::sender(arg4);
        new_participant(arg0, v0, arg2, v1, arg3, 0x1::option::none<0x2::object::ID>(), arg4);
    }

    fun add_to_total_stake(arg0: &mut Lottery, arg1: u64) {
        assert!(arg1 <= arg0.max_total_stake - arg0.total_staked, 24);
        arg0.total_staked = arg0.total_staked + arg1;
    }

    fun advance_winner(arg0: &mut Lottery, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: &mut Participant, arg5: &mut Participant, arg6: bool, arg7: u8, arg8: bool, arg9: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = if (arg6) {
            (arg4, arg5)
        } else {
            (arg5, arg4)
        };
        v0.aggregate_weight = v0.aggregate_weight + v1.aggregate_weight;
        v0.wins = v0.wins + 1;
        v0.round = arg3 + 1;
        v0.status = 0;
        v1.status = 2;
        v1.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        arg0.active_participant_count = arg0.active_participant_count - 1;
        if (arg8) {
            let v2 = FrontierTicket{
                id               : 0x2::object::new(arg9),
                lottery_id       : arg1,
                participant_id   : 0x2::object::id<Participant>(v0),
                aggregate_weight : v0.aggregate_weight,
                round            : v0.round,
                source_kind      : 1,
                source_duel      : 0x1::option::some<0x2::object::ID>(arg2),
                status           : 0,
            };
            let v3 = 0x2::object::id<FrontierTicket>(&v2);
            v0.active_frontier_ticket = 0x1::option::some<0x2::object::ID>(v3);
            let v4 = FrontierTicketCreated{
                lottery_id         : arg1,
                frontier_ticket_id : v3,
                participant_id     : 0x2::object::id<Participant>(v0),
                aggregate_weight   : v0.aggregate_weight,
                round              : v0.round,
                source_kind        : 1,
            };
            0x2::event::emit<FrontierTicketCreated>(v4);
            0x2::transfer::share_object<FrontierTicket>(v2);
        } else {
            v0.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        };
        if (arg0.active_participant_count == 1) {
            arg0.state = 2;
            arg0.final_winner = 0x1::option::some<address>(v0.player);
        };
        let v5 = DuelResolved{
            lottery_id : arg1,
            duel_id    : arg2,
            winner     : 0x2::object::id<Participant>(v0),
            loser      : 0x2::object::id<Participant>(v1),
            reason     : arg7,
        };
        0x2::event::emit<DuelResolved>(v5);
    }

    fun apply_top_up(arg0: &mut Lottery, arg1: &mut Participant, arg2: &mut FrontierTicket, arg3: u64) {
        arg1.aggregate_weight = arg1.aggregate_weight + arg3;
        arg2.aggregate_weight = arg1.aggregate_weight;
        let v0 = StakeToppedUp{
            lottery_id           : 0x2::object::id<Lottery>(arg0),
            participant_id       : 0x2::object::id<Participant>(arg1),
            amount               : arg3,
            new_aggregate_weight : arg1.aggregate_weight,
        };
        record(arg0, 5, 0x1::bcs::to_bytes<StakeToppedUp>(&v0));
        0x2::event::emit<StakeToppedUp>(v0);
    }

    fun bytes_to_u256(arg0: &vector<u8>) : u256 {
        assert!(0x1::vector::length<u8>(arg0) >= 32, 9);
        let v0 = 0;
        let v1 = 0;
        while (v1 < 32) {
            let v2 = v0 << 8;
            v0 = v2 | (*0x1::vector::borrow<u8>(arg0, v1) as u256);
            v1 = v1 + 1;
        };
        v0
    }

    public fun cancel_unstarted(arg0: &mut Lottery, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state == 0, 1);
        assert!(0x2::tx_context::sender(arg2) == arg0.creator, 0);
        assert!(0x2::clock::timestamp_ms(arg1) > arg0.registration_deadline_ms, 26);
        assert!(arg0.active_participant_count < 2, 1);
        let v0 = if (is_flt(arg0)) {
            0
        } else {
            0x2::balance::value<0x2::sui::SUI>(&arg0.prize_pool) - arg0.total_staked
        };
        arg0.state = 3;
        let v1 = LotteryCancelled{
            lottery_id : 0x2::object::id<Lottery>(arg0),
            seed       : v0,
        };
        record(arg0, 8, 0x1::bcs::to_bytes<LotteryCancelled>(&v1));
        0x2::event::emit<LotteryCancelled>(v1);
        if (v0 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.prize_pool, v0), arg2), arg0.creator);
        };
    }

    fun check_top_up(arg0: &mut Lottery, arg1: &Participant, arg2: &FrontierTicket, arg3: u64, arg4: bool, arg5: &0x2::clock::Clock) {
        assert!(arg0.state == 1, 16);
        assert!(joins_open(arg0, arg5), 25);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg2.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg4, 4);
        assert!(arg1.status == 0, 5);
        assert!(arg2.status == 0, 14);
        assert!(arg2.participant_id == 0x2::object::id<Participant>(arg1), 13);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg1.active_frontier_ticket), 13);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg1.active_frontier_ticket) == 0x2::object::id<FrontierTicket>(arg2), 13);
        assert!(arg2.aggregate_weight == arg1.aggregate_weight, 15);
        assert!(arg2.round == arg1.round, 15);
        assert!(arg3 >= 100000000, 2);
        add_to_total_stake(arg0, arg3);
    }

    public fun claim_hash_timeout(arg0: &mut Lottery, arg1: &mut HashDuel, arg2: &mut Participant, arg3: &mut Participant, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.state == 1, 1);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(0x2::object::id<Participant>(arg2) == arg1.player_a, 4);
        assert!(0x2::object::id<Participant>(arg3) == arg1.player_b, 4);
        let (v0, v1) = if (arg1.state == 0) {
            assert!(0x2::clock::timestamp_ms(arg4) > arg1.commit_deadline_ms, 7);
            (0x1::option::is_some<vector<u8>>(&arg1.commitment_a), 0x1::option::is_some<vector<u8>>(&arg1.commitment_b))
        } else {
            assert!(arg1.state == 1, 1);
            assert!(0x2::clock::timestamp_ms(arg4) > *0x1::option::borrow<u64>(&arg1.reveal_deadline_ms), 7);
            (0x1::option::is_some<vector<u8>>(&arg1.secret_a), 0x1::option::is_some<vector<u8>>(&arg1.secret_b))
        };
        let (v2, v3) = if (v0 && !v1) {
            (true, 1)
        } else if (!v0 && v1) {
            (false, 2)
        } else {
            (true, 4)
        };
        resolve_hash_duel(arg0, arg1, arg2, arg3, v2, v3, true, arg5);
    }

    public fun claim_prize(arg0: &mut Lottery, arg1: &mut Participant, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        let v0 = acts_for(arg1, 0x2::tx_context::sender(arg2));
        take_pot(arg0, arg1, v0);
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg0.prize_pool);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.prize_pool, v1), arg2), arg1.player);
        emit_prize_claimed(arg0, arg1.player, v1);
    }

    public fun claim_prize_flt(arg0: &mut Lottery, arg1: &mut Participant, arg2: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg3: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        take_pot(arg0, arg1, true);
        let v0 = flt_balance(arg0);
        let v1 = 0x2::balance::value<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(v0);
        pay_participant(arg0, arg1, arg2, arg3, v1, arg4);
        emit_prize_claimed(arg0, arg1.player, v1);
    }

    public fun close_registration(arg0: &mut Lottery, arg1: &0x2::tx_context::TxContext) {
        assert!(arg0.state == 0, 1);
        assert!(0x2::tx_context::sender(arg1) == arg0.creator, 0);
        assert!(arg0.active_participant_count >= 2, 1);
        arg0.state = 1;
        let v0 = RegistrationClosed{
            lottery_id        : 0x2::object::id<Lottery>(arg0),
            participant_count : arg0.participant_count,
        };
        record(arg0, 3, 0x1::bcs::to_bytes<RegistrationClosed>(&v0));
        0x2::event::emit<RegistrationClosed>(v0);
    }

    public fun close_registration_after_deadline(arg0: &mut Lottery, arg1: &0x2::clock::Clock) {
        assert!(arg0.state == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg1) > arg0.registration_deadline_ms, 26);
        assert!(arg0.active_participant_count >= 2, 1);
        arg0.state = 1;
        let v0 = RegistrationClosed{
            lottery_id        : 0x2::object::id<Lottery>(arg0),
            participant_count : arg0.participant_count,
        };
        record(arg0, 3, 0x1::bcs::to_bytes<RegistrationClosed>(&v0));
        0x2::event::emit<RegistrationClosed>(v0);
    }

    fun commitment_of(arg0: &vector<u8>, arg1: u8, arg2: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::push_back<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, *arg2);
        let v1 = b"FAIRLOTTERY_HASH_V2/commit/0";
        0x1::vector::append<u8>(&mut v1, v0);
        let v2 = b"FAIRLOTTERY_HASH_V2/commit/1";
        0x1::vector::append<u8>(&mut v2, v0);
        let v3 = 0x1::hash::sha3_256(v1);
        0x1::vector::append<u8>(&mut v3, 0x1::hash::sha3_256(v2));
        v3
    }

    fun consume_frontier_pair(arg0: &Lottery, arg1: &mut FrontierTicket, arg2: &mut FrontierTicket, arg3: &mut Participant, arg4: &mut Participant) : u64 {
        assert!(arg0.state == 1, 1);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg2.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg3.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg4.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(0x2::object::id<FrontierTicket>(arg1) != 0x2::object::id<FrontierTicket>(arg2), 6);
        assert!(0x2::object::id<Participant>(arg3) != 0x2::object::id<Participant>(arg4), 6);
        assert!(arg1.status == 0, 14);
        assert!(arg2.status == 0, 14);
        assert!(arg1.participant_id == 0x2::object::id<Participant>(arg3), 13);
        assert!(arg2.participant_id == 0x2::object::id<Participant>(arg4), 13);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg3.active_frontier_ticket), 13);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg4.active_frontier_ticket), 13);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg3.active_frontier_ticket) == 0x2::object::id<FrontierTicket>(arg1), 13);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg4.active_frontier_ticket) == 0x2::object::id<FrontierTicket>(arg2), 13);
        assert!(arg3.status == 0, 5);
        assert!(arg4.status == 0, 5);
        assert!(!arg3.exit_requested && !arg4.exit_requested, 27);
        assert!(arg1.aggregate_weight == arg3.aggregate_weight, 15);
        assert!(arg2.aggregate_weight == arg4.aggregate_weight, 15);
        assert!(arg1.round == arg3.round, 15);
        assert!(arg2.round == arg4.round, 15);
        arg3.status = 1;
        arg4.status = 1;
        arg3.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        arg4.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        arg1.status = 1;
        arg2.status = 1;
        max_u64(arg1.round, arg2.round)
    }

    public fun create_flt_lottery(arg0: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::GrantCap, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_grant_cap(arg0, arg1);
        let v0 = 0x2::coin::zero<0x2::sui::SUI>(arg7);
        let v1 = new_lottery(v0, arg2, arg3, 1, arg4, arg5, arg6, arg7);
        let v2 = FltKey{dummy_field: false};
        let v3 = FltPool{balance: 0x2::balance::zero<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>()};
        0x2::dynamic_field::add<FltKey, FltPool>(&mut v1.id, v2, v3);
        0x2::transfer::share_object<Lottery>(v1);
    }

    public fun create_hash_lottery(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        create_lottery_with_mode(arg0, arg1, arg2, 1, arg3, 9223372036854775808, 0, arg4);
    }

    public fun create_hash_lottery_with_limits(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        create_lottery_with_mode(arg0, arg1, arg2, 1, arg3, arg4, arg5, arg6);
    }

    fun create_lottery_with_mode(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: u64, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::share_object<Lottery>(new_lottery(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7));
    }

    public fun destroy_hash_duel(arg0: HashDuel) {
        assert!(arg0.state == 2, 1);
        let HashDuel {
            id                 : v0,
            lottery_id         : _,
            round              : _,
            player_a           : _,
            player_b           : _,
            weight_a           : _,
            weight_b           : _,
            state              : _,
            commitment_a       : _,
            commitment_b       : _,
            secret_a           : _,
            secret_b           : _,
            draw               : _,
            winner             : _,
            commit_deadline_ms : _,
            reveal_deadline_ms : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun destroy_ticket(arg0: FrontierTicket) {
        let FrontierTicket {
            id               : v0,
            lottery_id       : _,
            participant_id   : _,
            aggregate_weight : _,
            round            : _,
            source_kind      : _,
            source_duel      : _,
            status           : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun emit_duel_opened(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: &FrontierTicket, arg4: &FrontierTicket) {
        let v0 = FrontierTicketConsumed{
            lottery_id         : arg0,
            frontier_ticket_id : 0x2::object::id<FrontierTicket>(arg3),
            participant_id     : arg3.participant_id,
            duel_id            : arg1,
        };
        0x2::event::emit<FrontierTicketConsumed>(v0);
        let v1 = FrontierTicketConsumed{
            lottery_id         : arg0,
            frontier_ticket_id : 0x2::object::id<FrontierTicket>(arg4),
            participant_id     : arg4.participant_id,
            duel_id            : arg1,
        };
        0x2::event::emit<FrontierTicketConsumed>(v1);
        let v2 = DuelOpened{
            lottery_id : arg0,
            duel_id    : arg1,
            round      : arg2,
            player_a   : arg3.participant_id,
            player_b   : arg4.participant_id,
        };
        0x2::event::emit<DuelOpened>(v2);
    }

    fun emit_prize_claimed(arg0: &mut Lottery, arg1: address, arg2: u64) {
        let v0 = PrizeClaimed{
            lottery_id : 0x2::object::id<Lottery>(arg0),
            winner     : arg1,
            amount     : arg2,
        };
        record(arg0, 7, 0x1::bcs::to_bytes<PrizeClaimed>(&v0));
        0x2::event::emit<PrizeClaimed>(v0);
    }

    public fun event_log(arg0: &Lottery) : (vector<u8>, u64) {
        (arg0.log_hash, arg0.log_len)
    }

    public fun finalize_lottery(arg0: &mut Lottery, arg1: &Participant, arg2: &FrontierTicket, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.state == 1, 16);
        assert!(arg0.active_participant_count == 1, 16);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg2.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg1.status == 0, 11);
        assert!(arg2.status == 0, 14);
        assert!(arg2.participant_id == 0x2::object::id<Participant>(arg1), 13);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg1.active_frontier_ticket), 13);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg1.active_frontier_ticket) == 0x2::object::id<FrontierTicket>(arg2), 13);
        assert!(arg2.aggregate_weight == arg1.aggregate_weight, 15);
        arg0.state = 2;
        arg0.final_winner = 0x1::option::some<address>(arg1.player);
        let v0 = LotteryFinalized{
            lottery_id     : 0x2::object::id<Lottery>(arg0),
            participant_id : 0x2::object::id<Participant>(arg1),
            winner         : arg1.player,
        };
        record(arg0, 11, 0x1::bcs::to_bytes<LotteryFinalized>(&v0));
        0x2::event::emit<LotteryFinalized>(v0);
    }

    fun flt_balance(arg0: &mut Lottery) : &mut 0x2::balance::Balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT> {
        let v0 = FltKey{dummy_field: false};
        &mut 0x2::dynamic_field::borrow_mut<FltKey, FltPool>(&mut arg0.id, v0).balance
    }

    fun fold(arg0: &vector<u8>, arg1: u64, arg2: u8, arg3: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg1));
        0x1::vector::push_back<u8>(&mut v0, arg2);
        0x1::vector::append<u8>(&mut v0, *arg3);
        let v1 = b"FAIRLOTTERY_HASH_V2/log/0";
        0x1::vector::append<u8>(&mut v1, v0);
        let v2 = b"FAIRLOTTERY_HASH_V2/log/1";
        0x1::vector::append<u8>(&mut v2, v0);
        let v3 = 0x1::hash::sha3_256(v1);
        0x1::vector::append<u8>(&mut v3, 0x1::hash::sha3_256(v2));
        v3
    }

    public fun get_active_frontier_ticket(arg0: &Participant) : 0x1::option::Option<0x2::object::ID> {
        arg0.active_frontier_ticket
    }

    public fun get_delegate(arg0: &Participant) : address {
        arg0.delegate
    }

    public fun get_duel_mode(arg0: &Lottery) : u8 {
        arg0.duel_mode
    }

    public fun get_frontier_ticket_info(arg0: &FrontierTicket) : (0x2::object::ID, u64, u64, u8, u8, 0x1::option::Option<0x2::object::ID>) {
        (arg0.participant_id, arg0.aggregate_weight, arg0.round, arg0.source_kind, arg0.status, arg0.source_duel)
    }

    public fun get_hash_duel_deadlines(arg0: &HashDuel) : (u64, 0x1::option::Option<u64>) {
        (arg0.commit_deadline_ms, arg0.reveal_deadline_ms)
    }

    public fun get_hash_duel_info(arg0: &HashDuel) : (0x2::object::ID, 0x2::object::ID, u64, u64, u8, 0x1::option::Option<0x2::object::ID>) {
        (arg0.player_a, arg0.player_b, arg0.weight_a, arg0.weight_b, arg0.state, arg0.winner)
    }

    public fun get_lottery_info(arg0: &Lottery) : (u64, u64, u64, u64, u64) {
        (0x2::balance::value<0x2::sui::SUI>(&arg0.prize_pool), arg0.participant_count, arg0.active_participant_count, arg0.challenge_timeout_ms, arg0.proof_timeout_ms)
    }

    public fun get_lottery_state(arg0: &Lottery) : u8 {
        arg0.state
    }

    public fun get_participant_info(arg0: &Participant) : (address, u64, u64, u8, u64, u64) {
        (arg0.player, arg0.initial_weight, arg0.aggregate_weight, arg0.status, arg0.wins, arg0.round)
    }

    public fun get_registration_deadline(arg0: &Lottery) : u64 {
        arg0.registration_deadline_ms
    }

    public fun get_stake_limits(arg0: &Lottery) : (u64, u64, u64) {
        (arg0.max_total_stake, arg0.total_staked, arg0.late_join_deadline_ms)
    }

    public fun hash_commitment(arg0: &HashDuel, arg1: bool, arg2: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg2) == 64, 21);
        let v0 = hash_context(arg0.lottery_id, 0x2::object::id<HashDuel>(arg0), arg0.weight_a, arg0.weight_b);
        let v1 = if (arg1) {
            0
        } else {
            1
        };
        commitment_of(&v0, v1, &arg2)
    }

    fun hash_context(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u64, arg3: u64) : vector<u8> {
        let v0 = 0x2::object::id_to_bytes(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg3));
        v0
    }

    public fun is_exit_requested(arg0: &Participant) : bool {
        arg0.exit_requested
    }

    public fun is_flt(arg0: &Lottery) : bool {
        let v0 = FltKey{dummy_field: false};
        0x2::dynamic_field::exists_<FltKey>(&arg0.id, v0)
    }

    fun joins_open(arg0: &Lottery, arg1: &0x2::clock::Clock) : bool {
        arg0.late_join_deadline_ms > 0 && 0x2::clock::timestamp_ms(arg1) <= arg0.late_join_deadline_ms
    }

    public fun late_join(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg5);
        late_join_with_delegate(arg0, arg1, arg2, arg3, v0, arg4, arg5);
    }

    public fun late_join_flt(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        assert!(arg0.state == 1, 16);
        assert!(joins_open(arg0, arg4), 25);
        add_flt_participant(arg0, arg1, arg2, arg3, arg5);
    }

    public(friend) fun late_join_unchecked(arg0: &mut Lottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        late_join_with_delegate_unchecked(arg0, arg1, arg2, v0, arg3, arg4);
    }

    public fun late_join_with_delegate(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: vector<u8>, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, 0x2::tx_context::sender(arg6));
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, arg4);
        late_join_with_delegate_unchecked(arg0, arg2, arg3, arg4, arg5, arg6);
    }

    public(friend) fun late_join_with_delegate_unchecked(arg0: &mut Lottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: address, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        assert!(arg0.state == 1, 16);
        assert!(joins_open(arg0, arg4), 25);
        add_participant(arg0, arg1, arg2, arg3, arg5);
    }

    public fun log_start() : vector<u8> {
        x"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
    }

    public fun log_step(arg0: vector<u8>, arg1: u64, arg2: u8, arg3: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg0) == 64, 21);
        fold(&arg0, arg1, arg2, &arg3)
    }

    fun max_u64(arg0: u64, arg1: u64) : u64 {
        if (arg0 >= arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun new_hash_duel(arg0: &Lottery, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : HashDuel {
        HashDuel{
            id                 : 0x2::object::new(arg7),
            lottery_id         : 0x2::object::id<Lottery>(arg0),
            round              : arg1,
            player_a           : arg2,
            player_b           : arg3,
            weight_a           : arg4,
            weight_b           : arg5,
            state              : 0,
            commitment_a       : 0x1::option::none<vector<u8>>(),
            commitment_b       : 0x1::option::none<vector<u8>>(),
            secret_a           : 0x1::option::none<vector<u8>>(),
            secret_b           : 0x1::option::none<vector<u8>>(),
            draw               : 0x1::option::none<vector<u8>>(),
            winner             : 0x1::option::none<0x2::object::ID>(),
            commit_deadline_ms : 0x2::clock::timestamp_ms(arg6) + arg0.challenge_timeout_ms,
            reveal_deadline_ms : 0x1::option::none<u64>(),
        }
    }

    fun new_lottery(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: u64, arg2: u64, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : Lottery {
        assert!(arg1 >= 60000 && arg1 <= 604800000, 1);
        assert!(arg2 >= 60000 && arg2 <= 604800000, 1);
        assert!(arg5 >= 2 * 100000000 && arg5 <= 9223372036854775808, 2);
        assert!(arg4 <= 0x2::tx_context::epoch_timestamp_ms(arg7) + 691200000, 1);
        let v0 = Lottery{
            id                       : 0x2::object::new(arg7),
            creator                  : 0x2::tx_context::sender(arg7),
            prize_pool               : 0x2::coin::into_balance<0x2::sui::SUI>(arg0),
            state                    : 0,
            challenge_timeout_ms     : arg1,
            proof_timeout_ms         : arg2,
            participant_count        : 0,
            active_participant_count : 0,
            final_winner             : 0x1::option::none<address>(),
            duel_mode                : arg3,
            max_total_stake          : arg5,
            total_staked             : 0,
            late_join_deadline_ms    : arg6,
            registration_deadline_ms : arg4,
            log_hash                 : x"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
            log_len                  : 0,
        };
        let v1 = LotteryCreated{
            lottery_id           : 0x2::object::id<Lottery>(&v0),
            creator              : 0x2::tx_context::sender(arg7),
            prize_pool           : 0x2::balance::value<0x2::sui::SUI>(&v0.prize_pool),
            challenge_timeout_ms : arg1,
            proof_timeout_ms     : arg2,
        };
        let v2 = &mut v0;
        record(v2, 0, 0x1::bcs::to_bytes<LotteryCreated>(&v1));
        0x2::event::emit<LotteryCreated>(v1);
        v0
    }

    fun new_participant(arg0: &mut Lottery, arg1: u64, arg2: vector<u8>, arg3: address, arg4: address, arg5: 0x1::option::Option<0x2::object::ID>, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::id<Lottery>(arg0);
        let v1 = Participant{
            id                     : 0x2::object::new(arg6),
            lottery_id             : v0,
            player                 : arg3,
            initial_weight         : arg1,
            aggregate_weight       : arg1,
            vrf_public_key         : arg2,
            active_frontier_ticket : 0x1::option::none<0x2::object::ID>(),
            status                 : 0,
            wins                   : 0,
            round                  : 0,
            prize_claimed          : false,
            exit_requested         : false,
            delegate               : arg4,
        };
        arg0.participant_count = arg0.participant_count + 1;
        arg0.active_participant_count = arg0.active_participant_count + 1;
        let v2 = 0x2::object::id<Participant>(&v1);
        let v3 = ParticipantRegistered{
            lottery_id     : v0,
            participant_id : v2,
            player         : arg3,
            weight         : arg1,
        };
        record(arg0, 1, 0x1::bcs::to_bytes<ParticipantRegistered>(&v3));
        0x2::event::emit<ParticipantRegistered>(v3);
        let v4 = FrontierTicket{
            id               : 0x2::object::new(arg6),
            lottery_id       : v0,
            participant_id   : v2,
            aggregate_weight : arg1,
            round            : 0,
            source_kind      : 0,
            source_duel      : 0x1::option::none<0x2::object::ID>(),
            status           : 0,
        };
        let v5 = 0x2::object::id<FrontierTicket>(&v4);
        v1.active_frontier_ticket = 0x1::option::some<0x2::object::ID>(v5);
        let v6 = FrontierTicketCreated{
            lottery_id         : v0,
            frontier_ticket_id : v5,
            participant_id     : v2,
            aggregate_weight   : arg1,
            round              : 0,
            source_kind        : 0,
        };
        0x2::event::emit<FrontierTicketCreated>(v6);
        if (0x1::option::is_some<0x2::object::ID>(&arg5)) {
            let v7 = AccountKey{dummy_field: false};
            0x2::dynamic_field::add<AccountKey, 0x2::object::ID>(&mut v1.id, v7, 0x1::option::destroy_some<0x2::object::ID>(arg5));
        };
        0x2::transfer::share_object<Participant>(v1);
        0x2::transfer::share_object<FrontierTicket>(v4);
    }

    public fun open_hash_duel(arg0: &Lottery, arg1: FrontierTicket, arg2: FrontierTicket, arg3: &mut Participant, arg4: &mut Participant, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(arg0.duel_mode == 1, 18);
        let v0 = &mut arg1;
        let v1 = &mut arg2;
        let v2 = consume_frontier_pair(arg0, v0, v1, arg3, arg4);
        let v3 = new_hash_duel(arg0, v2, 0x2::object::id<Participant>(arg3), 0x2::object::id<Participant>(arg4), arg1.aggregate_weight, arg2.aggregate_weight, arg5, arg6);
        let v4 = 0x2::object::id<HashDuel>(&v3);
        emit_duel_opened(0x2::object::id<Lottery>(arg0), v4, v2, &arg1, &arg2);
        destroy_ticket(arg1);
        destroy_ticket(arg2);
        0x2::transfer::share_object<HashDuel>(v3);
        v4
    }

    fun pay_participant(arg0: &mut Lottery, arg1: &Participant, arg2: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg3: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(account_of(arg1) == 0x2::object::id<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account>(arg3), 39);
        let v0 = PaperGame{dummy_field: false};
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::pay_to_account<PaperGame>(v0, arg2, arg3, 0x2::coin::from_balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(0x2::balance::split<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(flt_balance(arg0), arg4), arg5));
    }

    fun prune(arg0: &mut Lottery, arg1: &mut Participant, arg2: FrontierTicket, arg3: bool, arg4: u64) : u64 {
        assert!(arg0.state == 1, 16);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg2.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg3, 4);
        assert!(arg1.status == 0, 5);
        assert!(arg2.status == 0, 14);
        assert!(arg2.participant_id == 0x2::object::id<Participant>(arg1), 13);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg1.active_frontier_ticket), 13);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg1.active_frontier_ticket) == 0x2::object::id<FrontierTicket>(&arg2), 13);
        assert!(arg0.active_participant_count > 1, 17);
        let v0 = arg1.aggregate_weight;
        assert!(v0 > 0, 17);
        assert!(arg4 >= v0, 17);
        arg1.status = 2;
        arg1.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        arg1.aggregate_weight = 0;
        arg2.status = 1;
        destroy_ticket(arg2);
        arg0.active_participant_count = arg0.active_participant_count - 1;
        let v1 = SubtreePruned{
            lottery_id     : 0x2::object::id<Lottery>(arg0),
            participant_id : 0x2::object::id<Participant>(arg1),
            amount         : v0,
        };
        record(arg0, 6, 0x1::bcs::to_bytes<SubtreePruned>(&v1));
        0x2::event::emit<SubtreePruned>(v1);
        v0
    }

    public fun prune_subtree_exit(arg0: &mut Lottery, arg1: &mut Participant, arg2: FrontierTicket, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        let v0 = if (arg1.exit_requested) {
            true
        } else {
            arg1.player == 0x2::tx_context::sender(arg3)
        };
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg0.prize_pool);
        let v2 = prune(arg0, arg1, arg2, v0, v1);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.prize_pool, v2), arg3), arg1.player);
    }

    public fun prune_subtree_exit_flt(arg0: &mut Lottery, arg1: &mut Participant, arg2: FrontierTicket, arg3: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg4: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        let v0 = if (arg1.exit_requested) {
            true
        } else {
            acts_for(arg1, 0x2::tx_context::sender(arg5))
        };
        let v1 = flt_balance(arg0);
        let v2 = prune(arg0, arg1, arg2, v0, 0x2::balance::value<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(v1));
        pay_participant(arg0, arg1, arg3, arg4, v2, arg5);
    }

    fun record(arg0: &mut Lottery, arg1: u8, arg2: vector<u8>) {
        arg0.log_hash = fold(&arg0.log_hash, arg0.log_len, arg1, &arg2);
        arg0.log_len = arg0.log_len + 1;
    }

    public fun register_flt(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        assert!(arg0.state == 0, 1);
        add_flt_participant(arg0, arg1, arg2, arg3, arg4);
    }

    public fun register_participant(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: vector<u8>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        register_participant_with_delegate(arg0, arg1, arg2, arg3, v0, arg4);
    }

    public(friend) fun register_participant_unchecked(arg0: &mut Lottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg3);
        register_participant_with_delegate_unchecked(arg0, arg1, arg2, v0, arg3);
    }

    public fun register_participant_with_delegate(arg0: &mut Lottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: vector<u8>, arg4: address, arg5: &mut 0x2::tx_context::TxContext) {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, 0x2::tx_context::sender(arg5));
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, arg4);
        register_participant_with_delegate_unchecked(arg0, arg2, arg3, arg4, arg5);
    }

    public(friend) fun register_participant_with_delegate_unchecked(arg0: &mut Lottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        assert!(arg0.state == 0, 1);
        add_participant(arg0, arg1, arg2, arg3, arg4);
    }

    public fun request_exit(arg0: &mut Lottery, arg1: &mut Participant, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        let v0 = 0x2::tx_context::sender(arg2);
        let v1 = AccountKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::exists_<AccountKey>(&arg1.id, v1) && arg1.delegate == v0;
        assert!(arg1.player == v0 || v2, 4);
        assert!(arg1.status != 2, 5);
        if (arg1.exit_requested) {
            return
        };
        arg1.exit_requested = true;
        let v3 = ExitRequested{
            lottery_id     : 0x2::object::id<Lottery>(arg0),
            participant_id : 0x2::object::id<Participant>(arg1),
        };
        record(arg0, 10, 0x1::bcs::to_bytes<ExitRequested>(&v3));
        0x2::event::emit<ExitRequested>(v3);
    }

    fun resolve_hash_duel(arg0: &mut Lottery, arg1: &mut HashDuel, arg2: &mut Participant, arg3: &mut Participant, arg4: bool, arg5: u8, arg6: bool, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.state != 2, 12);
        arg1.state = 2;
        let v0 = if (arg4) {
            arg1.player_a
        } else {
            arg1.player_b
        };
        arg1.winner = 0x1::option::some<0x2::object::ID>(v0);
        let v1 = HashDuelSettled{
            lottery_id   : arg1.lottery_id,
            duel_id      : 0x2::object::id<HashDuel>(arg1),
            round        : arg1.round,
            player_a     : arg1.player_a,
            player_b     : arg1.player_b,
            weight_a     : arg1.weight_a,
            weight_b     : arg1.weight_b,
            commitment_a : arg1.commitment_a,
            commitment_b : arg1.commitment_b,
            secret_a     : arg1.secret_a,
            secret_b     : arg1.secret_b,
            draw         : arg1.draw,
            winner       : v0,
            reason       : arg5,
        };
        record(arg0, 4, 0x1::bcs::to_bytes<HashDuelSettled>(&v1));
        0x2::event::emit<HashDuelSettled>(v1);
        advance_winner(arg0, arg1.lottery_id, 0x2::object::id<HashDuel>(arg1), arg1.round, arg2, arg3, arg4, arg5, arg6, arg7);
    }

    fun reveal_internal(arg0: &mut Lottery, arg1: &mut HashDuel, arg2: &mut Participant, arg3: &mut Participant, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: bool, arg7: &mut 0x2::tx_context::TxContext) : bool {
        assert!(arg0.state == 1, 1);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg1.state == 1, 1);
        assert!(0x2::object::id<Participant>(arg2) == arg1.player_a, 4);
        assert!(0x2::object::id<Participant>(arg3) == arg1.player_b, 4);
        assert!(0x1::vector::length<u8>(&arg4) == 64, 21);
        assert!(0x2::clock::timestamp_ms(arg5) <= *0x1::option::borrow<u64>(&arg1.reveal_deadline_ms), 23);
        let v0 = 0x2::tx_context::sender(arg7);
        let v1 = hash_context(arg1.lottery_id, 0x2::object::id<HashDuel>(arg1), arg1.weight_a, arg1.weight_b);
        let v2 = if (acts_for(arg2, v0)) {
            if (0x1::option::is_none<vector<u8>>(&arg1.secret_a)) {
                commitment_of(&v1, 0, &arg4) == *0x1::option::borrow<vector<u8>>(&arg1.commitment_a)
            } else {
                false
            }
        } else {
            false
        };
        let v3 = if (v2) {
            arg1.secret_a = 0x1::option::some<vector<u8>>(arg4);
            arg1.player_a
        } else {
            if (!acts_for(arg3, v0)) {
                if (!acts_for(arg2, v0)) {
                    abort 4
                } else {
                    assert!(0x1::option::is_some<vector<u8>>(&arg1.secret_a), 21);
                    abort 22
                };
            };
            if (0x1::option::is_some<vector<u8>>(&arg1.secret_b)) {
                abort 22
            };
            assert!(commitment_of(&v1, 1, &arg4) == *0x1::option::borrow<vector<u8>>(&arg1.commitment_b), 21);
            arg1.secret_b = 0x1::option::some<vector<u8>>(arg4);
            arg1.player_b
        };
        let v4 = SecretRevealed{
            lottery_id  : arg1.lottery_id,
            duel_id     : 0x2::object::id<HashDuel>(arg1),
            participant : v3,
        };
        0x2::event::emit<SecretRevealed>(v4);
        if (0x1::option::is_some<vector<u8>>(&arg1.secret_a) && 0x1::option::is_some<vector<u8>>(&arg1.secret_b)) {
            let v6 = b"FAIRLOTTERY_HASH_V2/draw";
            0x1::vector::append<u8>(&mut v6, v1);
            0x1::vector::append<u8>(&mut v6, *0x1::option::borrow<vector<u8>>(&arg1.secret_a));
            0x1::vector::append<u8>(&mut v6, *0x1::option::borrow<vector<u8>>(&arg1.secret_b));
            let v7 = 0x1::hash::sha3_256(v6);
            let v8 = bytes_to_u256(&v7) % ((arg1.weight_a as u256) + (arg1.weight_b as u256)) < (arg1.weight_a as u256);
            arg1.draw = 0x1::option::some<vector<u8>>(v7);
            resolve_hash_duel(arg0, arg1, arg2, arg3, v8, 3, arg6, arg7);
            true
        } else {
            false
        }
    }

    public fun reveal_secret(arg0: &mut Lottery, arg1: &mut HashDuel, arg2: &mut Participant, arg3: &mut Participant, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        reveal_internal(arg0, arg1, arg2, arg3, arg4, arg5, true, arg6);
    }

    public fun reveal_secret_and_open_next(arg0: &mut Lottery, arg1: HashDuel, arg2: &mut Participant, arg3: &mut Participant, arg4: vector<u8>, arg5: FrontierTicket, arg6: &mut Participant, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = &mut arg1;
        assert!(reveal_internal(arg0, v0, arg2, arg3, arg4, arg7, false, arg8), 1);
        destroy_hash_duel(arg1);
        let v1 = if (*0x1::option::borrow<0x2::object::ID>(&arg1.winner) == arg1.player_a) {
            arg2
        } else {
            arg3
        };
        assert!(arg0.state == 1, 1);
        assert!(arg5.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg6.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(0x2::object::id<Participant>(arg6) != 0x2::object::id<Participant>(v1), 6);
        assert!(arg5.status == 0, 14);
        assert!(arg5.participant_id == 0x2::object::id<Participant>(arg6), 13);
        assert!(0x1::option::is_some<0x2::object::ID>(&arg6.active_frontier_ticket), 13);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg6.active_frontier_ticket) == 0x2::object::id<FrontierTicket>(&arg5), 13);
        assert!(arg6.status == 0, 5);
        assert!(!v1.exit_requested && !arg6.exit_requested, 27);
        assert!(arg5.aggregate_weight == arg6.aggregate_weight, 15);
        assert!(arg5.round == arg6.round, 15);
        v1.status = 1;
        arg6.status = 1;
        arg6.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        arg5.status = 1;
        let v2 = max_u64(v1.round, arg5.round);
        let v3 = new_hash_duel(arg0, v2, 0x2::object::id<Participant>(v1), 0x2::object::id<Participant>(arg6), v1.aggregate_weight, arg6.aggregate_weight, arg7, arg8);
        let v4 = 0x2::object::id<HashDuel>(&v3);
        let v5 = FrontierTicketConsumed{
            lottery_id         : 0x2::object::id<Lottery>(arg0),
            frontier_ticket_id : 0x2::object::id<FrontierTicket>(&arg5),
            participant_id     : 0x2::object::id<Participant>(arg6),
            duel_id            : v4,
        };
        0x2::event::emit<FrontierTicketConsumed>(v5);
        let v6 = DuelOpened{
            lottery_id : 0x2::object::id<Lottery>(arg0),
            duel_id    : v4,
            round      : v2,
            player_a   : 0x2::object::id<Participant>(v1),
            player_b   : 0x2::object::id<Participant>(arg6),
        };
        0x2::event::emit<DuelOpened>(v6);
        destroy_ticket(arg5);
        0x2::transfer::share_object<HashDuel>(v3);
        v4
    }

    public fun set_delegate(arg0: &mut Lottery, arg1: &mut Participant, arg2: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg3: address, arg4: &0x2::tx_context::TxContext) {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg2, arg3);
        set_delegate_unchecked(arg0, arg1, arg3, arg4);
    }

    public(friend) fun set_delegate_unchecked(arg0: &mut Lottery, arg1: &mut Participant, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg1.player == 0x2::tx_context::sender(arg3), 4);
        arg1.delegate = arg2;
        let v0 = DelegateSet{
            lottery_id     : 0x2::object::id<Lottery>(arg0),
            participant_id : 0x2::object::id<Participant>(arg1),
            delegate       : arg2,
        };
        record(arg0, 9, 0x1::bcs::to_bytes<DelegateSet>(&v0));
        0x2::event::emit<DelegateSet>(v0);
    }

    public fun submit_commitment(arg0: &Lottery, arg1: &mut HashDuel, arg2: &Participant, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg0.state == 1, 1);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg1.state == 0, 1);
        assert!(acts_for(arg2, 0x2::tx_context::sender(arg5)), 4);
        assert!(0x1::vector::length<u8>(&arg3) == 64, 19);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 <= arg1.commit_deadline_ms, 23);
        let v1 = 0x2::object::id<Participant>(arg2);
        if (v1 == arg1.player_a) {
            assert!(0x1::option::is_none<vector<u8>>(&arg1.commitment_a), 20);
            arg1.commitment_a = 0x1::option::some<vector<u8>>(arg3);
        } else {
            assert!(v1 == arg1.player_b, 4);
            assert!(0x1::option::is_none<vector<u8>>(&arg1.commitment_b), 20);
            arg1.commitment_b = 0x1::option::some<vector<u8>>(arg3);
        };
        let v2 = CommitmentSubmitted{
            lottery_id  : arg1.lottery_id,
            duel_id     : 0x2::object::id<HashDuel>(arg1),
            participant : v1,
            commitment  : arg3,
        };
        0x2::event::emit<CommitmentSubmitted>(v2);
        if (0x1::option::is_some<vector<u8>>(&arg1.commitment_a) && 0x1::option::is_some<vector<u8>>(&arg1.commitment_b)) {
            arg1.state = 1;
            arg1.reveal_deadline_ms = 0x1::option::some<u64>(v0 + arg0.proof_timeout_ms);
        };
    }

    fun take_pot(arg0: &Lottery, arg1: &mut Participant, arg2: bool) {
        assert!(arg0.state == 2, 1);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg2, 4);
        assert!(arg1.status == 0, 11);
        assert!(!arg1.prize_claimed, 10);
        assert!(0x1::option::is_some<address>(&arg0.final_winner), 11);
        assert!(*0x1::option::borrow<address>(&arg0.final_winner) == arg1.player, 11);
        arg1.prize_claimed = true;
    }

    public fun top_up_flt(arg0: &mut Lottery, arg1: &mut Participant, arg2: &mut FrontierTicket, arg3: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg4: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        check_top_up(arg0, arg1, arg2, arg5, acts_for(arg1, 0x2::tx_context::sender(arg7)), arg6);
        assert!(account_of(arg1) == 0x2::object::id<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account>(arg4), 39);
        let v0 = PaperGame{dummy_field: false};
        let v1 = flt_balance(arg0);
        0x2::balance::join<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(v1, 0x2::coin::into_balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::stake_for_game<PaperGame>(v0, arg3, arg4, arg5, arg7)));
        apply_top_up(arg0, arg1, arg2, arg5);
    }

    public fun top_up_stake(arg0: &mut Lottery, arg1: &mut Participant, arg2: &mut FrontierTicket, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg3);
        check_top_up(arg0, arg1, arg2, v0, arg1.player == 0x2::tx_context::sender(arg5), arg4);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.prize_pool, 0x2::coin::into_balance<0x2::sui::SUI>(arg3));
        apply_top_up(arg0, arg1, arg2, v0);
    }

    fun withdraw_participant(arg0: &mut Lottery, arg1: &mut Participant, arg2: FrontierTicket, arg3: bool, arg4: &0x2::clock::Clock) : u64 {
        assert!(arg0.state == 0 || arg0.state == 3, 1);
        assert!(0x2::clock::timestamp_ms(arg4) > arg0.registration_deadline_ms, 26);
        assert!(arg1.lottery_id == 0x2::object::id<Lottery>(arg0), 3);
        assert!(arg3, 4);
        assert!(arg1.status == 0, 5);
        assert!(arg2.participant_id == 0x2::object::id<Participant>(arg1), 13);
        let v0 = arg1.aggregate_weight;
        arg1.status = 2;
        arg1.aggregate_weight = 0;
        arg1.active_frontier_ticket = 0x1::option::none<0x2::object::ID>();
        destroy_ticket(arg2);
        arg0.active_participant_count = arg0.active_participant_count - 1;
        arg0.total_staked = arg0.total_staked - v0;
        let v1 = RegistrationWithdrawn{
            lottery_id     : 0x2::object::id<Lottery>(arg0),
            participant_id : 0x2::object::id<Participant>(arg1),
            amount         : v0,
        };
        record(arg0, 2, 0x1::bcs::to_bytes<RegistrationWithdrawn>(&v1));
        0x2::event::emit<RegistrationWithdrawn>(v1);
        v0
    }

    public fun withdraw_registration(arg0: &mut Lottery, arg1: &mut Participant, arg2: FrontierTicket, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        let v0 = arg1.player == 0x2::tx_context::sender(arg4);
        let v1 = withdraw_participant(arg0, arg1, arg2, v0, arg3);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.prize_pool, v1), arg4), arg1.player);
    }

    public fun withdraw_registration_flt(arg0: &mut Lottery, arg1: &mut Participant, arg2: FrontierTicket, arg3: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg4: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        let v0 = acts_for(arg1, 0x2::tx_context::sender(arg6));
        let v1 = withdraw_participant(arg0, arg1, arg2, v0, arg5);
        pay_participant(arg0, arg1, arg3, arg4, v1, arg6);
    }

    // decompiled from Move bytecode v7
}

