module 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::casino {
    struct House has key {
        id: 0x2::object::UID,
        vault: 0x2::balance::Balance<0x2::sui::SUI>,
        min_bet: u64,
        max_bet: u64,
        max_payout_bps: u64,
        paused: bool,
        round: u64,
    }

    struct JasonHouse has key {
        id: 0x2::object::UID,
        vault: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>,
        min_bet: u64,
        max_bet: u64,
        max_payout_bps: u64,
        paused: bool,
        round: u64,
    }

    struct AdminCap has key {
        id: 0x2::object::UID,
    }

    struct RevenueConfig has key {
        id: 0x2::object::UID,
        recipient: address,
        fee_bps: u64,
    }

    struct RoundCommitment<phantom T0> has key {
        id: 0x2::object::UID,
        player: address,
        stake: 0x2::balance::Balance<T0>,
        wager: u64,
        game: u8,
        target: u8,
        above: bool,
        max_payout_bps: u64,
        reveal_deadline_ms: u64,
    }

    struct SharedRoundCommitment<phantom T0> has key {
        id: 0x2::object::UID,
        house_id: 0x2::object::ID,
        player: address,
        stake: 0x2::balance::Balance<T0>,
        wager: u64,
        game: u8,
        target: u8,
        above: bool,
        max_payout_bps: u64,
        reserve: u64,
        reveal_deadline_ms: u64,
        settled: bool,
    }

    struct RoundPayout<phantom T0> has key {
        id: 0x2::object::UID,
        player: address,
        amount: u64,
        payout: 0x2::balance::Balance<T0>,
    }

    struct JasonBingoRound has key {
        id: 0x2::object::UID,
        house_id: 0x2::object::ID,
        player: address,
        card_count: u64,
        stake_amount: u64,
        reserve_amount: u64,
        stake: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>,
        payout: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>,
        phase: u8,
        card_numbers: vector<u8>,
        draw_numbers: vector<u8>,
        card_hits: vector<u8>,
        winning_cards: vector<u8>,
        payout_amount: u64,
        fee_amount: u64,
        house_round: u64,
        payout_claimed: bool,
    }

    struct JasonBingoKeeperCap has key {
        id: 0x2::object::UID,
        house_id: 0x2::object::ID,
        keeper: address,
    }

    struct BlackjackSession has key {
        id: 0x2::object::UID,
        player: address,
        stake: 0x2::balance::Balance<0x2::sui::SUI>,
        wager: u64,
        player_cards: vector<u8>,
        dealer_cards: vector<u8>,
        status: u8,
    }

    struct JasonBlackjackSession has key {
        id: 0x2::object::UID,
        player: address,
        stake: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>,
        wager: u64,
        player_cards: vector<u8>,
        dealer_cards: vector<u8>,
        status: u8,
    }

    struct SharedBlackjackSession<phantom T0> has key {
        id: 0x2::object::UID,
        house_id: 0x2::object::ID,
        player: address,
        stake: 0x2::balance::Balance<T0>,
        wager: u64,
        reserve: u64,
        player_cards: vector<u8>,
        dealer_cards: vector<u8>,
        status: u8,
        action_deadline_ms: u64,
    }

    struct JasonBlackjackTableSeat has store {
        occupied: bool,
        player: address,
        stake: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>,
        wager: u64,
        player_cards: vector<u8>,
        status: u8,
        result: u8,
        payout: u64,
        fee: u64,
    }

    struct JasonBlackjackTable has key {
        id: 0x2::object::UID,
        host: address,
        phase: u8,
        round: u64,
        dealer_cards: vector<u8>,
        dealer_resolved: bool,
        seats: vector<JasonBlackjackTableSeat>,
    }

    struct JasonBlackjackTableV2Seat has store {
        occupied: bool,
        ready: bool,
        player: address,
        stake: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>,
        wager: u64,
        player_cards: vector<u8>,
        status: u8,
        result: u8,
        payout: u64,
        fee: u64,
        action_seq: u64,
        timed_out: bool,
    }

    struct JasonBlackjackTableV2 has key {
        id: 0x2::object::UID,
        schema_version: u64,
        host: address,
        phase: u8,
        round: u64,
        action_seq: u64,
        turn_seat: u8,
        turn_deadline_ms: u64,
        lobby_deadline_ms: u64,
        dealer_cards: vector<u8>,
        dealer_resolved: bool,
        seats: vector<JasonBlackjackTableV2Seat>,
    }

    struct PlayEvent has copy, drop {
        player: address,
        game: u8,
        outcome: u64,
        stake: u64,
        payout: u64,
        won: bool,
        round: u64,
    }

    struct RevenueEvent has copy, drop {
        player: address,
        recipient: address,
        game: u8,
        stake: u64,
        fee: u64,
        round: u64,
    }

    struct JasonBingoCardsPurchasedEvent has copy, drop {
        round_id: 0x2::object::ID,
        house_id: 0x2::object::ID,
        player: address,
        card_count: u64,
        card_price: u64,
        stake: u64,
        reserve: u64,
    }

    struct JasonBingoKeeperChangedEvent has copy, drop {
        house_id: 0x2::object::ID,
        keeper: address,
    }

    struct JasonBingoReleaseChangedEvent has copy, drop {
        house_id: 0x2::object::ID,
        enabled: bool,
    }

    struct JasonBingoRoundSettledEvent has copy, drop {
        round_id: 0x2::object::ID,
        player: address,
        card_count: u64,
        winning_count: u64,
        stake: u64,
        payout: u64,
        fee: u64,
        round: u64,
    }

    struct JasonBingoPayoutClaimedEvent has copy, drop {
        round_id: 0x2::object::ID,
        player: address,
        amount: u64,
    }

    struct JasonBingoRoundRefundedEvent has copy, drop {
        round_id: 0x2::object::ID,
        player: address,
        amount: u64,
    }

    struct RoundCommittedEvent has copy, drop {
        commitment_id: 0x2::object::ID,
        player: address,
        game: u8,
        stake: u64,
        reveal_deadline_ms: u64,
    }

    struct RoundRevealedEvent has copy, drop {
        commitment_id: 0x2::object::ID,
        player: address,
        game: u8,
        outcome: u64,
        stake: u64,
        payout: u64,
        won: bool,
        round: u64,
    }

    struct RoundPayoutCreatedEvent has copy, drop {
        payout_id: 0x2::object::ID,
        player: address,
        amount: u64,
        round: u64,
    }

    struct RoundExpiredEvent has copy, drop {
        commitment_id: 0x2::object::ID,
        player: address,
        game: u8,
        stake: u64,
        round: u64,
    }

    struct BlackjackOpenedEvent has copy, drop {
        session_id: 0x2::object::ID,
        player: address,
        stake: u64,
        player_total: u64,
        dealer_up_card: u8,
    }

    struct BlackjackActionEvent has copy, drop {
        session_id: 0x2::object::ID,
        player: address,
        action: u8,
        card: u8,
        player_total: u64,
        dealer_total: u64,
        status: u8,
    }

    struct BlackjackSettledEvent has copy, drop {
        session_id: 0x2::object::ID,
        player: address,
        stake: u64,
        player_total: u64,
        dealer_total: u64,
        result: u8,
        payout: u64,
        fee: u64,
        round: u64,
    }

    struct BlackjackSettlementCardsEvent has copy, drop {
        session_id: 0x2::object::ID,
        player: address,
        player_cards: vector<u8>,
        dealer_cards: vector<u8>,
    }

    struct JasonBlackjackTableCreatedEvent has copy, drop {
        table_id: 0x2::object::ID,
        host: address,
    }

    struct JasonBlackjackTableJoinedEvent has copy, drop {
        table_id: 0x2::object::ID,
        round: u64,
        seat: u8,
        player: address,
        stake: u64,
    }

    struct JasonBlackjackTableStartedEvent has copy, drop {
        table_id: 0x2::object::ID,
        round: u64,
        seat_count: u8,
        dealer_up_card: u8,
    }

    struct JasonBlackjackTableActionEvent has copy, drop {
        table_id: 0x2::object::ID,
        round: u64,
        seat: u8,
        player: address,
        action: u8,
        card: u8,
        player_total: u64,
        dealer_total: u64,
        status: u8,
    }

    struct JasonBlackjackTableSettledEvent has copy, drop {
        table_id: 0x2::object::ID,
        round: u64,
        seat: u8,
        player: address,
        stake: u64,
        player_total: u64,
        dealer_total: u64,
        result: u8,
        payout: u64,
        fee: u64,
    }

    struct JasonBlackjackTableCancelledEvent has copy, drop {
        table_id: 0x2::object::ID,
        host: address,
        round: u64,
    }

    struct JasonBlackjackTableV2CreatedEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        host: address,
        lobby_deadline_ms: u64,
    }

    struct JasonBlackjackTableV2JoinedEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        seat: u8,
        player: address,
        stake: u64,
    }

    struct JasonBlackjackTableV2ReadyEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        seat: u8,
        player: address,
        ready: bool,
    }

    struct JasonBlackjackTableV2StartedEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        seat_count: u8,
        turn_seat: u8,
        turn_deadline_ms: u64,
        dealer_up_card: u8,
    }

    struct JasonBlackjackTableV2ActionEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        seat: u8,
        player: address,
        action: u8,
        card: u8,
        player_total: u64,
        turn_seat: u8,
        turn_deadline_ms: u64,
        timed_out: bool,
    }

    struct JasonBlackjackTableV2SettledEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        seat: u8,
        player: address,
        stake: u64,
        player_total: u64,
        dealer_total: u64,
        result: u8,
        payout: u64,
        fee: u64,
    }

    struct JasonBlackjackTableV2CancelledEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        cancelled_by: address,
        expired: bool,
    }

    struct JasonBlackjackTableV2HostTransferredEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
        old_host: address,
        new_host: address,
    }

    struct JasonBlackjackTableV2RematchEvent has copy, drop {
        table_id: 0x2::object::ID,
        schema_version: u64,
        round: u64,
        action_seq: u64,
    }

    struct HouseWithdrawalEvent has copy, drop {
        recipient: address,
        amount: u64,
    }

    struct DepositEvent has copy, drop {
        amount: u64,
        vault_balance: u64,
    }

    struct PauseChangeEvent has copy, drop {
        old_paused: bool,
        new_paused: bool,
    }

    struct LimitChangeEvent has copy, drop {
        old_min_bet: u64,
        old_max_bet: u64,
        old_max_payout_bps: u64,
        new_min_bet: u64,
        new_max_bet: u64,
        new_max_payout_bps: u64,
    }

    struct JasonDepositEvent has copy, drop {
        amount: u64,
        vault_balance: u64,
    }

    struct JasonPauseChangeEvent has copy, drop {
        old_paused: bool,
        new_paused: bool,
    }

    struct JasonLimitChangeEvent has copy, drop {
        old_min_bet: u64,
        old_max_bet: u64,
        old_max_payout_bps: u64,
        new_min_bet: u64,
        new_max_bet: u64,
        new_max_payout_bps: u64,
    }

    struct LockedReserveKey has copy, drop, store {
        marker: bool,
    }

    struct JasonBingoPendingRoundsKey has copy, drop, store {
        marker: bool,
    }

    struct JasonBingoKeeperKey has copy, drop, store {
        marker: bool,
    }

    struct JasonBingoEnabledKey has copy, drop, store {
        marker: bool,
    }

    struct WagerHouseKey has copy, drop, store {
        marker: bool,
    }

    struct WagerReserveKey has copy, drop, store {
        marker: bool,
    }

    struct JasonBingoDeadlineKey has copy, drop, store {
        marker: bool,
    }

    struct BlackjackTableReserveKey has copy, drop, store {
        marker: bool,
    }

    struct BlackjackTableHouseKey has copy, drop, store {
        marker: bool,
    }

    struct LegacyOwnedCommitsDisabledKey has copy, drop, store {
        marker: bool,
    }

    struct LegacyOwnedCommitsChangedEvent has copy, drop {
        house_id: 0x2::object::ID,
        asset: u8,
        enabled: bool,
    }

    fun add_jason_bingo_pending_round(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID) {
        let v0 = JasonBingoPendingRoundsKey{marker: true};
        if (0x2::dynamic_field::exists_<JasonBingoPendingRoundsKey>(arg0, v0)) {
            0x1::vector::push_back<0x2::object::ID>(0x2::dynamic_field::borrow_mut<JasonBingoPendingRoundsKey, vector<0x2::object::ID>>(arg0, v0), arg1);
        } else {
            let v1 = 0x1::vector::empty<0x2::object::ID>();
            0x1::vector::push_back<0x2::object::ID>(&mut v1, arg1);
            0x2::dynamic_field::add<JasonBingoPendingRoundsKey, vector<0x2::object::ID>>(arg0, v0, v1);
        };
    }

    fun add_locked_reserve(arg0: &mut 0x2::object::UID, arg1: u64) {
        let v0 = LockedReserveKey{marker: true};
        if (0x2::dynamic_field::exists_<LockedReserveKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<LockedReserveKey, u64>(arg0, v0) = locked_reserve(arg0) + arg1;
        } else {
            0x2::dynamic_field::add<LockedReserveKey, u64>(arg0, v0, locked_reserve(arg0) + arg1);
        };
    }

    fun advance_v2_turn(arg0: &mut JasonBlackjackTableV2, arg1: u64) {
        let v0 = next_v2_active_seat(arg0, arg0.turn_seat);
        arg0.turn_seat = v0;
        let v1 = if (v0 == 255) {
            0
        } else {
            arg1 + 60000
        };
        arg0.turn_deadline_ms = v1;
    }

    fun all_v2_seats_settled(arg0: &JasonBlackjackTableV2) : bool {
        let v0 = 0;
        let v1 = 0;
        while (v0 < 6) {
            let v2 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v0);
            if (v2.occupied) {
                v1 = v1 + 1;
                if (v2.status != 1) {
                    return false
                };
            };
            v0 = v0 + 1;
        };
        v1 > 0
    }

    public(friend) fun assert_jason_slot_house(arg0: &JasonHouse, arg1: 0x2::object::ID) {
        assert!(arg1 == 0x2::object::uid_to_inner(&arg0.id), 12);
    }

    public(friend) fun assert_sui_slot_house(arg0: &House, arg1: 0x2::object::ID) {
        assert!(arg1 == 0x2::object::uid_to_inner(&arg0.id), 12);
    }

    fun blackjack_card_value(arg0: u8) : u64 {
        if (arg0 == 1) {
            11
        } else if (arg0 >= 10) {
            10
        } else {
            (arg0 as u64)
        }
    }

    fun blackjack_draw(arg0: &mut 0x2::random::RandomGenerator) : u8 {
        0x2::random::generate_u8_in_range(arg0, 1, 13)
    }

    fun blackjack_hand_total(arg0: &vector<u8>) : u64 {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(arg0)) {
            let v3 = *0x1::vector::borrow<u8>(arg0, v2);
            v0 = v0 + blackjack_card_value(v3);
            if (v3 == 1) {
                v1 = v1 + 1;
            };
            v2 = v2 + 1;
        };
        while (v0 > 21 && v1 > 0) {
            v0 = v0 - 10;
            v1 = v1 - 1;
        };
        v0
    }

    fun blackjack_payout_bps(arg0: u8) : u64 {
        if (arg0 == 3) {
            230
        } else if (arg0 == 1) {
            185
        } else if (arg0 == 2) {
            100
        } else {
            0
        }
    }

    fun blackjack_reserve(arg0: u64) : u64 {
        arg0 * 230 / 100 + arg0 * 250 / 10000
    }

    fun blackjack_result(arg0: &vector<u8>, arg1: u64, arg2: &vector<u8>, arg3: u64) : u8 {
        let v0 = 0x1::vector::length<u8>(arg0) == 2 && arg1 == 21;
        let v1 = 0x1::vector::length<u8>(arg2) == 2 && arg3 == 21;
        if (v0 && !v1) {
            3
        } else if (arg1 > 21) {
            0
        } else if (arg3 > 21 || arg1 > arg3) {
            1
        } else if (arg1 == arg3) {
            2
        } else {
            0
        }
    }

    fun blackjack_total(arg0: u8, arg1: u8) : u64 {
        let v0 = blackjack_card_value(arg0) + blackjack_card_value(arg1);
        let v1 = if (arg0 == 1) {
            1
        } else {
            0
        };
        let v2 = v1;
        if (arg1 == 1) {
            v2 = v1 + 1;
        };
        while (v0 > 21 && v2 > 0) {
            v0 = v0 - 10;
            v2 = v2 - 1;
        };
        v0
    }

    entry fun buy_jason_bingo_cards(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: u64, arg3: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(jason_bingo_enabled(&arg0.id), 13);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        assert!(arg2 > 0 && arg2 <= 100, 13);
        assert!(100000000 >= arg0.min_bet && 100000000 <= arg0.max_bet, 1);
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg3);
        assert!(v0 == arg2 * 100000000, 1);
        let v1 = v0 * arg1.fee_bps / 10000;
        let v2 = v0 * 160 / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg4);
        let v5 = JasonBingoRound{
            id             : 0x2::object::new(arg4),
            house_id       : 0x2::object::uid_to_inner(&arg0.id),
            player         : v4,
            card_count     : arg2,
            stake_amount   : v0,
            reserve_amount : v2,
            stake          : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg3),
            payout         : 0x2::balance::zero<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(),
            phase          : 0,
            card_numbers   : 0x1::vector::empty<u8>(),
            draw_numbers   : 0x1::vector::empty<u8>(),
            card_hits      : 0x1::vector::empty<u8>(),
            winning_cards  : 0x1::vector::empty<u8>(),
            payout_amount  : 0,
            fee_amount     : v1,
            house_round    : 0,
            payout_claimed : false,
        };
        let v6 = 0x2::object::uid_to_inner(&v5.id);
        let v7 = &mut arg0.id;
        add_jason_bingo_pending_round(v7, v6);
        let v8 = JasonBingoCardsPurchasedEvent{
            round_id   : v6,
            house_id   : 0x2::object::uid_to_inner(&arg0.id),
            player     : v4,
            card_count : arg2,
            card_price : 100000000,
            stake      : v0,
            reserve    : v2,
        };
        0x2::event::emit<JasonBingoCardsPurchasedEvent>(v8);
        0x2::transfer::share_object<JasonBingoRound>(v5);
    }

    entry fun buy_jason_bingo_cards_with_deadline(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: u64, arg3: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(jason_bingo_enabled(&arg0.id), 13);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        assert!(arg2 > 0 && arg2 <= 100, 13);
        assert!(100000000 >= arg0.min_bet && 100000000 <= arg0.max_bet, 1);
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg3);
        assert!(v0 == arg2 * 100000000, 1);
        let v1 = v0 * arg1.fee_bps / 10000;
        let v2 = v0 * 160 / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg5);
        let v5 = JasonBingoRound{
            id             : 0x2::object::new(arg5),
            house_id       : 0x2::object::uid_to_inner(&arg0.id),
            player         : v4,
            card_count     : arg2,
            stake_amount   : v0,
            reserve_amount : v2,
            stake          : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg3),
            payout         : 0x2::balance::zero<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(),
            phase          : 0,
            card_numbers   : 0x1::vector::empty<u8>(),
            draw_numbers   : 0x1::vector::empty<u8>(),
            card_hits      : 0x1::vector::empty<u8>(),
            winning_cards  : 0x1::vector::empty<u8>(),
            payout_amount  : 0,
            fee_amount     : v1,
            house_round    : 0,
            payout_claimed : false,
        };
        let v6 = JasonBingoDeadlineKey{marker: true};
        0x2::dynamic_field::add<JasonBingoDeadlineKey, u64>(&mut v5.id, v6, 0x2::clock::timestamp_ms(arg4) + 1800000);
        let v7 = 0x2::object::uid_to_inner(&v5.id);
        let v8 = &mut arg0.id;
        add_jason_bingo_pending_round(v8, v7);
        let v9 = JasonBingoCardsPurchasedEvent{
            round_id   : v7,
            house_id   : 0x2::object::uid_to_inner(&arg0.id),
            player     : v4,
            card_count : arg2,
            card_price : 100000000,
            stake      : v0,
            reserve    : v2,
        };
        0x2::event::emit<JasonBingoCardsPurchasedEvent>(v9);
        0x2::transfer::share_object<JasonBingoRound>(v5);
    }

    entry fun cancel_expired_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 0, 8);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.lobby_deadline_ms, 11);
        refund_v2_lobby(arg0, arg2);
        arg0.phase = 3;
        arg0.action_seq = arg0.action_seq + 1;
        let v1 = JasonBlackjackTableV2CancelledEvent{
            table_id       : 0x2::object::uid_to_inner(&arg0.id),
            schema_version : arg0.schema_version,
            round          : arg0.round,
            action_seq     : arg0.action_seq,
            cancelled_by   : v0,
            expired        : true,
        };
        0x2::event::emit<JasonBlackjackTableV2CancelledEvent>(v1);
    }

    entry fun cancel_jason_blackjack_table(arg0: &mut JasonBlackjackTable, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(arg0.phase == 0, 8);
        assert!(v0 == arg0.host, 9);
        let v1 = 0;
        while (v1 < 0x1::vector::length<JasonBlackjackTableSeat>(&arg0.seats)) {
            let v2 = 0x1::vector::borrow_mut<JasonBlackjackTableSeat>(&mut arg0.seats, v1);
            if (v2.occupied) {
                v2.occupied = false;
                v2.status = 1;
                0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut v2.stake), arg1), v2.player);
            };
            v1 = v1 + 1;
        };
        arg0.phase = 2;
        let v3 = JasonBlackjackTableCancelledEvent{
            table_id : 0x2::object::uid_to_inner(&arg0.id),
            host     : v0,
            round    : arg0.round,
        };
        0x2::event::emit<JasonBlackjackTableCancelledEvent>(v3);
    }

    entry fun cancel_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 0, 8);
        assert!(v0 == arg0.host, 9);
        refund_v2_lobby(arg0, arg1);
        arg0.phase = 3;
        arg0.action_seq = arg0.action_seq + 1;
        let v1 = JasonBlackjackTableV2CancelledEvent{
            table_id       : 0x2::object::uid_to_inner(&arg0.id),
            schema_version : arg0.schema_version,
            round          : arg0.round,
            action_seq     : arg0.action_seq,
            cancelled_by   : v0,
            expired        : false,
        };
        0x2::event::emit<JasonBlackjackTableV2CancelledEvent>(v1);
    }

    entry fun claim_jason_bingo_payout(arg0: &mut JasonBingoRound, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 1, 13);
        assert!(arg0.player == 0x2::tx_context::sender(arg1), 1);
        assert!(!arg0.payout_claimed && arg0.payout_amount > 0, 15);
        arg0.payout_claimed = true;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.payout), arg1), arg0.player);
        let v0 = JasonBingoPayoutClaimedEvent{
            round_id : 0x2::object::uid_to_inner(&arg0.id),
            player   : arg0.player,
            amount   : arg0.payout_amount,
        };
        0x2::event::emit<JasonBingoPayoutClaimedEvent>(v0);
    }

    entry fun claim_jason_payout(arg0: RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut 0x2::tx_context::TxContext) {
        let RoundPayout {
            id     : v0,
            player : v1,
            amount : _,
            payout : v3,
        } = arg0;
        assert!(v1 == 0x2::tx_context::sender(arg1), 1);
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(v3, arg1), v1);
    }

    entry fun claim_sui_payout(arg0: RoundPayout<0x2::sui::SUI>, arg1: &mut 0x2::tx_context::TxContext) {
        let RoundPayout {
            id     : v0,
            player : v1,
            amount : _,
            payout : v3,
        } = arg0;
        assert!(v1 == 0x2::tx_context::sender(arg1), 1);
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(v3, arg1), v1);
    }

    entry fun commit_jason_round(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(!legacy_owned_commits_disabled(&arg0.id), 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg5);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        validate_round(arg2, arg3, arg4, arg0.max_payout_bps);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * worst_case_payout_bps(arg2, arg3, arg4, arg0.max_payout_bps) / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg7);
        let v5 = RoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
            id                 : 0x2::object::new(arg7),
            player             : v4,
            stake              : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg5),
            wager              : v0,
            game               : arg2,
            target             : arg3,
            above              : arg4,
            max_payout_bps     : arg0.max_payout_bps,
            reveal_deadline_ms : 0x2::clock::timestamp_ms(arg6) + 300000,
        };
        let v6 = &mut v5.id;
        store_wager_metadata(v6, 0x2::object::uid_to_inner(&arg0.id), v2);
        let v7 = RoundCommittedEvent{
            commitment_id      : 0x2::object::uid_to_inner(&v5.id),
            player             : v4,
            game               : arg2,
            stake              : v0,
            reveal_deadline_ms : v5.reveal_deadline_ms,
        };
        0x2::event::emit<RoundCommittedEvent>(v7);
        0x2::transfer::transfer<RoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v5, v4);
    }

    entry fun commit_jason_round_shared(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg5);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        validate_round(arg2, arg3, arg4, arg0.max_payout_bps);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * worst_case_payout_bps(arg2, arg3, arg4, arg0.max_payout_bps) / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg7);
        let v5 = 0x2::clock::timestamp_ms(arg6) + 300000;
        let v6 = SharedRoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
            id                 : 0x2::object::new(arg7),
            house_id           : 0x2::object::uid_to_inner(&arg0.id),
            player             : v4,
            stake              : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg5),
            wager              : v0,
            game               : arg2,
            target             : arg3,
            above              : arg4,
            max_payout_bps     : arg0.max_payout_bps,
            reserve            : v2,
            reveal_deadline_ms : v5,
            settled            : false,
        };
        let v7 = RoundCommittedEvent{
            commitment_id      : 0x2::object::uid_to_inner(&v6.id),
            player             : v4,
            game               : arg2,
            stake              : v0,
            reveal_deadline_ms : v5,
        };
        0x2::event::emit<RoundCommittedEvent>(v7);
        0x2::transfer::share_object<SharedRoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v6);
    }

    entry fun commit_sui_round(arg0: &mut House, arg1: &RevenueConfig, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(!legacy_owned_commits_disabled(&arg0.id), 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg5);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        validate_round(arg2, arg3, arg4, arg0.max_payout_bps);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * worst_case_payout_bps(arg2, arg3, arg4, arg0.max_payout_bps) / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x2::sui::SUI>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg7);
        let v5 = RoundCommitment<0x2::sui::SUI>{
            id                 : 0x2::object::new(arg7),
            player             : v4,
            stake              : 0x2::coin::into_balance<0x2::sui::SUI>(arg5),
            wager              : v0,
            game               : arg2,
            target             : arg3,
            above              : arg4,
            max_payout_bps     : arg0.max_payout_bps,
            reveal_deadline_ms : 0x2::clock::timestamp_ms(arg6) + 300000,
        };
        let v6 = &mut v5.id;
        store_wager_metadata(v6, 0x2::object::uid_to_inner(&arg0.id), v2);
        let v7 = RoundCommittedEvent{
            commitment_id      : 0x2::object::uid_to_inner(&v5.id),
            player             : v4,
            game               : arg2,
            stake              : v0,
            reveal_deadline_ms : v5.reveal_deadline_ms,
        };
        0x2::event::emit<RoundCommittedEvent>(v7);
        0x2::transfer::transfer<RoundCommitment<0x2::sui::SUI>>(v5, v4);
    }

    entry fun commit_sui_round_shared(arg0: &mut House, arg1: &RevenueConfig, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg5);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        validate_round(arg2, arg3, arg4, arg0.max_payout_bps);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * worst_case_payout_bps(arg2, arg3, arg4, arg0.max_payout_bps) / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x2::sui::SUI>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg7);
        let v5 = 0x2::clock::timestamp_ms(arg6) + 300000;
        let v6 = SharedRoundCommitment<0x2::sui::SUI>{
            id                 : 0x2::object::new(arg7),
            house_id           : 0x2::object::uid_to_inner(&arg0.id),
            player             : v4,
            stake              : 0x2::coin::into_balance<0x2::sui::SUI>(arg5),
            wager              : v0,
            game               : arg2,
            target             : arg3,
            above              : arg4,
            max_payout_bps     : arg0.max_payout_bps,
            reserve            : v2,
            reveal_deadline_ms : v5,
            settled            : false,
        };
        let v7 = RoundCommittedEvent{
            commitment_id      : 0x2::object::uid_to_inner(&v6.id),
            player             : v4,
            game               : arg2,
            stake              : v0,
            reveal_deadline_ms : v5,
        };
        0x2::event::emit<RoundCommittedEvent>(v7);
        0x2::transfer::share_object<SharedRoundCommitment<0x2::sui::SUI>>(v6);
    }

    entry fun create_jason_blackjack_table(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg0);
        let v1 = JasonBlackjackTable{
            id              : 0x2::object::new(arg0),
            host            : v0,
            phase           : 0,
            round           : 0,
            dealer_cards    : 0x1::vector::empty<u8>(),
            dealer_resolved : false,
            seats           : 0x1::vector::empty<JasonBlackjackTableSeat>(),
        };
        let v2 = JasonBlackjackTableCreatedEvent{
            table_id : 0x2::object::uid_to_inner(&v1.id),
            host     : v0,
        };
        0x2::event::emit<JasonBlackjackTableCreatedEvent>(v2);
        0x2::transfer::share_object<JasonBlackjackTable>(v1);
    }

    entry fun create_jason_blackjack_table_v2(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = 0x1::vector::empty<JasonBlackjackTableV2Seat>();
        let v2 = 0;
        while (v2 < 6) {
            0x1::vector::push_back<JasonBlackjackTableV2Seat>(&mut v1, empty_jason_blackjack_table_v2_seat());
            v2 = v2 + 1;
        };
        let v3 = JasonBlackjackTableV2{
            id                : 0x2::object::new(arg1),
            schema_version    : 2,
            host              : v0,
            phase             : 0,
            round             : 0,
            action_seq        : 0,
            turn_seat         : 255,
            turn_deadline_ms  : 0,
            lobby_deadline_ms : 0x2::clock::timestamp_ms(arg0) + 300000,
            dealer_cards      : 0x1::vector::empty<u8>(),
            dealer_resolved   : false,
            seats             : v1,
        };
        let v4 = JasonBlackjackTableV2CreatedEvent{
            table_id          : 0x2::object::uid_to_inner(&v3.id),
            schema_version    : 2,
            host              : v0,
            lobby_deadline_ms : v3.lobby_deadline_ms,
        };
        0x2::event::emit<JasonBlackjackTableV2CreatedEvent>(v4);
        0x2::transfer::share_object<JasonBlackjackTableV2>(v3);
    }

    entry fun create_jason_house(arg0: &AdminCap, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = JasonHouse{
            id             : 0x2::object::new(arg1),
            vault          : 0x2::balance::zero<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(),
            min_bet        : 1000000,
            max_bet        : 10000000000,
            max_payout_bps : 500,
            paused         : true,
            round          : 0,
        };
        0x2::transfer::share_object<JasonHouse>(v0);
    }

    entry fun create_revenue_config(arg0: &AdminCap, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = RevenueConfig{
            id        : 0x2::object::new(arg1),
            recipient : @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4,
            fee_bps   : 250,
        };
        0x2::transfer::share_object<RevenueConfig>(v0);
    }

    entry fun deposit(arg0: &mut House, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &AdminCap) {
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.vault, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        let v0 = DepositEvent{
            amount        : 0x2::coin::value<0x2::sui::SUI>(&arg1),
            vault_balance : 0x2::balance::value<0x2::sui::SUI>(&arg0.vault),
        };
        0x2::event::emit<DepositEvent>(v0);
    }

    entry fun deposit_jason(arg0: &mut JasonHouse, arg1: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &AdminCap) {
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg1));
        let v0 = JasonDepositEvent{
            amount        : 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1),
            vault_balance : 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault),
        };
        0x2::event::emit<JasonDepositEvent>(v0);
    }

    fun dice_payout(arg0: u8, arg1: bool) : u64 {
        let v0 = if (arg1) {
            100 - arg0
        } else {
            arg0
        };
        9500 / (v0 as u64)
    }

    fun empty_jason_blackjack_table_v2_seat() : JasonBlackjackTableV2Seat {
        JasonBlackjackTableV2Seat{
            occupied     : false,
            ready        : false,
            player       : @0x0,
            stake        : 0x2::balance::zero<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(),
            wager        : 0,
            player_cards : 0x1::vector::empty<u8>(),
            status       : 1,
            result       : 0,
            payout       : 0,
            fee          : 0,
            action_seq   : 0,
            timed_out    : false,
        }
    }

    fun encode_sic_bo_outcome(arg0: u8, arg1: u8, arg2: u8) : u64 {
        (arg0 as u64) * 100 + (arg1 as u64) * 10 + (arg2 as u64)
    }

    entry fun expire_jason_blackjack_shared(arg0: &mut SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &0x2::clock::Clock) {
        assert!(arg0.status == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg2) > arg0.action_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = arg0.reserve;
        assert!(v0 <= locked_reserve(&arg1.id), 4);
        let v1 = &mut arg1.id;
        release_locked_reserve(v1, v0);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake));
        arg0.status = 2;
        arg1.round = arg1.round + 1;
        let v2 = BlackjackSettledEvent{
            session_id   : 0x2::object::uid_to_inner(&arg0.id),
            player       : arg0.player,
            stake        : arg0.wager,
            player_total : blackjack_hand_total(&arg0.player_cards),
            dealer_total : blackjack_hand_total(&arg0.dealer_cards),
            result       : 4,
            payout       : 0,
            fee          : 0,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v2);
    }

    entry fun expire_jason_round(arg0: RoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::clock::timestamp_ms(arg3) > arg0.reveal_deadline_ms, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), legacy_round_reserve(arg0.wager, arg0.game, arg0.target, arg0.above, arg0.max_payout_bps));
        let RoundCommitment {
            id                 : v4,
            player             : v5,
            stake              : v6,
            wager              : v7,
            game               : v8,
            target             : _,
            above              : _,
            max_payout_bps     : _,
            reveal_deadline_ms : _,
        } = arg0;
        let v13 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v14 = &mut arg1.id;
            release_locked_reserve(v14, v2);
        };
        let v15 = v7 * arg2.fee_bps / 10000;
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v6);
        let v16 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        let v17 = locked_reserve(&arg1.id);
        assert!(v16 >= v17 && v15 <= v16 - v17, 4);
        arg1.round = arg1.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v15), arg4), arg2.recipient);
        0x2::object::delete(v13);
        let v18 = RoundExpiredEvent{
            commitment_id : 0x2::object::uid_to_inner(&v13),
            player        : v5,
            game          : v8,
            stake         : v7,
            round         : arg1.round,
        };
        0x2::event::emit<RoundExpiredEvent>(v18);
        let v19 = PlayEvent{
            player  : v5,
            game    : v8,
            outcome : 0,
            stake   : v7,
            payout  : 0,
            won     : false,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v19);
        let v20 = RevenueEvent{
            player    : v5,
            recipient : arg2.recipient,
            game      : v8,
            stake     : v7,
            fee       : v15,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v20);
    }

    entry fun expire_jason_round_shared(arg0: &mut SharedRoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.settled, 1);
        assert!(0x2::clock::timestamp_ms(arg3) > arg0.reveal_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = arg0.player;
        let v1 = arg0.wager;
        let v2 = arg0.game;
        let v3 = arg0.reserve;
        arg0.settled = true;
        assert!(v3 <= locked_reserve(&arg1.id), 4);
        let v4 = &mut arg1.id;
        release_locked_reserve(v4, v3);
        let v5 = v1 * arg2.fee_bps / 10000;
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake));
        let v6 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        let v7 = locked_reserve(&arg1.id);
        assert!(v6 >= v7 && v5 <= v6 - v7, 4);
        arg1.round = arg1.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v5), arg4), arg2.recipient);
        let v8 = RoundExpiredEvent{
            commitment_id : 0x2::object::uid_to_inner(&arg0.id),
            player        : v0,
            game          : v2,
            stake         : v1,
            round         : arg1.round,
        };
        0x2::event::emit<RoundExpiredEvent>(v8);
        let v9 = PlayEvent{
            player  : v0,
            game    : v2,
            outcome : 0,
            stake   : v1,
            payout  : 0,
            won     : false,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v9);
        let v10 = RevenueEvent{
            player    : v0,
            recipient : arg2.recipient,
            game      : v2,
            stake     : v1,
            fee       : v5,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v10);
    }

    public(friend) fun expire_jason_slot(arg0: &mut JasonHouse, arg1: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg2 <= locked_reserve(&arg0.id), 4);
        let v0 = &mut arg0.id;
        release_locked_reserve(v0, arg2);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, arg1);
        let v1 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault);
        let v2 = locked_reserve(&arg0.id);
        assert!(v1 >= v2 && arg3 <= v1 - v2, 4);
        arg0.round = arg0.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, arg3), arg4), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        arg0.round
    }

    entry fun expire_sui_blackjack_shared(arg0: &mut SharedBlackjackSession<0x2::sui::SUI>, arg1: &mut House, arg2: &0x2::clock::Clock) {
        assert!(arg0.status == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg2) > arg0.action_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = arg0.reserve;
        assert!(v0 <= locked_reserve(&arg1.id), 4);
        let v1 = &mut arg1.id;
        release_locked_reserve(v1, v0);
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.stake));
        arg0.status = 2;
        arg1.round = arg1.round + 1;
        let v2 = BlackjackSettledEvent{
            session_id   : 0x2::object::uid_to_inner(&arg0.id),
            player       : arg0.player,
            stake        : arg0.wager,
            player_total : blackjack_hand_total(&arg0.player_cards),
            dealer_total : blackjack_hand_total(&arg0.dealer_cards),
            result       : 4,
            payout       : 0,
            fee          : 0,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v2);
    }

    entry fun expire_sui_round(arg0: RoundCommitment<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::clock::timestamp_ms(arg3) > arg0.reveal_deadline_ms, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), legacy_round_reserve(arg0.wager, arg0.game, arg0.target, arg0.above, arg0.max_payout_bps));
        let RoundCommitment {
            id                 : v4,
            player             : v5,
            stake              : v6,
            wager              : v7,
            game               : v8,
            target             : _,
            above              : _,
            max_payout_bps     : _,
            reveal_deadline_ms : _,
        } = arg0;
        let v13 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v14 = &mut arg1.id;
            release_locked_reserve(v14, v2);
        };
        let v15 = v7 * arg2.fee_bps / 10000;
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, v6);
        let v16 = 0x2::balance::value<0x2::sui::SUI>(&arg1.vault);
        let v17 = locked_reserve(&arg1.id);
        assert!(v16 >= v17 && v15 <= v16 - v17, 4);
        arg1.round = arg1.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v15), arg4), arg2.recipient);
        0x2::object::delete(v13);
        let v18 = RoundExpiredEvent{
            commitment_id : 0x2::object::uid_to_inner(&v13),
            player        : v5,
            game          : v8,
            stake         : v7,
            round         : arg1.round,
        };
        0x2::event::emit<RoundExpiredEvent>(v18);
        let v19 = PlayEvent{
            player  : v5,
            game    : v8,
            outcome : 0,
            stake   : v7,
            payout  : 0,
            won     : false,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v19);
        let v20 = RevenueEvent{
            player    : v5,
            recipient : arg2.recipient,
            game      : v8,
            stake     : v7,
            fee       : v15,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v20);
    }

    entry fun expire_sui_round_shared(arg0: &mut SharedRoundCommitment<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.settled, 1);
        assert!(0x2::clock::timestamp_ms(arg3) > arg0.reveal_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = arg0.player;
        let v1 = arg0.wager;
        let v2 = arg0.game;
        let v3 = arg0.reserve;
        arg0.settled = true;
        assert!(v3 <= locked_reserve(&arg1.id), 4);
        let v4 = &mut arg1.id;
        release_locked_reserve(v4, v3);
        let v5 = v1 * arg2.fee_bps / 10000;
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.stake));
        let v6 = 0x2::balance::value<0x2::sui::SUI>(&arg1.vault);
        let v7 = locked_reserve(&arg1.id);
        assert!(v6 >= v7 && v5 <= v6 - v7, 4);
        arg1.round = arg1.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v5), arg4), arg2.recipient);
        let v8 = RoundExpiredEvent{
            commitment_id : 0x2::object::uid_to_inner(&arg0.id),
            player        : v0,
            game          : v2,
            stake         : v1,
            round         : arg1.round,
        };
        0x2::event::emit<RoundExpiredEvent>(v8);
        let v9 = PlayEvent{
            player  : v0,
            game    : v2,
            outcome : 0,
            stake   : v1,
            payout  : 0,
            won     : false,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v9);
        let v10 = RevenueEvent{
            player    : v0,
            recipient : arg2.recipient,
            game      : v2,
            stake     : v1,
            fee       : v5,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v10);
    }

    public(friend) fun expire_sui_slot(arg0: &mut House, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg2 <= locked_reserve(&arg0.id), 4);
        let v0 = &mut arg0.id;
        release_locked_reserve(v0, arg2);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.vault, arg1);
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg0.vault);
        let v2 = locked_reserve(&arg0.id);
        assert!(v1 >= v2 && arg3 <= v1 - v2, 4);
        arg0.round = arg0.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.vault, arg3), arg4), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        arg0.round
    }

    fun first_v2_active_seat(arg0: &JasonBlackjackTableV2) : u8 {
        let v0 = 0;
        while (v0 < 6) {
            let v1 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v0);
            if (v1.occupied && v1.status == 0) {
                return (v0 as u8)
            };
            v0 = v0 + 1;
        };
        255
    }

    entry fun forfeit_blackjack(arg0: BlackjackSession, arg1: &mut House, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg2), 1);
        assert!(arg0.status == 0, 1);
        assert!(wager_house_id(&arg0.id, 0x2::object::uid_to_inner(&arg1.id)) == 0x2::object::uid_to_inner(&arg1.id), 12);
        arg0.status = 2;
        forfeit_blackjack_sui(arg0, arg1, blackjack_hand_total(&arg0.player_cards), blackjack_hand_total(&arg0.dealer_cards), arg2);
    }

    fun forfeit_blackjack_sui(arg0: BlackjackSession, arg1: &mut House, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), blackjack_reserve(arg0.wager));
        let BlackjackSession {
            id           : v4,
            player       : v5,
            stake        : v6,
            wager        : v7,
            player_cards : v8,
            dealer_cards : v9,
            status       : _,
        } = arg0;
        let v11 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v12 = 0x2::object::uid_to_inner(&v11);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v13 = &mut arg1.id;
            release_locked_reserve(v13, v2);
        };
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, v6);
        arg1.round = arg1.round + 1;
        0x2::object::delete(v11);
        let v14 = BlackjackSettledEvent{
            session_id   : v12,
            player       : v5,
            stake        : v7,
            player_total : arg2,
            dealer_total : arg3,
            result       : 4,
            payout       : 0,
            fee          : 0,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v14);
        let v15 = BlackjackSettlementCardsEvent{
            session_id   : v12,
            player       : v5,
            player_cards : v8,
            dealer_cards : v9,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v15);
    }

    entry fun forfeit_jason_blackjack(arg0: JasonBlackjackSession, arg1: &mut JasonHouse, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg2), 1);
        assert!(arg0.status == 0, 1);
        assert!(wager_house_id(&arg0.id, 0x2::object::uid_to_inner(&arg1.id)) == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), blackjack_reserve(arg0.wager));
        let JasonBlackjackSession {
            id           : v4,
            player       : v5,
            stake        : v6,
            wager        : v7,
            player_cards : v8,
            dealer_cards : v9,
            status       : _,
        } = arg0;
        let v11 = v9;
        let v12 = v8;
        let v13 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v14 = &mut arg1.id;
            release_locked_reserve(v14, v2);
        };
        let v15 = 0x2::object::uid_to_inner(&v13);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v6);
        arg1.round = arg1.round + 1;
        0x2::object::delete(v13);
        let v16 = BlackjackSettledEvent{
            session_id   : v15,
            player       : v5,
            stake        : v7,
            player_total : blackjack_hand_total(&v12),
            dealer_total : blackjack_hand_total(&v11),
            result       : 4,
            payout       : 0,
            fee          : 0,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v16);
        let v17 = BlackjackSettlementCardsEvent{
            session_id   : v15,
            player       : v5,
            player_cards : v12,
            dealer_cards : v11,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v17);
    }

    entry fun forfeit_jason_blackjack_shared(arg0: &mut SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg2), 1);
        assert!(arg0.status == 0, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = arg0.reserve;
        assert!(v0 <= locked_reserve(&arg1.id), 4);
        let v1 = &mut arg1.id;
        release_locked_reserve(v1, v0);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake));
        arg0.status = 2;
        arg1.round = arg1.round + 1;
        let v2 = 0x2::object::uid_to_inner(&arg0.id);
        let v3 = BlackjackSettledEvent{
            session_id   : v2,
            player       : arg0.player,
            stake        : arg0.wager,
            player_total : blackjack_hand_total(&arg0.player_cards),
            dealer_total : blackjack_hand_total(&arg0.dealer_cards),
            result       : 4,
            payout       : 0,
            fee          : 0,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v3);
        let v4 = BlackjackSettlementCardsEvent{
            session_id   : v2,
            player       : arg0.player,
            player_cards : arg0.player_cards,
            dealer_cards : arg0.dealer_cards,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v4);
    }

    entry fun forfeit_jason_blackjack_table(arg0: &mut JasonBlackjackTable, arg1: &mut JasonHouse, arg2: u8, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = (arg2 as u64);
        assert!(arg0.phase == 1, 8);
        assert!(v0 < 0x1::vector::length<JasonBlackjackTableSeat>(&arg0.seats), 10);
        let v1 = 0x2::tx_context::sender(arg3);
        let v2 = 0x1::vector::borrow_mut<JasonBlackjackTableSeat>(&mut arg0.seats, v0);
        assert!(v2.occupied && v2.player == v1, 10);
        assert!(v2.status == 0, 11);
        v2.status = 1;
        v2.result = 4;
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut v2.stake));
        arg1.round = arg1.round + 1;
        let v3 = JasonBlackjackTableSettledEvent{
            table_id     : 0x2::object::uid_to_inner(&arg0.id),
            round        : arg0.round,
            seat         : arg2,
            player       : v1,
            stake        : v2.wager,
            player_total : blackjack_hand_total(&v2.player_cards),
            dealer_total : blackjack_hand_total(&arg0.dealer_cards),
            result       : 4,
            payout       : 0,
            fee          : 0,
        };
        0x2::event::emit<JasonBlackjackTableSettledEvent>(v3);
    }

    entry fun forfeit_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: u8, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        forfeit_jason_blackjack_table_v2_internal(arg0, arg1, arg2, arg3, arg4, arg5, arg6, false, arg7);
    }

    fun forfeit_jason_blackjack_table_v2_internal(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: u8, arg6: u64, arg7: bool, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = (arg5 as u64);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 1, 8);
        assert!(arg6 == arg0.action_seq, 11);
        assert!(arg5 == arg0.turn_seat, 11);
        assert!(v0 < 6, 10);
        if (arg7) {
            assert!(v1 >= arg0.turn_deadline_ms, 11);
        };
        let v2 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v0);
        assert!(v2.occupied, 10);
        if (!arg7) {
            assert!(v2.player == 0x2::tx_context::sender(arg8), 10);
        };
        assert!(v2.status == 0, 11);
        let v3 = v2.player;
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v4 = 0x2::random::new_generator(arg3, arg8);
        let v5 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0);
        v5.status = 1;
        v5.result = 4;
        v5.timed_out = arg7;
        let v6 = blackjack_hand_total(&v5.player_cards);
        arg0.action_seq = arg0.action_seq + 1;
        0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0).action_seq = arg0.action_seq;
        let v7 = all_v2_seats_settled(arg0);
        if (v7) {
            arg0.turn_seat = 255;
            arg0.turn_deadline_ms = 0;
        } else {
            advance_v2_turn(arg0, v1);
        };
        let v8 = JasonBlackjackTableV2ActionEvent{
            table_id         : 0x2::object::uid_to_inner(&arg0.id),
            schema_version   : arg0.schema_version,
            round            : arg0.round,
            action_seq       : arg0.action_seq,
            seat             : arg5,
            player           : v3,
            action           : 3,
            card             : 0,
            player_total     : v6,
            turn_seat        : arg0.turn_seat,
            turn_deadline_ms : arg0.turn_deadline_ms,
            timed_out        : arg7,
        };
        0x2::event::emit<JasonBlackjackTableV2ActionEvent>(v8);
        if (v7) {
            let v9 = &mut v4;
            settle_jason_blackjack_table_v2(arg0, arg1, arg2, v9, arg8);
        };
    }

    entry fun forfeit_sui_blackjack_shared(arg0: &mut SharedBlackjackSession<0x2::sui::SUI>, arg1: &mut House, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg2), 1);
        assert!(arg0.status == 0, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = arg0.reserve;
        assert!(v0 <= locked_reserve(&arg1.id), 4);
        let v1 = &mut arg1.id;
        release_locked_reserve(v1, v0);
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.stake));
        arg0.status = 2;
        arg1.round = arg1.round + 1;
        let v2 = 0x2::object::uid_to_inner(&arg0.id);
        let v3 = BlackjackSettledEvent{
            session_id   : v2,
            player       : arg0.player,
            stake        : arg0.wager,
            player_total : blackjack_hand_total(&arg0.player_cards),
            dealer_total : blackjack_hand_total(&arg0.dealer_cards),
            result       : 4,
            payout       : 0,
            fee          : 0,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v3);
        let v4 = BlackjackSettlementCardsEvent{
            session_id   : v2,
            player       : arg0.player,
            player_cards : arg0.player_cards,
            dealer_cards : arg0.dealer_cards,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v4);
    }

    fun generate_jason_bingo_cards(arg0: &mut 0x2::random::RandomGenerator, arg1: u64) : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < arg1) {
            let v2 = jason_bingo_number_pool();
            let v3 = &mut v2;
            0x1::vector::append<u8>(&mut v0, jason_bingo_sample_unique(arg0, v3, 100));
            v1 = v1 + 1;
        };
        v0
    }

    fun generate_jason_bingo_draw(arg0: &mut 0x2::random::RandomGenerator) : vector<u8> {
        let v0 = jason_bingo_number_pool();
        let v1 = &mut v0;
        jason_bingo_sample_unique(arg0, v1, 20)
    }

    entry fun hit_blackjack(arg0: BlackjackSession, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg4), 1);
        assert!(arg0.status == 0, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        assert!(wager_house_id(&arg0.id, 0x2::object::uid_to_inner(&arg1.id)) == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = 0x2::random::new_generator(arg3, arg4);
        let v1 = &mut v0;
        let v2 = blackjack_draw(v1);
        0x1::vector::push_back<u8>(&mut arg0.player_cards, v2);
        let v3 = blackjack_hand_total(&arg0.player_cards);
        let v4 = blackjack_hand_total(&arg0.dealer_cards);
        if (v3 > 21) {
            arg0.status = 1;
            let v5 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : arg0.player,
                action       : 2,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 1,
            };
            0x2::event::emit<BlackjackActionEvent>(v5);
            settle_blackjack_sui(arg0, arg1, arg2, v3, v4, 0, arg4);
        } else {
            let v6 = arg0.player;
            let v7 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : v6,
                action       : 0,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 0,
            };
            0x2::event::emit<BlackjackActionEvent>(v7);
            0x2::transfer::transfer<BlackjackSession>(arg0, v6);
        };
    }

    entry fun hit_jason_blackjack(arg0: JasonBlackjackSession, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg4), 1);
        assert!(arg0.status == 0, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        assert!(wager_house_id(&arg0.id, 0x2::object::uid_to_inner(&arg1.id)) == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = 0x2::random::new_generator(arg3, arg4);
        let v1 = &mut v0;
        let v2 = blackjack_draw(v1);
        0x1::vector::push_back<u8>(&mut arg0.player_cards, v2);
        let v3 = blackjack_hand_total(&arg0.player_cards);
        let v4 = blackjack_hand_total(&arg0.dealer_cards);
        if (v3 > 21) {
            arg0.status = 1;
            let v5 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : arg0.player,
                action       : 2,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 1,
            };
            0x2::event::emit<BlackjackActionEvent>(v5);
            settle_blackjack_jason(arg0, arg1, arg2, v3, v4, 0, arg4);
        } else {
            let v6 = arg0.player;
            let v7 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : v6,
                action       : 0,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 0,
            };
            0x2::event::emit<BlackjackActionEvent>(v7);
            0x2::transfer::transfer<JasonBlackjackSession>(arg0, v6);
        };
    }

    entry fun hit_jason_blackjack_shared(arg0: &mut SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(arg0.status == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.action_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = 0x2::random::new_generator(arg3, arg5);
        let v1 = &mut v0;
        let v2 = blackjack_draw(v1);
        0x1::vector::push_back<u8>(&mut arg0.player_cards, v2);
        let v3 = blackjack_hand_total(&arg0.player_cards);
        let v4 = blackjack_hand_total(&arg0.dealer_cards);
        if (v3 > 21) {
            let v5 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : arg0.player,
                action       : 2,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 1,
            };
            0x2::event::emit<BlackjackActionEvent>(v5);
            settle_shared_blackjack_jason(arg0, arg1, arg2, v3, v4, 0, arg5);
        } else {
            let v6 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : arg0.player,
                action       : 0,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 0,
            };
            0x2::event::emit<BlackjackActionEvent>(v6);
        };
    }

    entry fun hit_jason_blackjack_table(arg0: &mut JasonBlackjackTable, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: u8, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = (arg4 as u64);
        assert!(arg0.phase == 1, 8);
        assert!(v0 < 0x1::vector::length<JasonBlackjackTableSeat>(&arg0.seats), 10);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v1 = 0x2::tx_context::sender(arg5);
        let v2 = 0x1::vector::borrow<JasonBlackjackTableSeat>(&arg0.seats, v0);
        assert!(v2.occupied && v2.player == v1, 10);
        assert!(v2.status == 0, 11);
        let v3 = 0x2::random::new_generator(arg3, arg5);
        let v4 = &mut v3;
        let v5 = blackjack_draw(v4);
        let v6 = false;
        let v7 = 0x1::vector::borrow_mut<JasonBlackjackTableSeat>(&mut arg0.seats, v0);
        0x1::vector::push_back<u8>(&mut v7.player_cards, v5);
        let v8 = blackjack_hand_total(&v7.player_cards);
        if (v8 > 21) {
            v7.status = 1;
            v7.result = 0;
            v6 = true;
        };
        let v9 = blackjack_hand_total(&arg0.dealer_cards);
        let v10 = if (v6) {
            2
        } else {
            0
        };
        let v11 = if (v6) {
            1
        } else {
            0
        };
        let v12 = JasonBlackjackTableActionEvent{
            table_id     : 0x2::object::uid_to_inner(&arg0.id),
            round        : arg0.round,
            seat         : arg4,
            player       : v1,
            action       : v10,
            card         : v5,
            player_total : v8,
            dealer_total : v9,
            status       : v11,
        };
        0x2::event::emit<JasonBlackjackTableActionEvent>(v12);
        if (v6) {
            settle_jason_blackjack_table_seat(arg0, arg1, arg2, v0, v8, v9, 0, arg5);
        };
    }

    entry fun hit_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: u8, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = (arg5 as u64);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        let v2 = 0x2::tx_context::sender(arg7);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 1, 8);
        assert!(arg6 == arg0.action_seq, 11);
        assert!(arg5 == arg0.turn_seat, 11);
        assert!(v1 < arg0.turn_deadline_ms, 11);
        assert!(v0 < 6, 10);
        let v3 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v0);
        assert!(v3.occupied && v3.player == v2, 10);
        assert!(v3.status == 0, 11);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v4 = 0x2::random::new_generator(arg3, arg7);
        let v5 = &mut v4;
        let v6 = blackjack_draw(v5);
        let v7 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0);
        0x1::vector::push_back<u8>(&mut v7.player_cards, v6);
        let v8 = blackjack_hand_total(&v7.player_cards);
        let v9 = v8 > 21;
        if (v9) {
            let v10 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0);
            v10.status = 1;
            v10.result = 0;
        };
        arg0.action_seq = arg0.action_seq + 1;
        0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0).action_seq = arg0.action_seq;
        let v11 = all_v2_seats_settled(arg0);
        if (v11) {
            arg0.turn_seat = 255;
            arg0.turn_deadline_ms = 0;
        } else {
            advance_v2_turn(arg0, v1);
        };
        let v12 = if (v9) {
            2
        } else {
            0
        };
        let v13 = JasonBlackjackTableV2ActionEvent{
            table_id         : 0x2::object::uid_to_inner(&arg0.id),
            schema_version   : arg0.schema_version,
            round            : arg0.round,
            action_seq       : arg0.action_seq,
            seat             : arg5,
            player           : v2,
            action           : v12,
            card             : v6,
            player_total     : v8,
            turn_seat        : arg0.turn_seat,
            turn_deadline_ms : arg0.turn_deadline_ms,
            timed_out        : false,
        };
        0x2::event::emit<JasonBlackjackTableV2ActionEvent>(v13);
        if (v11) {
            let v14 = &mut v4;
            settle_jason_blackjack_table_v2(arg0, arg1, arg2, v14, arg7);
        };
    }

    entry fun hit_sui_blackjack_shared(arg0: &mut SharedBlackjackSession<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(arg0.status == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.action_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = 0x2::random::new_generator(arg3, arg5);
        let v1 = &mut v0;
        let v2 = blackjack_draw(v1);
        0x1::vector::push_back<u8>(&mut arg0.player_cards, v2);
        let v3 = blackjack_hand_total(&arg0.player_cards);
        let v4 = blackjack_hand_total(&arg0.dealer_cards);
        if (v3 > 21) {
            let v5 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : arg0.player,
                action       : 2,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 1,
            };
            0x2::event::emit<BlackjackActionEvent>(v5);
            settle_shared_blackjack_sui(arg0, arg1, arg2, v3, v4, 0, arg5);
        } else {
            let v6 = BlackjackActionEvent{
                session_id   : 0x2::object::uid_to_inner(&arg0.id),
                player       : arg0.player,
                action       : 0,
                card         : v2,
                player_total : v3,
                dealer_total : v4,
                status       : 0,
            };
            0x2::event::emit<BlackjackActionEvent>(v6);
        };
    }

    fun house_has_reserve_room(arg0: u64, arg1: u64, arg2: u64) : bool {
        arg0 < arg1 && false || arg2 <= arg0 - arg1
    }

    fun house_pack_payout_cap_sufficient(arg0: u8, arg1: u8, arg2: u64) : bool {
        arg2 >= house_pack_required_payout_bps(arg0, arg1)
    }

    fun house_pack_required_payout_bps(arg0: u8, arg1: u8) : u64 {
        if (arg0 == 14) {
            (arg1 as u64) * 95
        } else if (arg0 == 15) {
            190
        } else if (arg0 == 16) {
            189
        } else if (arg0 == 17 || arg0 == 18) {
            189
        } else if (arg0 == 19) {
            160
        } else if (arg0 == 20) {
            380
        } else if (arg0 == 21) {
            285
        } else if (arg0 == 22) {
            300
        } else if (arg0 == 23) {
            380
        } else {
            0
        }
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = House{
            id             : 0x2::object::new(arg0),
            vault          : 0x2::balance::zero<0x2::sui::SUI>(),
            min_bet        : 1000000,
            max_bet        : 10000000000,
            max_payout_bps : 1960,
            paused         : true,
            round          : 0,
        };
        0x2::transfer::share_object<House>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    fun jackpot_payout(arg0: u8, arg1: u8, arg2: u8) : u64 {
        let v0 = arg0 == arg1 && arg1 == arg2;
        let v1 = if (arg0 == arg1) {
            true
        } else if (arg1 == arg2) {
            true
        } else {
            arg0 == arg2
        };
        let v2 = (arg0 + 1) % 10 == arg1 && (arg1 + 1) % 10 == arg2;
        if (v0 && arg0 == 7) {
            1960
        } else if (v0) {
            1000
        } else if (v1) {
            300
        } else if (v2) {
            200
        } else {
            0
        }
    }

    fun jason_bingo_enabled(arg0: &0x2::object::UID) : bool {
        let v0 = JasonBingoEnabledKey{marker: true};
        0x2::dynamic_field::exists_<JasonBingoEnabledKey>(arg0, v0) && *0x2::dynamic_field::borrow<JasonBingoEnabledKey, bool>(arg0, v0)
    }

    fun jason_bingo_keeper_address(arg0: &0x2::object::UID) : address {
        let v0 = JasonBingoKeeperKey{marker: true};
        assert!(0x2::dynamic_field::exists_<JasonBingoKeeperKey>(arg0, v0), 14);
        *0x2::dynamic_field::borrow<JasonBingoKeeperKey, address>(arg0, v0)
    }

    fun jason_bingo_number_pool() : vector<u8> {
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 1;
        while (v1 <= 200) {
            0x1::vector::push_back<u8>(&mut v0, (v1 as u8));
            v1 = v1 + 1;
        };
        v0
    }

    fun jason_bingo_sample_unique(arg0: &mut 0x2::random::RandomGenerator, arg1: &mut vector<u8>, arg2: u64) : vector<u8> {
        assert!(arg2 <= 0x1::vector::length<u8>(arg1), 13);
        let v0 = 0x1::vector::empty<u8>();
        let v1 = 0;
        while (v1 < arg2) {
            let v2 = v1 + (0x2::random::generate_u8_in_range(arg0, 0, ((0x1::vector::length<u8>(arg1) - v1 - 1) as u8)) as u64);
            let v3 = *0x1::vector::borrow<u8>(arg1, v2);
            *0x1::vector::borrow_mut<u8>(arg1, v1) = v3;
            *0x1::vector::borrow_mut<u8>(arg1, v2) = *0x1::vector::borrow<u8>(arg1, v1);
            0x1::vector::push_back<u8>(&mut v0, v3);
            v1 = v1 + 1;
        };
        v0
    }

    entry fun join_jason_blackjack_table(arg0: &mut JasonBlackjackTable, arg1: &JasonHouse, arg2: &RevenueConfig, arg3: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(arg0.phase == 0, 8);
        assert!(!arg1.paused, 2);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v1 = 0x1::vector::length<JasonBlackjackTableSeat>(&arg0.seats);
        assert!(v1 < 6, 8);
        let v2 = 0;
        while (v2 < v1) {
            assert!(0x1::vector::borrow<JasonBlackjackTableSeat>(&arg0.seats, v2).player != v0, 8);
            v2 = v2 + 1;
        };
        let v3 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg3);
        assert!(v3 >= arg1.min_bet && v3 <= arg1.max_bet, 1);
        let v4 = v3 * arg2.fee_bps / 10000;
        assert!(v4 > 0, 1);
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault), locked_reserve(&arg1.id), v3 * 230 / 100 + v4), 4);
        let v5 = JasonBlackjackTableSeat{
            occupied     : true,
            player       : v0,
            stake        : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg3),
            wager        : v3,
            player_cards : 0x1::vector::empty<u8>(),
            status       : 0,
            result       : 0,
            payout       : 0,
            fee          : 0,
        };
        0x1::vector::push_back<JasonBlackjackTableSeat>(&mut arg0.seats, v5);
        let v6 = JasonBlackjackTableJoinedEvent{
            table_id : 0x2::object::uid_to_inner(&arg0.id),
            round    : arg0.round,
            seat     : (v1 as u8),
            player   : v0,
            stake    : v3,
        };
        0x2::event::emit<JasonBlackjackTableJoinedEvent>(v6);
    }

    entry fun join_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &JasonHouse, arg2: &RevenueConfig, arg3: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 0, 8);
        assert!(!arg1.paused, 2);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v1 = 6;
        let v2 = 0;
        while (v2 < 6) {
            let v3 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v2);
            if (!v3.occupied) {
            };
            if (v3.occupied) {
                assert!(v3.player != v0, 8);
            };
            v2 = v2 + 1;
        };
        assert!(v1 < 6, 8);
        let v4 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg3);
        assert!(v4 >= arg1.min_bet && v4 <= arg1.max_bet, 1);
        let v5 = v4 * arg2.fee_bps / 10000;
        assert!(v5 > 0, 1);
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault), locked_reserve(&arg1.id), v4 * 230 / 100 + v5), 4);
        let v6 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v1);
        v6.occupied = true;
        v6.ready = false;
        v6.player = v0;
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut v6.stake, 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg3));
        v6.wager = v4;
        v6.status = 0;
        v6.result = 0;
        v6.payout = 0;
        v6.fee = 0;
        v6.action_seq = 0;
        v6.timed_out = false;
        arg0.action_seq = arg0.action_seq + 1;
        0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v1).action_seq = arg0.action_seq;
        let v7 = JasonBlackjackTableV2JoinedEvent{
            table_id       : 0x2::object::uid_to_inner(&arg0.id),
            schema_version : arg0.schema_version,
            round          : arg0.round,
            action_seq     : arg0.action_seq,
            seat           : (v1 as u8),
            player         : v0,
            stake          : v4,
        };
        0x2::event::emit<JasonBlackjackTableV2JoinedEvent>(v7);
    }

    fun legacy_owned_commits_disabled(arg0: &0x2::object::UID) : bool {
        let v0 = LegacyOwnedCommitsDisabledKey{marker: true};
        0x2::dynamic_field::exists_<LegacyOwnedCommitsDisabledKey>(arg0, v0) && *0x2::dynamic_field::borrow<LegacyOwnedCommitsDisabledKey, bool>(arg0, v0)
    }

    fun legacy_round_reserve(arg0: u64, arg1: u8, arg2: u8, arg3: bool, arg4: u64) : u64 {
        arg0 * worst_case_payout_bps(arg1, arg2, arg3, arg4) / 100 + arg0 * 250 / 10000
    }

    fun locked_reserve(arg0: &0x2::object::UID) : u64 {
        let v0 = LockedReserveKey{marker: true};
        if (0x2::dynamic_field::exists_<LockedReserveKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow<LockedReserveKey, u64>(arg0, v0)
        } else {
            0
        }
    }

    fun next_v2_active_seat(arg0: &JasonBlackjackTableV2, arg1: u8) : u8 {
        let v0 = 1;
        while (v0 <= 6) {
            let v1 = ((arg1 as u64) + v0) % 6;
            let v2 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v1);
            if (v2.occupied && v2.status == 0) {
                return (v1 as u8)
            };
            v0 = v0 + 1;
        };
        255
    }

    entry fun open_blackjack(arg0: &mut House, arg1: &RevenueConfig, arg2: &0x2::random::Random, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(!legacy_owned_commits_disabled(&arg0.id), 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg3);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * 230 / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x2::sui::SUI>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg4);
        let v5 = 0x2::random::new_generator(arg2, arg4);
        let v6 = 0x1::vector::empty<u8>();
        let v7 = 0x1::vector::empty<u8>();
        let v8 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v8));
        let v9 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v9));
        let v10 = &mut v5;
        0x1::vector::push_back<u8>(&mut v7, blackjack_draw(v10));
        let v11 = BlackjackSession{
            id           : 0x2::object::new(arg4),
            player       : v4,
            stake        : 0x2::coin::into_balance<0x2::sui::SUI>(arg3),
            wager        : v0,
            player_cards : v6,
            dealer_cards : v7,
            status       : 0,
        };
        let v12 = &mut v11.id;
        store_wager_metadata(v12, 0x2::object::uid_to_inner(&arg0.id), v2);
        let v13 = BlackjackOpenedEvent{
            session_id     : 0x2::object::uid_to_inner(&v11.id),
            player         : v4,
            stake          : v0,
            player_total   : blackjack_hand_total(&v6),
            dealer_up_card : *0x1::vector::borrow<u8>(&v11.dealer_cards, 0),
        };
        0x2::event::emit<BlackjackOpenedEvent>(v13);
        0x2::transfer::transfer<BlackjackSession>(v11, v4);
    }

    entry fun open_jason_blackjack(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: &0x2::random::Random, arg3: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(!legacy_owned_commits_disabled(&arg0.id), 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg3);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * 230 / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg4);
        let v5 = 0x2::random::new_generator(arg2, arg4);
        let v6 = 0x1::vector::empty<u8>();
        let v7 = 0x1::vector::empty<u8>();
        let v8 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v8));
        let v9 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v9));
        let v10 = &mut v5;
        0x1::vector::push_back<u8>(&mut v7, blackjack_draw(v10));
        let v11 = JasonBlackjackSession{
            id           : 0x2::object::new(arg4),
            player       : v4,
            stake        : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg3),
            wager        : v0,
            player_cards : v6,
            dealer_cards : v7,
            status       : 0,
        };
        let v12 = &mut v11.id;
        store_wager_metadata(v12, 0x2::object::uid_to_inner(&arg0.id), v2);
        let v13 = BlackjackOpenedEvent{
            session_id     : 0x2::object::uid_to_inner(&v11.id),
            player         : v4,
            stake          : v0,
            player_total   : blackjack_hand_total(&v6),
            dealer_up_card : *0x1::vector::borrow<u8>(&v11.dealer_cards, 0),
        };
        0x2::event::emit<BlackjackOpenedEvent>(v13);
        0x2::transfer::transfer<JasonBlackjackSession>(v11, v4);
    }

    entry fun open_jason_blackjack_shared(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: &0x2::random::Random, arg3: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg3);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * 230 / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg5);
        let v5 = 0x2::random::new_generator(arg2, arg5);
        let v6 = 0x1::vector::empty<u8>();
        let v7 = 0x1::vector::empty<u8>();
        let v8 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v8));
        let v9 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v9));
        let v10 = &mut v5;
        0x1::vector::push_back<u8>(&mut v7, blackjack_draw(v10));
        let v11 = SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
            id                 : 0x2::object::new(arg5),
            house_id           : 0x2::object::uid_to_inner(&arg0.id),
            player             : v4,
            stake              : 0x2::coin::into_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg3),
            wager              : v0,
            reserve            : v2,
            player_cards       : v6,
            dealer_cards       : v7,
            status             : 0,
            action_deadline_ms : 0x2::clock::timestamp_ms(arg4) + 300000,
        };
        let v12 = BlackjackOpenedEvent{
            session_id     : 0x2::object::uid_to_inner(&v11.id),
            player         : v4,
            stake          : v0,
            player_total   : blackjack_hand_total(&v6),
            dealer_up_card : *0x1::vector::borrow<u8>(&v11.dealer_cards, 0),
        };
        0x2::event::emit<BlackjackOpenedEvent>(v12);
        0x2::transfer::share_object<SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v11);
    }

    entry fun open_sui_blackjack_shared(arg0: &mut House, arg1: &RevenueConfig, arg2: &0x2::random::Random, arg3: 0x2::coin::Coin<0x2::sui::SUI>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.paused, 2);
        assert!(arg1.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg1.fee_bps == 250, 7);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg3);
        assert!(v0 >= arg0.min_bet && v0 <= arg0.max_bet, 1);
        let v1 = v0 * arg1.fee_bps / 10000;
        assert!(v1 > 0, 1);
        let v2 = v0 * 230 / 100 + v1;
        assert!(house_has_reserve_room(0x2::balance::value<0x2::sui::SUI>(&arg0.vault), locked_reserve(&arg0.id), v2), 4);
        let v3 = &mut arg0.id;
        add_locked_reserve(v3, v2);
        let v4 = 0x2::tx_context::sender(arg5);
        let v5 = 0x2::random::new_generator(arg2, arg5);
        let v6 = 0x1::vector::empty<u8>();
        let v7 = 0x1::vector::empty<u8>();
        let v8 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v8));
        let v9 = &mut v5;
        0x1::vector::push_back<u8>(&mut v6, blackjack_draw(v9));
        let v10 = &mut v5;
        0x1::vector::push_back<u8>(&mut v7, blackjack_draw(v10));
        let v11 = SharedBlackjackSession<0x2::sui::SUI>{
            id                 : 0x2::object::new(arg5),
            house_id           : 0x2::object::uid_to_inner(&arg0.id),
            player             : v4,
            stake              : 0x2::coin::into_balance<0x2::sui::SUI>(arg3),
            wager              : v0,
            reserve            : v2,
            player_cards       : v6,
            dealer_cards       : v7,
            status             : 0,
            action_deadline_ms : 0x2::clock::timestamp_ms(arg4) + 300000,
        };
        let v12 = BlackjackOpenedEvent{
            session_id     : 0x2::object::uid_to_inner(&v11.id),
            player         : v4,
            stake          : v0,
            player_total   : blackjack_hand_total(&v6),
            dealer_up_card : *0x1::vector::borrow<u8>(&v11.dealer_cards, 0),
        };
        0x2::event::emit<BlackjackOpenedEvent>(v12);
        0x2::transfer::share_object<SharedBlackjackSession<0x2::sui::SUI>>(v11);
    }

    entry fun play(arg0: &mut House, arg1: &0x2::random::Random, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun play_jason_round_claimable(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg6: &0x2::random::Random, arg7: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun play_jason_with_revenue(arg0: &mut JasonHouse, arg1: &RevenueConfig, arg2: &0x2::random::Random, arg3: u8, arg4: u8, arg5: bool, arg6: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg7: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun play_sui_round_claimable(arg0: &mut House, arg1: &RevenueConfig, arg2: u8, arg3: u8, arg4: bool, arg5: 0x2::coin::Coin<0x2::sui::SUI>, arg6: &0x2::random::Random, arg7: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun play_with_revenue(arg0: &mut House, arg1: &RevenueConfig, arg2: &0x2::random::Random, arg3: u8, arg4: u8, arg5: bool, arg6: 0x2::coin::Coin<0x2::sui::SUI>, arg7: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    fun plinko_max_payout_bps(arg0: u8) : u64 {
        if (arg0 == 0) {
            270
        } else {
            500
        }
    }

    fun plinko_payout(arg0: u8, arg1: u8) : u64 {
        if (arg0 == 0) {
            if (arg1 == 0 || arg1 == 8) {
                270
            } else if (arg1 == 1 || arg1 == 7) {
                135
            } else if (arg1 == 2 || arg1 == 6) {
                110
            } else if (arg1 == 3 || arg1 == 5) {
                90
            } else {
                70
            }
        } else if (arg0 == 1) {
            if (arg1 == 0 || arg1 == 8) {
                500
            } else if (arg1 == 1 || arg1 == 7) {
                290
            } else if (arg1 == 2 || arg1 == 6) {
                155
            } else if (arg1 == 3 || arg1 == 5) {
                78
            } else {
                10
            }
        } else if (arg1 == 0 || arg1 == 8) {
            500
        } else if (arg1 == 1 || arg1 == 7) {
            410
        } else if (arg1 == 2 || arg1 == 6) {
            205
        } else if (arg1 == 3 || arg1 == 5) {
            45
        } else {
            0
        }
    }

    entry fun refund_expired_jason_bingo_round(arg0: &mut JasonBingoRound, arg1: &mut JasonHouse, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 13);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = JasonBingoDeadlineKey{marker: true};
        assert!(0x2::dynamic_field::exists_<JasonBingoDeadlineKey>(&arg0.id, v0), 13);
        assert!(0x2::clock::timestamp_ms(arg2) > 0x2::dynamic_field::remove<JasonBingoDeadlineKey, u64>(&mut arg0.id, v0), 13);
        let v1 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(locked_reserve(&arg1.id) >= arg0.reserve_amount, 4);
        let v2 = &mut arg1.id;
        release_locked_reserve(v2, arg0.reserve_amount);
        let v3 = &mut arg1.id;
        remove_jason_bingo_pending_round(v3, v1);
        arg0.phase = 2;
        let v4 = 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(v4, arg3), arg0.player);
        let v5 = JasonBingoRoundRefundedEvent{
            round_id : v1,
            player   : arg0.player,
            amount   : 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&v4),
        };
        0x2::event::emit<JasonBingoRoundRefundedEvent>(v5);
    }

    fun refund_v2_lobby(arg0: &mut JasonBlackjackTableV2, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0;
        while (v0 < 6) {
            let v1 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0);
            if (v1.occupied) {
                0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut v1.stake), arg1), v1.player);
                v1.occupied = false;
                v1.ready = false;
                v1.player = @0x0;
                v1.wager = 0;
                v1.status = 1;
            };
            v0 = v0 + 1;
        };
    }

    fun release_locked_reserve(arg0: &mut 0x2::object::UID, arg1: u64) {
        let v0 = LockedReserveKey{marker: true};
        let v1 = locked_reserve(arg0);
        assert!(arg1 <= v1, 4);
        let v2 = v1 - arg1;
        if (v2 == 0) {
            if (0x2::dynamic_field::exists_<LockedReserveKey>(arg0, v0)) {
                0x2::dynamic_field::remove<LockedReserveKey, u64>(arg0, v0);
            };
        } else {
            *0x2::dynamic_field::borrow_mut<LockedReserveKey, u64>(arg0, v0) = v2;
        };
    }

    entry fun rematch_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 2, 8);
        assert!(0x2::tx_context::sender(arg2) == arg0.host, 9);
        let v0 = 0;
        while (v0 < 6) {
            let v1 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0);
            v1.occupied = false;
            v1.ready = false;
            v1.player = @0x0;
            v1.wager = 0;
            v1.player_cards = 0x1::vector::empty<u8>();
            v1.status = 1;
            v1.result = 0;
            v1.payout = 0;
            v1.fee = 0;
            v1.action_seq = 0;
            v1.timed_out = false;
            v0 = v0 + 1;
        };
        arg0.dealer_cards = 0x1::vector::empty<u8>();
        arg0.dealer_resolved = false;
        arg0.phase = 0;
        arg0.turn_seat = 255;
        arg0.turn_deadline_ms = 0;
        arg0.lobby_deadline_ms = 0x2::clock::timestamp_ms(arg1) + 300000;
        arg0.action_seq = arg0.action_seq + 1;
        let v2 = JasonBlackjackTableV2RematchEvent{
            table_id       : 0x2::object::uid_to_inner(&arg0.id),
            schema_version : arg0.schema_version,
            round          : arg0.round,
            action_seq     : arg0.action_seq,
        };
        0x2::event::emit<JasonBlackjackTableV2RematchEvent>(v2);
    }

    fun remove_jason_bingo_pending_round(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID) {
        let v0 = JasonBingoPendingRoundsKey{marker: true};
        assert!(0x2::dynamic_field::exists_<JasonBingoPendingRoundsKey>(arg0, v0), 13);
        let v1 = 0x2::dynamic_field::borrow_mut<JasonBingoPendingRoundsKey, vector<0x2::object::ID>>(arg0, v0);
        let v2 = 0;
        let v3 = false;
        while (v2 < 0x1::vector::length<0x2::object::ID>(v1) && !v3) {
            if (*0x1::vector::borrow<0x2::object::ID>(v1, v2) == arg1) {
                0x1::vector::swap_remove<0x2::object::ID>(v1, v2);
                v3 = true;
                continue
            };
            v2 = v2 + 1;
        };
        assert!(v3, 13);
        if (0x1::vector::length<0x2::object::ID>(v1) == 0) {
            0x2::dynamic_field::remove<JasonBingoPendingRoundsKey, vector<0x2::object::ID>>(arg0, v0);
        };
    }

    fun require_activation_reserve(arg0: &0x2::object::UID, arg1: u64, arg2: u64, arg3: u64) {
        assert!(house_has_reserve_room(arg1, locked_reserve(arg0), arg2 * arg3 / 100 + arg2 * 250 / 10000), 4);
    }

    public(friend) fun reserve_jason_slot(arg0: &mut JasonHouse, arg1: u64, arg2: u64) : 0x2::object::ID {
        assert!(!arg0.paused, 2);
        assert!(!legacy_owned_commits_disabled(&arg0.id), 2);
        let v0 = if (arg1 >= arg0.min_bet) {
            if (arg1 <= arg0.max_bet) {
                arg1 <= 2500000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        let v1 = arg1 * 250 / 10000;
        assert!(v1 > 0, 1);
        assert!(arg2 == arg1 * 2500 / 100 + v1, 1);
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), arg2), 4);
        let v2 = &mut arg0.id;
        add_locked_reserve(v2, arg2);
        0x2::object::uid_to_inner(&arg0.id)
    }

    public(friend) fun reserve_sui_slot(arg0: &mut House, arg1: u64, arg2: u64) : 0x2::object::ID {
        assert!(!arg0.paused, 2);
        assert!(!legacy_owned_commits_disabled(&arg0.id), 2);
        let v0 = if (arg1 >= arg0.min_bet) {
            if (arg1 <= arg0.max_bet) {
                arg1 <= 100000000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        let v1 = arg1 * 250 / 10000;
        assert!(v1 > 0, 1);
        assert!(arg2 == arg1 * 2500 / 100 + v1, 1);
        assert!(house_has_reserve_room(0x2::balance::value<0x2::sui::SUI>(&arg0.vault), locked_reserve(&arg0.id), arg2), 4);
        let v2 = &mut arg0.id;
        add_locked_reserve(v2, arg2);
        0x2::object::uid_to_inner(&arg0.id)
    }

    fun resolve_baccarat(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 9);
        let v1 = 0x2::random::generate_u8_in_range(arg0, 0, 9);
        let v2 = if (v0 > v1) {
            0
        } else if (v1 > v0) {
            1
        } else {
            2
        };
        let v3 = v2 == arg1 || v2 == 2;
        let v4 = if (v2 == 2) {
            100
        } else if (v3) {
            if (arg1 == 1) {
                188
            } else {
                188
            }
        } else {
            0
        };
        ((v2 as u64), v3, v4)
    }

    fun resolve_blackjack(arg0: &mut 0x2::random::RandomGenerator) : (u64, bool, u64) {
        let v0 = blackjack_total(0x2::random::generate_u8_in_range(arg0, 1, 13), 0x2::random::generate_u8_in_range(arg0, 1, 13));
        let v1 = blackjack_total(0x2::random::generate_u8_in_range(arg0, 1, 13), 0x2::random::generate_u8_in_range(arg0, 1, 13));
        let v2 = v0 == v1 && v0 <= 21;
        let v3 = if (v0 <= 21) {
            if (!v2) {
                v0 > v1 || v1 > 21
            } else {
                false
            }
        } else {
            false
        };
        let v4 = if (v2) {
            100
        } else if (v3) {
            if (v0 == 21) {
                230
            } else {
                185
            }
        } else {
            0
        };
        let v5 = v3 || v2;
        (v0 * 100 + v1, v5, v4)
    }

    fun resolve_coinflip(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 1);
        let v1 = v0 == arg1;
        let v2 = if (v1) {
            190
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_craps(arg0: &mut 0x2::random::RandomGenerator) : (u64, bool, u64) {
        let v0 = roll_craps_dice(arg0);
        if (v0 == 7 || v0 == 11) {
            ((v0 as u64) * 100 + (v0 as u64), true, 189)
        } else {
            let v4 = if (v0 == 2) {
                true
            } else if (v0 == 3) {
                true
            } else {
                v0 == 12
            };
            let (v5, v6, v7) = if (v4) {
                (0, (v0 as u64) * 100 + (v0 as u64), false)
            } else {
                let v8 = 0;
                let v9 = 0;
                loop {
                    let v10 = if (v9 < 32) {
                        if (v8 != v0) {
                            v8 != 7
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v10) {
                        v8 = roll_craps_dice(arg0);
                        v9 = v9 + 1;
                    } else {
                        break
                    };
                };
                let v11 = v8 == v0;
                let v12 = if (v11) {
                    v0
                } else {
                    7
                };
                let v13 = if (v11) {
                    189
                } else {
                    0
                };
                (v13, (v0 as u64) * 100 + (v12 as u64), v11)
            };
            (v6, v7, v5)
        }
    }

    fun resolve_crash(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 1, 100);
        let v1 = v0 <= 100 / arg1;
        let v2 = if (v1) {
            (arg1 as u64) * 95
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_darts(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 3);
        let v1 = v0 == arg1;
        let v2 = if (v1) {
            380
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_duck_race(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 3);
        let v1 = v0 == arg1;
        let v2 = if (v1) {
            380
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_hilo(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 1, 13);
        let v1 = arg1 == 0 && v0 <= 6 || v0 >= 8;
        let v2 = if (v1) {
            196
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_keno(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 9);
        let v1 = v0 == arg1;
        let v2 = if (v1) {
            950
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_limbo(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 1, 100);
        let v1 = v0 <= arg1;
        let v2 = if (v1) {
            9500 / (arg1 as u64)
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_mines(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 99);
        let v1 = ((arg1 as u64) + (v0 as u64)) % 100 >= 25;
        let v2 = if (v1) {
            126
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_plinko(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 8) {
            v0 = v0 + 0x2::random::generate_u8_in_range(arg0, 0, 1);
            v1 = v1 + 1;
        };
        let v2 = plinko_payout(arg1, v0);
        ((arg1 as u64) * 10 + (v0 as u64), v2 > 0, v2)
    }

    fun resolve_range(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 99);
        let v1 = 50 - arg1 / 2;
        let v2 = v0 >= v1 && v0 <= v1 + arg1 - 1;
        let v3 = if (v2) {
            9500 / (arg1 as u64)
        } else {
            0
        };
        ((v0 as u64), v2, v3)
    }

    fun resolve_rank_duel(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 1, 13);
        let v1 = 0x2::random::generate_u8_in_range(arg0, 1, 13);
        let v2 = v0 == v1;
        let v3 = if (v0 == 1) {
            14
        } else {
            v0
        };
        let v4 = if (v1 == 1) {
            14
        } else {
            v1
        };
        let v5 = v3 > v4;
        let v6 = if (v2) {
            true
        } else if (arg1 == 0 && v5) {
            true
        } else {
            arg1 == 1 && !v5
        };
        let v7 = if (v2) {
            100
        } else if (v6) {
            189
        } else {
            0
        };
        ((v0 as u64) * 100 + (v1 as u64), v6, v7)
    }

    fun resolve_round(arg0: &mut 0x2::random::RandomGenerator, arg1: u8, arg2: u8, arg3: bool) : (u64, bool, u64) {
        assert!(arg1 <= 23 && arg1 != 19, 0);
        if (arg1 == 0) {
            let v3 = 0x2::random::generate_u8_in_range(arg0, 0, 9);
            let v4 = 0x2::random::generate_u8_in_range(arg0, 0, 9);
            let v5 = 0x2::random::generate_u8_in_range(arg0, 0, 9);
            let v6 = jackpot_payout(v3, v4, v5);
            ((v3 as u64) * 100 + (v4 as u64) * 10 + (v5 as u64), v6 > 0, v6)
        } else if (arg1 == 1) {
            let v7 = 0x2::random::generate_u8_in_range(arg0, 0, 11);
            let v8 = wheel_payout(v7);
            ((v7 as u64), v8 > 0, v8)
        } else if (arg1 == 2) {
            let v9 = 0x2::random::generate_u8_in_range(arg0, 1, 100);
            let v10 = arg3 && v9 > arg2 || v9 <= arg2;
            ((v9 as u64), v10, dice_payout(arg2, arg3))
        } else if (arg1 == 3) {
            resolve_blackjack(arg0)
        } else if (arg1 == 4) {
            resolve_plinko(arg0, arg2)
        } else if (arg1 == 5) {
            resolve_coinflip(arg0, arg2)
        } else if (arg1 == 6) {
            resolve_rps(arg0, arg2)
        } else if (arg1 == 7) {
            resolve_limbo(arg0, arg2)
        } else if (arg1 == 8) {
            resolve_mines(arg0, arg2)
        } else if (arg1 == 9) {
            resolve_keno(arg0, arg2)
        } else if (arg1 == 10) {
            resolve_hilo(arg0, arg2)
        } else if (arg1 == 11) {
            resolve_range(arg0, arg2)
        } else if (arg1 == 12) {
            resolve_tower(arg0, arg2)
        } else if (arg1 == 13) {
            resolve_baccarat(arg0, arg2)
        } else if (arg1 == 14) {
            resolve_crash(arg0, arg2)
        } else if (arg1 == 15) {
            resolve_sic_bo(arg0, arg2)
        } else if (arg1 == 16) {
            resolve_craps(arg0)
        } else if (arg1 == 17) {
            resolve_rank_duel(arg0, arg2)
        } else if (arg1 == 18) {
            resolve_rank_duel(arg0, arg2)
        } else if (arg1 == 20) {
            resolve_darts(arg0, arg2)
        } else {
            let (v11, v12, v13) = if (arg1 == 21) {
                let (v14, v15, v16) = resolve_three_doors(arg0, arg2);
                (v15, v16, v14)
            } else {
                let (v17, v18, v19) = if (arg1 == 22) {
                    resolve_teddy_picker(arg0)
                } else {
                    assert!(arg1 == 23, 0);
                    resolve_duck_race(arg0, arg2)
                };
                (v18, v19, v17)
            };
            (v13, v11, v12)
        }
    }

    fun resolve_rps(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 2);
        let v1 = v0 == arg1 || v0 == (arg1 + 2) % 3;
        let v2 = if (v0 == arg1) {
            100
        } else if (v1) {
            185
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_sic_bo(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 1, 6);
        let v1 = 0x2::random::generate_u8_in_range(arg0, 1, 6);
        let v2 = 0x2::random::generate_u8_in_range(arg0, 1, 6);
        let v3 = sic_bo_wins(v0, v1, v2, arg1);
        let v4 = if (v3) {
            190
        } else {
            0
        };
        (encode_sic_bo_outcome(v0, v1, v2), v3, v4)
    }

    fun resolve_teddy_picker(arg0: &mut 0x2::random::RandomGenerator) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 99);
        let v1 = teddy_picker_payout(v0);
        ((v0 as u64), v1 > 0, v1)
    }

    fun resolve_three_doors(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 2);
        let v1 = v0 == arg1;
        let v2 = if (v1) {
            285
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    fun resolve_tower(arg0: &mut 0x2::random::RandomGenerator, arg1: u8) : (u64, bool, u64) {
        let v0 = 0x2::random::generate_u8_in_range(arg0, 0, 2);
        let v1 = v0 == arg1;
        let v2 = if (v1) {
            285
        } else {
            0
        };
        ((v0 as u64), v1, v2)
    }

    entry fun reveal_jason_round(arg0: RoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun reveal_jason_round_safe(arg0: RoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.reveal_deadline_ms, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        settle_jason_commitment(arg0, arg1, arg2, arg3, arg5);
    }

    entry fun reveal_jason_round_shared(arg0: &mut SharedRoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.settled, 1);
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.reveal_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = arg0.player;
        let v1 = arg0.wager;
        let v2 = arg0.game;
        let v3 = arg0.max_payout_bps;
        let v4 = arg0.reserve;
        arg0.settled = true;
        let v5 = 0x2::random::new_generator(arg3, arg5);
        let v6 = &mut v5;
        let (v7, v8, v9) = resolve_round(v6, v2, arg0.target, arg0.above);
        let v10 = if (v9 > v3) {
            v3
        } else {
            v9
        };
        let v11 = if (v8) {
            v1 * v10 / 100
        } else {
            0
        };
        let v12 = v1 * arg2.fee_bps / 10000;
        assert!(v11 <= v4 && v12 <= v4 - v11, 4);
        assert!(v4 <= locked_reserve(&arg1.id), 4);
        let v13 = &mut arg1.id;
        release_locked_reserve(v13, v4);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake));
        let v14 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        assert!(v11 <= v14 && v12 <= v14 - v11, 4);
        arg1.round = arg1.round + 1;
        if (v11 > 0) {
            let v15 = 0x2::object::new(arg5);
            let v16 = RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                id     : v15,
                player : v0,
                amount : v11,
                payout : 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v11),
            };
            0x2::transfer::transfer<RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v16, v0);
            let v17 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v15),
                player    : v0,
                amount    : v11,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v17);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v12), arg5), arg2.recipient);
        let v18 = PlayEvent{
            player  : v0,
            game    : v2,
            outcome : v7,
            stake   : v1,
            payout  : v11,
            won     : v8,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v18);
        let v19 = RevenueEvent{
            player    : v0,
            recipient : arg2.recipient,
            game      : v2,
            stake     : v1,
            fee       : v12,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v19);
        let v20 = RoundRevealedEvent{
            commitment_id : 0x2::object::uid_to_inner(&arg0.id),
            player        : v0,
            game          : v2,
            outcome       : v7,
            stake         : v1,
            payout        : v11,
            won           : v8,
            round         : arg1.round,
        };
        0x2::event::emit<RoundRevealedEvent>(v20);
    }

    entry fun reveal_sui_round(arg0: RoundCommitment<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun reveal_sui_round_safe(arg0: RoundCommitment<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.reveal_deadline_ms, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        settle_sui_commitment(arg0, arg1, arg2, arg3, arg5);
    }

    entry fun reveal_sui_round_shared(arg0: &mut SharedRoundCommitment<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(!arg0.settled, 1);
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.reveal_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = arg0.player;
        let v1 = arg0.wager;
        let v2 = arg0.game;
        let v3 = arg0.max_payout_bps;
        let v4 = arg0.reserve;
        arg0.settled = true;
        let v5 = 0x2::random::new_generator(arg3, arg5);
        let v6 = &mut v5;
        let (v7, v8, v9) = resolve_round(v6, v2, arg0.target, arg0.above);
        let v10 = if (v9 > v3) {
            v3
        } else {
            v9
        };
        let v11 = if (v8) {
            v1 * v10 / 100
        } else {
            0
        };
        let v12 = v1 * arg2.fee_bps / 10000;
        assert!(v11 <= v4 && v12 <= v4 - v11, 4);
        assert!(v4 <= locked_reserve(&arg1.id), 4);
        let v13 = &mut arg1.id;
        release_locked_reserve(v13, v4);
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.stake));
        let v14 = 0x2::balance::value<0x2::sui::SUI>(&arg1.vault);
        assert!(v11 <= v14 && v12 <= v14 - v11, 4);
        arg1.round = arg1.round + 1;
        if (v11 > 0) {
            let v15 = 0x2::object::new(arg5);
            let v16 = RoundPayout<0x2::sui::SUI>{
                id     : v15,
                player : v0,
                amount : v11,
                payout : 0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v11),
            };
            0x2::transfer::transfer<RoundPayout<0x2::sui::SUI>>(v16, v0);
            let v17 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v15),
                player    : v0,
                amount    : v11,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v17);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v12), arg5), arg2.recipient);
        let v18 = PlayEvent{
            player  : v0,
            game    : v2,
            outcome : v7,
            stake   : v1,
            payout  : v11,
            won     : v8,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v18);
        let v19 = RevenueEvent{
            player    : v0,
            recipient : arg2.recipient,
            game      : v2,
            stake     : v1,
            fee       : v12,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v19);
        let v20 = RoundRevealedEvent{
            commitment_id : 0x2::object::uid_to_inner(&arg0.id),
            player        : v0,
            game          : v2,
            outcome       : v7,
            stake         : v1,
            payout        : v11,
            won           : v8,
            round         : arg1.round,
        };
        0x2::event::emit<RoundRevealedEvent>(v20);
    }

    fun revenue_fee_for_test(arg0: u64) : u64 {
        arg0 * 250 / 10000
    }

    fun roll_craps_dice(arg0: &mut 0x2::random::RandomGenerator) : u8 {
        0x2::random::generate_u8_in_range(arg0, 1, 6) + 0x2::random::generate_u8_in_range(arg0, 1, 6)
    }

    fun score_jason_bingo_cards(arg0: &vector<u8>, arg1: &vector<u8>, arg2: u64) : (vector<u8>, vector<u8>, u64) {
        assert!(0x1::vector::length<u8>(arg0) == arg2 * 100 && 0x1::vector::length<u8>(arg1) == 20, 13);
        let v0 = 0x1::vector::empty<bool>();
        let v1 = 0;
        while (v1 <= 200) {
            0x1::vector::push_back<bool>(&mut v0, false);
            v1 = v1 + 1;
        };
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(arg1)) {
            let v3 = *0x1::vector::borrow<u8>(arg1, v2);
            assert!(v3 > 0 && (v3 as u64) <= 200, 13);
            *0x1::vector::borrow_mut<bool>(&mut v0, (v3 as u64)) = true;
            v2 = v2 + 1;
        };
        let v4 = 0x1::vector::empty<u8>();
        let v5 = 0x1::vector::empty<u8>();
        let v6 = 0;
        let v7 = 0;
        while (v7 < arg2) {
            let v8 = 0;
            let v9 = 0;
            while (v9 < 100) {
                let v10 = *0x1::vector::borrow<u8>(arg0, v7 * 100 + v9);
                assert!(v10 > 0 && (v10 as u64) <= 200, 13);
                if (*0x1::vector::borrow<bool>(&v0, (v10 as u64))) {
                    v8 = v8 + 1;
                };
                v9 = v9 + 1;
            };
            let v11 = v8 >= 10;
            0x1::vector::push_back<u8>(&mut v4, (v8 as u8));
            let v12 = if (v11) {
                1
            } else {
                0
            };
            0x1::vector::push_back<u8>(&mut v5, v12);
            if (v11) {
                v6 = v6 + 1;
            };
            v7 = v7 + 1;
        };
        (v4, v5, v6)
    }

    entry fun set_jason_bingo_enabled(arg0: &mut JasonHouse, arg1: bool, arg2: &AdminCap) {
        if (arg1) {
            assert!(jason_bingo_keeper_address(&arg0.id) != @0x0, 14);
            let v0 = if (100000000 >= arg0.min_bet) {
                if (100000000 <= arg0.max_bet) {
                    arg0.max_payout_bps >= 160
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v0, 5);
            assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), locked_reserve(&arg0.id), 100000000 * 160 / 100 + 100000000 * 250 / 10000), 4);
        };
        let v1 = &mut arg0.id;
        set_jason_bingo_enabled_state(v1, arg1);
        let v2 = JasonBingoReleaseChangedEvent{
            house_id : 0x2::object::uid_to_inner(&arg0.id),
            enabled  : arg1,
        };
        0x2::event::emit<JasonBingoReleaseChangedEvent>(v2);
    }

    fun set_jason_bingo_enabled_state(arg0: &mut 0x2::object::UID, arg1: bool) {
        let v0 = JasonBingoEnabledKey{marker: true};
        if (0x2::dynamic_field::exists_<JasonBingoEnabledKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<JasonBingoEnabledKey, bool>(arg0, v0) = arg1;
        } else {
            0x2::dynamic_field::add<JasonBingoEnabledKey, bool>(arg0, v0, arg1);
        };
    }

    entry fun set_jason_bingo_keeper(arg0: &mut JasonHouse, arg1: address, arg2: &AdminCap, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 14);
        let v0 = &mut arg0.id;
        set_jason_bingo_keeper_address(v0, arg1);
        let v1 = JasonBingoKeeperChangedEvent{
            house_id : 0x2::object::uid_to_inner(&arg0.id),
            keeper   : arg1,
        };
        0x2::event::emit<JasonBingoKeeperChangedEvent>(v1);
        let v2 = JasonBingoKeeperCap{
            id       : 0x2::object::new(arg3),
            house_id : 0x2::object::uid_to_inner(&arg0.id),
            keeper   : arg1,
        };
        0x2::transfer::transfer<JasonBingoKeeperCap>(v2, arg1);
    }

    fun set_jason_bingo_keeper_address(arg0: &mut 0x2::object::UID, arg1: address) {
        let v0 = JasonBingoKeeperKey{marker: true};
        if (0x2::dynamic_field::exists_<JasonBingoKeeperKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<JasonBingoKeeperKey, address>(arg0, v0) = arg1;
        } else {
            0x2::dynamic_field::add<JasonBingoKeeperKey, address>(arg0, v0, arg1);
        };
    }

    entry fun set_jason_blackjack_table_v2_ready(arg0: &mut JasonBlackjackTableV2, arg1: bool, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 0, 8);
        let v1 = 0;
        let v2 = false;
        while (v1 < 6) {
            let v3 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v1);
            if (v3.occupied && v3.player == v0) {
                v2 = true;
            };
            v1 = v1 + 1;
        };
        assert!(v2, 10);
        v1 = 0;
        while (v1 < 6) {
            let v4 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v1);
            if (v4.occupied && v4.player == v0) {
                0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v1).ready = arg1;
                arg0.action_seq = arg0.action_seq + 1;
                let v5 = JasonBlackjackTableV2ReadyEvent{
                    table_id       : 0x2::object::uid_to_inner(&arg0.id),
                    schema_version : arg0.schema_version,
                    round          : arg0.round,
                    action_seq     : arg0.action_seq,
                    seat           : (v1 as u8),
                    player         : v0,
                    ready          : arg1,
                };
                0x2::event::emit<JasonBlackjackTableV2ReadyEvent>(v5);
                return
            };
            v1 = v1 + 1;
        };
    }

    entry fun set_jason_legacy_owned_commits_enabled(arg0: &mut JasonHouse, arg1: bool, arg2: &AdminCap) {
        let v0 = &mut arg0.id;
        set_legacy_owned_commits_disabled_state(v0, !arg1);
        let v1 = LegacyOwnedCommitsChangedEvent{
            house_id : 0x2::object::uid_to_inner(&arg0.id),
            asset    : 1,
            enabled  : arg1,
        };
        0x2::event::emit<LegacyOwnedCommitsChangedEvent>(v1);
    }

    entry fun set_jason_limits(arg0: &mut JasonHouse, arg1: u64, arg2: u64, arg3: u64, arg4: &AdminCap) {
        let v0 = if (arg1 >= 1000000) {
            if (arg2 >= arg1) {
                if (arg2 <= 1000000000000) {
                    if (arg3 > 0) {
                        arg3 <= 2500
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        if (!arg0.paused) {
            require_activation_reserve(&arg0.id, 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), arg2, arg3);
        };
        arg0.min_bet = arg1;
        arg0.max_bet = arg2;
        arg0.max_payout_bps = arg3;
        let v1 = JasonLimitChangeEvent{
            old_min_bet        : arg0.min_bet,
            old_max_bet        : arg0.max_bet,
            old_max_payout_bps : arg0.max_payout_bps,
            new_min_bet        : arg1,
            new_max_bet        : arg2,
            new_max_payout_bps : arg3,
        };
        0x2::event::emit<JasonLimitChangeEvent>(v1);
    }

    entry fun set_jason_paused(arg0: &mut JasonHouse, arg1: bool, arg2: &AdminCap) {
        if (!arg1) {
            require_activation_reserve(&arg0.id, 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault), arg0.max_bet, arg0.max_payout_bps);
        };
        let v0 = arg0.paused;
        arg0.paused = arg1;
        if (v0 != arg1) {
            let v1 = JasonPauseChangeEvent{
                old_paused : v0,
                new_paused : arg1,
            };
            0x2::event::emit<JasonPauseChangeEvent>(v1);
        };
    }

    fun set_legacy_owned_commits_disabled_state(arg0: &mut 0x2::object::UID, arg1: bool) {
        let v0 = LegacyOwnedCommitsDisabledKey{marker: true};
        if (0x2::dynamic_field::exists_<LegacyOwnedCommitsDisabledKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow_mut<LegacyOwnedCommitsDisabledKey, bool>(arg0, v0) = arg1;
        } else {
            0x2::dynamic_field::add<LegacyOwnedCommitsDisabledKey, bool>(arg0, v0, arg1);
        };
    }

    entry fun set_limits(arg0: &mut House, arg1: u64, arg2: u64, arg3: u64, arg4: &AdminCap) {
        let v0 = if (arg1 >= 1000000) {
            if (arg2 >= arg1) {
                if (arg2 <= 100000000000) {
                    if (arg3 > 0) {
                        arg3 <= 2500
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 5);
        if (!arg0.paused) {
            require_activation_reserve(&arg0.id, 0x2::balance::value<0x2::sui::SUI>(&arg0.vault), arg2, arg3);
        };
        arg0.min_bet = arg1;
        arg0.max_bet = arg2;
        arg0.max_payout_bps = arg3;
        let v1 = LimitChangeEvent{
            old_min_bet        : arg0.min_bet,
            old_max_bet        : arg0.max_bet,
            old_max_payout_bps : arg0.max_payout_bps,
            new_min_bet        : arg1,
            new_max_bet        : arg2,
            new_max_payout_bps : arg3,
        };
        0x2::event::emit<LimitChangeEvent>(v1);
    }

    entry fun set_paused(arg0: &mut House, arg1: bool, arg2: &AdminCap) {
        if (!arg1) {
            require_activation_reserve(&arg0.id, 0x2::balance::value<0x2::sui::SUI>(&arg0.vault), arg0.max_bet, arg0.max_payout_bps);
        };
        let v0 = arg0.paused;
        arg0.paused = arg1;
        if (v0 != arg1) {
            let v1 = PauseChangeEvent{
                old_paused : v0,
                new_paused : arg1,
            };
            0x2::event::emit<PauseChangeEvent>(v1);
        };
    }

    entry fun set_sui_legacy_owned_commits_enabled(arg0: &mut House, arg1: bool, arg2: &AdminCap) {
        let v0 = &mut arg0.id;
        set_legacy_owned_commits_disabled_state(v0, !arg1);
        let v1 = LegacyOwnedCommitsChangedEvent{
            house_id : 0x2::object::uid_to_inner(&arg0.id),
            asset    : 0,
            enabled  : arg1,
        };
        0x2::event::emit<LegacyOwnedCommitsChangedEvent>(v1);
    }

    fun settle_blackjack_jason(arg0: JasonBlackjackSession, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: u64, arg4: u64, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), blackjack_reserve(arg0.wager));
        let JasonBlackjackSession {
            id           : v4,
            player       : v5,
            stake        : v6,
            wager        : v7,
            player_cards : v8,
            dealer_cards : v9,
            status       : _,
        } = arg0;
        let v11 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v12 = 0x2::object::uid_to_inner(&v11);
        let v13 = v7 * arg2.fee_bps / 10000;
        let v14 = v7 * blackjack_payout_bps(arg5) / 100;
        assert!(v14 <= v2 && v13 <= v2 - v14, 4);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v15 = &mut arg1.id;
            release_locked_reserve(v15, v2);
        };
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v6);
        let v16 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        assert!(v14 <= v16 && v13 <= v16 - v14, 4);
        arg1.round = arg1.round + 1;
        if (v14 > 0) {
            let v17 = 0x2::object::new(arg6);
            let v18 = RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                id     : v17,
                player : v5,
                amount : v14,
                payout : 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v14),
            };
            0x2::transfer::transfer<RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v18, v5);
            let v19 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v17),
                player    : v5,
                amount    : v14,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v19);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v13), arg6), arg2.recipient);
        0x2::object::delete(v11);
        let v20 = BlackjackSettledEvent{
            session_id   : v12,
            player       : v5,
            stake        : v7,
            player_total : arg3,
            dealer_total : arg4,
            result       : arg5,
            payout       : v14,
            fee          : v13,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v20);
        let v21 = BlackjackSettlementCardsEvent{
            session_id   : v12,
            player       : v5,
            player_cards : v8,
            dealer_cards : v9,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v21);
        let v22 = RevenueEvent{
            player    : v5,
            recipient : arg2.recipient,
            game      : 3,
            stake     : v7,
            fee       : v13,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v22);
    }

    fun settle_blackjack_sui(arg0: BlackjackSession, arg1: &mut House, arg2: &RevenueConfig, arg3: u64, arg4: u64, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), blackjack_reserve(arg0.wager));
        let BlackjackSession {
            id           : v4,
            player       : v5,
            stake        : v6,
            wager        : v7,
            player_cards : v8,
            dealer_cards : v9,
            status       : _,
        } = arg0;
        let v11 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v12 = 0x2::object::uid_to_inner(&v11);
        let v13 = v7 * arg2.fee_bps / 10000;
        let v14 = v7 * blackjack_payout_bps(arg5) / 100;
        assert!(v14 <= v2 && v13 <= v2 - v14, 4);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v15 = &mut arg1.id;
            release_locked_reserve(v15, v2);
        };
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, v6);
        let v16 = 0x2::balance::value<0x2::sui::SUI>(&arg1.vault);
        assert!(v14 <= v16 && v13 <= v16 - v14, 4);
        arg1.round = arg1.round + 1;
        if (v14 > 0) {
            let v17 = 0x2::object::new(arg6);
            let v18 = RoundPayout<0x2::sui::SUI>{
                id     : v17,
                player : v5,
                amount : v14,
                payout : 0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v14),
            };
            0x2::transfer::transfer<RoundPayout<0x2::sui::SUI>>(v18, v5);
            let v19 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v17),
                player    : v5,
                amount    : v14,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v19);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v13), arg6), arg2.recipient);
        0x2::object::delete(v11);
        let v20 = BlackjackSettledEvent{
            session_id   : v12,
            player       : v5,
            stake        : v7,
            player_total : arg3,
            dealer_total : arg4,
            result       : arg5,
            payout       : v14,
            fee          : v13,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v20);
        let v21 = BlackjackSettlementCardsEvent{
            session_id   : v12,
            player       : v5,
            player_cards : v8,
            dealer_cards : v9,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v21);
        let v22 = RevenueEvent{
            player    : v5,
            recipient : arg2.recipient,
            game      : 3,
            stake     : v7,
            fee       : v13,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v22);
    }

    entry fun settle_jason_bingo_round(arg0: &mut JasonBingoRound, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &JasonBingoKeeperCap, arg4: &0x2::random::Random, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 13);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = if (arg3.house_id == arg0.house_id) {
            if (arg3.keeper == 0x2::tx_context::sender(arg5)) {
                if (arg3.keeper == jason_bingo_keeper_address(&arg1.id)) {
                    arg3.keeper != arg0.player
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 14);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v1 = 0x2::random::new_generator(arg4, arg5);
        let v2 = &mut v1;
        let v3 = generate_jason_bingo_cards(v2, arg0.card_count);
        let v4 = &mut v1;
        let v5 = generate_jason_bingo_draw(v4);
        let (v6, v7, v8) = score_jason_bingo_cards(&v3, &v5, arg0.card_count);
        let v9 = v8 * 100000000 * 160 / 100;
        let v10 = arg0.stake_amount * 250 / 10000;
        assert!(v10 == arg0.fee_amount, 13);
        assert!(v9 + v10 <= arg0.reserve_amount, 4);
        let v11 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(locked_reserve(&arg1.id) >= arg0.reserve_amount, 4);
        let v12 = &mut arg1.id;
        release_locked_reserve(v12, arg0.reserve_amount);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake));
        assert!(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault) >= v9 + v10, 4);
        if (v10 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v10), arg5), arg2.recipient);
        };
        if (v9 > 0) {
            0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.payout, 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v9));
        };
        arg1.round = arg1.round + 1;
        arg0.card_numbers = v3;
        arg0.draw_numbers = v5;
        arg0.card_hits = v6;
        arg0.winning_cards = v7;
        arg0.payout_amount = v9;
        arg0.fee_amount = v10;
        arg0.house_round = arg1.round;
        arg0.phase = 1;
        let v13 = JasonBingoDeadlineKey{marker: true};
        if (0x2::dynamic_field::exists_<JasonBingoDeadlineKey>(&arg0.id, v13)) {
            0x2::dynamic_field::remove<JasonBingoDeadlineKey, u64>(&mut arg0.id, v13);
        };
        let v14 = &mut arg1.id;
        remove_jason_bingo_pending_round(v14, v11);
        let v15 = PlayEvent{
            player  : arg0.player,
            game    : 19,
            outcome : v8,
            stake   : arg0.stake_amount,
            payout  : v9,
            won     : v8 > 0,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v15);
        let v16 = RevenueEvent{
            player    : arg0.player,
            recipient : arg2.recipient,
            game      : 19,
            stake     : arg0.stake_amount,
            fee       : v10,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v16);
        let v17 = JasonBingoRoundSettledEvent{
            round_id      : v11,
            player        : arg0.player,
            card_count    : arg0.card_count,
            winning_count : v8,
            stake         : arg0.stake_amount,
            payout        : v9,
            fee           : v10,
            round         : arg1.round,
        };
        0x2::event::emit<JasonBingoRoundSettledEvent>(v17);
    }

    fun settle_jason_blackjack_table_seat(arg0: &mut JasonBlackjackTable, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: u64, arg4: u64, arg5: u64, arg6: u8, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::borrow_mut<JasonBlackjackTableSeat>(&mut arg0.seats, arg3);
        let v1 = v0.player;
        let v2 = v0.wager;
        let v3 = v2 * arg2.fee_bps / 10000;
        let v4 = v2 * blackjack_payout_bps(arg6) / 100;
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut v0.stake));
        let v5 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        assert!(v4 <= v5 && v3 <= v5 - v4, 4);
        arg1.round = arg1.round + 1;
        if (v4 > 0) {
            let v6 = 0x2::object::new(arg7);
            let v7 = RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                id     : v6,
                player : v1,
                amount : v4,
                payout : 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v4),
            };
            0x2::transfer::transfer<RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v7, v1);
            let v8 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v6),
                player    : v1,
                amount    : v4,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v8);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v3), arg7), arg2.recipient);
        let v9 = 0x1::vector::borrow_mut<JasonBlackjackTableSeat>(&mut arg0.seats, arg3);
        v9.payout = v4;
        v9.fee = v3;
        v9.status = 1;
        v9.result = arg6;
        let v10 = JasonBlackjackTableSettledEvent{
            table_id     : 0x2::object::uid_to_inner(&arg0.id),
            round        : arg0.round,
            seat         : (arg3 as u8),
            player       : v1,
            stake        : v2,
            player_total : arg4,
            dealer_total : arg5,
            result       : arg6,
            payout       : v4,
            fee          : v3,
        };
        0x2::event::emit<JasonBlackjackTableSettledEvent>(v10);
        let v11 = RevenueEvent{
            player    : v1,
            recipient : arg2.recipient,
            game      : 3,
            stake     : v2,
            fee       : v3,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v11);
    }

    fun settle_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &mut 0x2::random::RandomGenerator, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = blackjack_hand_total(&arg0.dealer_cards);
        while (v0 < 17) {
            0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(arg3));
            v0 = blackjack_hand_total(&arg0.dealer_cards);
        };
        arg0.dealer_resolved = true;
        let v1 = BlackjackTableHouseKey{marker: true};
        if (0x2::dynamic_field::exists_<BlackjackTableHouseKey>(&arg0.id, v1)) {
            assert!(0x2::dynamic_field::remove<BlackjackTableHouseKey, 0x2::object::ID>(&mut arg0.id, v1) == 0x2::object::uid_to_inner(&arg1.id), 12);
        };
        let v2 = BlackjackTableReserveKey{marker: true};
        let v3 = false;
        let v4 = 0;
        if (0x2::dynamic_field::exists_<BlackjackTableReserveKey>(&arg0.id, v2)) {
            let v5 = 0x2::dynamic_field::remove<BlackjackTableReserveKey, u64>(&mut arg0.id, v2);
            assert!(v5 <= locked_reserve(&arg1.id), 4);
            let v6 = &mut arg1.id;
            release_locked_reserve(v6, v5);
            v3 = true;
            v4 = v5;
        };
        let v7 = 0;
        arg1.round = arg1.round + 1;
        let v8 = arg1.round;
        let v9 = 0;
        while (v9 < 6) {
            if (0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v9).occupied) {
                let v10 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v9);
                let v11 = v10.player;
                let v12 = v10.wager;
                let v13 = blackjack_hand_total(&v10.player_cards);
                let v14 = v10.result;
                let v15 = if (v14 == 4 || v13 > 21) {
                    v14
                } else {
                    blackjack_result(&0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v9).player_cards, v13, &arg0.dealer_cards, v0)
                };
                let v16 = if (v15 == 4) {
                    0
                } else {
                    v12 * arg2.fee_bps / 10000
                };
                let v17 = v12 * blackjack_payout_bps(v15) / 100;
                if (v3) {
                    assert!(v17 <= v4 - v7 && v16 <= v4 - v7 - v17, 4);
                    let v18 = v7 + v17;
                    v7 = v18 + v16;
                };
                0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut v10.stake));
                let v19 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
                let v20 = locked_reserve(&arg1.id);
                let v21 = if (v19 >= v20) {
                    if (v17 <= v19 - v20) {
                        v16 <= v19 - v20 - v17
                    } else {
                        false
                    }
                } else {
                    false
                };
                assert!(v21, 4);
                if (v17 > 0) {
                    let v22 = 0x2::object::new(arg4);
                    let v23 = RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                        id     : v22,
                        player : v11,
                        amount : v17,
                        payout : 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v17),
                    };
                    0x2::transfer::transfer<RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v23, v11);
                    let v24 = RoundPayoutCreatedEvent{
                        payout_id : 0x2::object::uid_to_inner(&v22),
                        player    : v11,
                        amount    : v17,
                        round     : v8,
                    };
                    0x2::event::emit<RoundPayoutCreatedEvent>(v24);
                };
                if (v16 > 0) {
                    0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v16), arg4), arg2.recipient);
                };
                let v25 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v9);
                v25.status = 1;
                v25.result = v15;
                v25.payout = v17;
                v25.fee = v16;
                let v26 = JasonBlackjackTableV2SettledEvent{
                    table_id       : 0x2::object::uid_to_inner(&arg0.id),
                    schema_version : arg0.schema_version,
                    round          : arg0.round,
                    action_seq     : arg0.action_seq,
                    seat           : (v9 as u8),
                    player         : v11,
                    stake          : v12,
                    player_total   : v13,
                    dealer_total   : v0,
                    result         : v15,
                    payout         : v17,
                    fee            : v16,
                };
                0x2::event::emit<JasonBlackjackTableV2SettledEvent>(v26);
                if (v16 > 0) {
                    let v27 = RevenueEvent{
                        player    : v11,
                        recipient : arg2.recipient,
                        game      : 3,
                        stake     : v12,
                        fee       : v16,
                        round     : v8,
                    };
                    0x2::event::emit<RevenueEvent>(v27);
                };
            };
            v9 = v9 + 1;
        };
        arg0.phase = 2;
        arg0.turn_seat = 255;
        arg0.turn_deadline_ms = 0;
    }

    fun settle_jason_commitment(arg0: RoundCommitment<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), legacy_round_reserve(arg0.wager, arg0.game, arg0.target, arg0.above, arg0.max_payout_bps));
        let RoundCommitment {
            id                 : v4,
            player             : v5,
            stake              : v6,
            wager              : v7,
            game               : v8,
            target             : v9,
            above              : v10,
            max_payout_bps     : v11,
            reveal_deadline_ms : _,
        } = arg0;
        let v13 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v14 = 0x2::random::new_generator(arg3, arg4);
        let v15 = &mut v14;
        let (v16, v17, v18) = resolve_round(v15, v8, v9, v10);
        let v19 = if (v18 > v11) {
            v11
        } else {
            v18
        };
        let v20 = if (v17) {
            v7 * v19 / 100
        } else {
            0
        };
        let v21 = v7 * arg2.fee_bps / 10000;
        assert!(v20 <= v2 && v21 <= v2 - v20, 4);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v22 = &mut arg1.id;
            release_locked_reserve(v22, v2);
        };
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v6);
        let v23 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        assert!(v20 <= v23 && v21 <= v23 - v20, 4);
        arg1.round = arg1.round + 1;
        if (v20 > 0) {
            let v24 = 0x2::object::new(arg4);
            let v25 = RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                id     : v24,
                player : v5,
                amount : v20,
                payout : 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v20),
            };
            0x2::transfer::transfer<RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v25, v5);
            let v26 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v24),
                player    : v5,
                amount    : v20,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v26);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v21), arg4), arg2.recipient);
        0x2::object::delete(v13);
        let v27 = PlayEvent{
            player  : v5,
            game    : v8,
            outcome : v16,
            stake   : v7,
            payout  : v20,
            won     : v17,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v27);
        let v28 = RevenueEvent{
            player    : v5,
            recipient : arg2.recipient,
            game      : v8,
            stake     : v7,
            fee       : v21,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v28);
        let v29 = RoundRevealedEvent{
            commitment_id : 0x2::object::uid_to_inner(&v13),
            player        : v5,
            game          : v8,
            outcome       : v16,
            stake         : v7,
            payout        : v20,
            won           : v17,
            round         : arg1.round,
        };
        0x2::event::emit<RoundRevealedEvent>(v29);
    }

    public(friend) fun settle_jason_slot(arg0: &mut JasonHouse, arg1: 0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, u64) {
        assert!(arg2 <= locked_reserve(&arg0.id), 4);
        let v0 = &mut arg0.id;
        release_locked_reserve(v0, arg2);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, arg1);
        let v1 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault);
        assert!(arg3 <= arg2 && arg4 <= arg2 - arg3, 4);
        assert!(arg3 <= v1 && arg4 <= v1 - arg3, 4);
        arg0.round = arg0.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, arg4), arg5), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        (0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, arg3), arg0.round)
    }

    fun settle_shared_blackjack_jason(arg0: &mut SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: u64, arg4: u64, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        let v1 = arg0.player;
        let v2 = arg0.wager;
        let v3 = arg0.reserve;
        let v4 = v2 * arg2.fee_bps / 10000;
        let v5 = v2 * blackjack_payout_bps(arg5) / 100;
        assert!(v5 <= v3 && v4 <= v3 - v5, 4);
        assert!(v3 <= locked_reserve(&arg1.id), 4);
        let v6 = &mut arg1.id;
        release_locked_reserve(v6, v3);
        0x2::balance::join<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, 0x2::balance::withdraw_all<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.stake));
        let v7 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault);
        assert!(v5 <= v7 && v4 <= v7 - v5, 4);
        arg0.status = 1;
        arg1.round = arg1.round + 1;
        if (v5 > 0) {
            let v8 = 0x2::object::new(arg6);
            let v9 = RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>{
                id     : v8,
                player : v1,
                amount : v5,
                payout : 0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v5),
            };
            0x2::transfer::transfer<RoundPayout<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(v9, v1);
            let v10 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v8),
                player    : v1,
                amount    : v5,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v10);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg1.vault, v4), arg6), arg2.recipient);
        let v11 = BlackjackSettledEvent{
            session_id   : v0,
            player       : v1,
            stake        : v2,
            player_total : arg3,
            dealer_total : arg4,
            result       : arg5,
            payout       : v5,
            fee          : v4,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v11);
        let v12 = BlackjackSettlementCardsEvent{
            session_id   : v0,
            player       : v1,
            player_cards : arg0.player_cards,
            dealer_cards : arg0.dealer_cards,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v12);
        let v13 = RevenueEvent{
            player    : v1,
            recipient : arg2.recipient,
            game      : 3,
            stake     : v2,
            fee       : v4,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v13);
    }

    fun settle_shared_blackjack_sui(arg0: &mut SharedBlackjackSession<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: u64, arg4: u64, arg5: u8, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::uid_to_inner(&arg0.id);
        let v1 = arg0.player;
        let v2 = arg0.wager;
        let v3 = arg0.reserve;
        let v4 = v2 * arg2.fee_bps / 10000;
        let v5 = v2 * blackjack_payout_bps(arg5) / 100;
        assert!(v5 <= v3 && v4 <= v3 - v5, 4);
        assert!(v3 <= locked_reserve(&arg1.id), 4);
        let v6 = &mut arg1.id;
        release_locked_reserve(v6, v3);
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut arg0.stake));
        let v7 = 0x2::balance::value<0x2::sui::SUI>(&arg1.vault);
        assert!(v5 <= v7 && v4 <= v7 - v5, 4);
        arg0.status = 1;
        arg1.round = arg1.round + 1;
        if (v5 > 0) {
            let v8 = 0x2::object::new(arg6);
            let v9 = RoundPayout<0x2::sui::SUI>{
                id     : v8,
                player : v1,
                amount : v5,
                payout : 0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v5),
            };
            0x2::transfer::transfer<RoundPayout<0x2::sui::SUI>>(v9, v1);
            let v10 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v8),
                player    : v1,
                amount    : v5,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v10);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v4), arg6), arg2.recipient);
        let v11 = BlackjackSettledEvent{
            session_id   : v0,
            player       : v1,
            stake        : v2,
            player_total : arg3,
            dealer_total : arg4,
            result       : arg5,
            payout       : v5,
            fee          : v4,
            round        : arg1.round,
        };
        0x2::event::emit<BlackjackSettledEvent>(v11);
        let v12 = BlackjackSettlementCardsEvent{
            session_id   : v0,
            player       : v1,
            player_cards : arg0.player_cards,
            dealer_cards : arg0.dealer_cards,
        };
        0x2::event::emit<BlackjackSettlementCardsEvent>(v12);
        let v13 = RevenueEvent{
            player    : v1,
            recipient : arg2.recipient,
            game      : 3,
            stake     : v2,
            fee       : v4,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v13);
    }

    fun settle_sui_commitment(arg0: RoundCommitment<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = &mut arg0.id;
        let (v1, v2, v3) = take_wager_metadata(v0, 0x2::object::uid_to_inner(&arg1.id), legacy_round_reserve(arg0.wager, arg0.game, arg0.target, arg0.above, arg0.max_payout_bps));
        let RoundCommitment {
            id                 : v4,
            player             : v5,
            stake              : v6,
            wager              : v7,
            game               : v8,
            target             : v9,
            above              : v10,
            max_payout_bps     : v11,
            reveal_deadline_ms : _,
        } = arg0;
        let v13 = v4;
        assert!(v1 == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v14 = 0x2::random::new_generator(arg3, arg4);
        let v15 = &mut v14;
        let (v16, v17, v18) = resolve_round(v15, v8, v9, v10);
        let v19 = if (v18 > v11) {
            v11
        } else {
            v18
        };
        let v20 = if (v17) {
            v7 * v19 / 100
        } else {
            0
        };
        let v21 = v7 * arg2.fee_bps / 10000;
        assert!(v20 <= v2 && v21 <= v2 - v20, 4);
        if (v3) {
            assert!(v2 <= locked_reserve(&arg1.id), 4);
            let v22 = &mut arg1.id;
            release_locked_reserve(v22, v2);
        };
        0x2::balance::join<0x2::sui::SUI>(&mut arg1.vault, v6);
        let v23 = 0x2::balance::value<0x2::sui::SUI>(&arg1.vault);
        assert!(v20 <= v23 && v21 <= v23 - v20, 4);
        arg1.round = arg1.round + 1;
        if (v20 > 0) {
            let v24 = 0x2::object::new(arg4);
            let v25 = RoundPayout<0x2::sui::SUI>{
                id     : v24,
                player : v5,
                amount : v20,
                payout : 0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v20),
            };
            0x2::transfer::transfer<RoundPayout<0x2::sui::SUI>>(v25, v5);
            let v26 = RoundPayoutCreatedEvent{
                payout_id : 0x2::object::uid_to_inner(&v24),
                player    : v5,
                amount    : v20,
                round     : arg1.round,
            };
            0x2::event::emit<RoundPayoutCreatedEvent>(v26);
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg1.vault, v21), arg4), arg2.recipient);
        0x2::object::delete(v13);
        let v27 = PlayEvent{
            player  : v5,
            game    : v8,
            outcome : v16,
            stake   : v7,
            payout  : v20,
            won     : v17,
            round   : arg1.round,
        };
        0x2::event::emit<PlayEvent>(v27);
        let v28 = RevenueEvent{
            player    : v5,
            recipient : arg2.recipient,
            game      : v8,
            stake     : v7,
            fee       : v21,
            round     : arg1.round,
        };
        0x2::event::emit<RevenueEvent>(v28);
        let v29 = RoundRevealedEvent{
            commitment_id : 0x2::object::uid_to_inner(&v13),
            player        : v5,
            game          : v8,
            outcome       : v16,
            stake         : v7,
            payout        : v20,
            won           : v17,
            round         : arg1.round,
        };
        0x2::event::emit<RoundRevealedEvent>(v29);
    }

    public(friend) fun settle_sui_slot(arg0: &mut House, arg1: 0x2::balance::Balance<0x2::sui::SUI>, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<0x2::sui::SUI>, u64) {
        assert!(arg2 <= locked_reserve(&arg0.id), 4);
        let v0 = &mut arg0.id;
        release_locked_reserve(v0, arg2);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.vault, arg1);
        let v1 = 0x2::balance::value<0x2::sui::SUI>(&arg0.vault);
        assert!(arg3 <= arg2 && arg4 <= arg2 - arg3, 4);
        assert!(arg3 <= v1 && arg4 <= v1 - arg3, 4);
        arg0.round = arg0.round + 1;
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.vault, arg4), arg5), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        (0x2::balance::split<0x2::sui::SUI>(&mut arg0.vault, arg3), arg0.round)
    }

    fun sic_bo_wins(arg0: u8, arg1: u8, arg2: u8, arg3: u8) : bool {
        if (arg0 == arg1 && arg1 == arg2) {
            return false
        };
        let v0 = arg0 + arg1 + arg2;
        arg3 == 0 && v0 >= 4 && v0 <= 10 || v0 >= 11 && v0 <= 17
    }

    entry fun stand_blackjack(arg0: BlackjackSession, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg4), 1);
        assert!(arg0.status == 0, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        assert!(wager_house_id(&arg0.id, 0x2::object::uid_to_inner(&arg1.id)) == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = blackjack_hand_total(&arg0.player_cards);
        let v1 = 0x2::random::new_generator(arg3, arg4);
        let v2 = blackjack_hand_total(&arg0.dealer_cards);
        while (v2 < 17) {
            let v3 = &mut v1;
            0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(v3));
            v2 = blackjack_hand_total(&arg0.dealer_cards);
        };
        arg0.status = 1;
        let v4 = BlackjackActionEvent{
            session_id   : 0x2::object::uid_to_inner(&arg0.id),
            player       : arg0.player,
            action       : 1,
            card         : 0,
            player_total : v0,
            dealer_total : v2,
            status       : 1,
        };
        0x2::event::emit<BlackjackActionEvent>(v4);
        settle_blackjack_sui(arg0, arg1, arg2, v0, v2, blackjack_result(&arg0.player_cards, v0, &arg0.dealer_cards, v2), arg4);
    }

    entry fun stand_jason_blackjack(arg0: JasonBlackjackSession, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg4), 1);
        assert!(arg0.status == 0, 1);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        assert!(wager_house_id(&arg0.id, 0x2::object::uid_to_inner(&arg1.id)) == 0x2::object::uid_to_inner(&arg1.id), 12);
        let v0 = blackjack_hand_total(&arg0.player_cards);
        let v1 = 0x2::random::new_generator(arg3, arg4);
        let v2 = blackjack_hand_total(&arg0.dealer_cards);
        while (v2 < 17) {
            let v3 = &mut v1;
            0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(v3));
            v2 = blackjack_hand_total(&arg0.dealer_cards);
        };
        arg0.status = 1;
        let v4 = BlackjackActionEvent{
            session_id   : 0x2::object::uid_to_inner(&arg0.id),
            player       : arg0.player,
            action       : 1,
            card         : 0,
            player_total : v0,
            dealer_total : v2,
            status       : 1,
        };
        0x2::event::emit<BlackjackActionEvent>(v4);
        settle_blackjack_jason(arg0, arg1, arg2, v0, v2, blackjack_result(&arg0.player_cards, v0, &arg0.dealer_cards, v2), arg4);
    }

    entry fun stand_jason_blackjack_shared(arg0: &mut SharedBlackjackSession<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(arg0.status == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.action_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = blackjack_hand_total(&arg0.player_cards);
        let v1 = 0x2::random::new_generator(arg3, arg5);
        let v2 = blackjack_hand_total(&arg0.dealer_cards);
        while (v2 < 17) {
            let v3 = &mut v1;
            0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(v3));
            v2 = blackjack_hand_total(&arg0.dealer_cards);
        };
        let v4 = blackjack_result(&arg0.player_cards, v0, &arg0.dealer_cards, v2);
        let v5 = BlackjackActionEvent{
            session_id   : 0x2::object::uid_to_inner(&arg0.id),
            player       : arg0.player,
            action       : 1,
            card         : 0,
            player_total : v0,
            dealer_total : v2,
            status       : 1,
        };
        0x2::event::emit<BlackjackActionEvent>(v5);
        settle_shared_blackjack_jason(arg0, arg1, arg2, v0, v2, v4, arg5);
    }

    entry fun stand_jason_blackjack_table(arg0: &mut JasonBlackjackTable, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: u8, arg5: &mut 0x2::tx_context::TxContext) {
        let v0 = (arg4 as u64);
        assert!(arg0.phase == 1, 8);
        assert!(v0 < 0x1::vector::length<JasonBlackjackTableSeat>(&arg0.seats), 10);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v1 = 0x2::tx_context::sender(arg5);
        let v2 = 0x1::vector::borrow<JasonBlackjackTableSeat>(&arg0.seats, v0);
        assert!(v2.occupied && v2.player == v1, 10);
        assert!(v2.status == 0, 11);
        if (!arg0.dealer_resolved) {
            let v3 = 0x2::random::new_generator(arg3, arg5);
            let v4 = blackjack_hand_total(&arg0.dealer_cards);
            while (v4 < 17) {
                let v5 = &mut v3;
                0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(v5));
                v4 = blackjack_hand_total(&arg0.dealer_cards);
            };
            arg0.dealer_resolved = true;
        };
        let v6 = blackjack_hand_total(&0x1::vector::borrow<JasonBlackjackTableSeat>(&arg0.seats, v0).player_cards);
        let v7 = blackjack_hand_total(&arg0.dealer_cards);
        let v8 = blackjack_result(&0x1::vector::borrow<JasonBlackjackTableSeat>(&arg0.seats, v0).player_cards, v6, &arg0.dealer_cards, v7);
        let v9 = 0x1::vector::borrow_mut<JasonBlackjackTableSeat>(&mut arg0.seats, v0);
        v9.status = 1;
        v9.result = v8;
        let v10 = JasonBlackjackTableActionEvent{
            table_id     : 0x2::object::uid_to_inner(&arg0.id),
            round        : arg0.round,
            seat         : arg4,
            player       : v1,
            action       : 1,
            card         : 0,
            player_total : v6,
            dealer_total : v7,
            status       : 1,
        };
        0x2::event::emit<JasonBlackjackTableActionEvent>(v10);
        settle_jason_blackjack_table_seat(arg0, arg1, arg2, v0, v6, v7, v8, arg5);
    }

    entry fun stand_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: u8, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = (arg5 as u64);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        let v2 = 0x2::tx_context::sender(arg7);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 1, 8);
        assert!(arg6 == arg0.action_seq, 11);
        assert!(arg5 == arg0.turn_seat, 11);
        assert!(v1 < arg0.turn_deadline_ms, 11);
        assert!(v0 < 6, 10);
        let v3 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v0);
        assert!(v3.occupied && v3.player == v2, 10);
        assert!(v3.status == 0, 11);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v4 = 0x2::random::new_generator(arg3, arg7);
        let v5 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0);
        v5.status = 1;
        let v6 = blackjack_hand_total(&v5.player_cards);
        arg0.action_seq = arg0.action_seq + 1;
        0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v0).action_seq = arg0.action_seq;
        let v7 = all_v2_seats_settled(arg0);
        if (v7) {
            arg0.turn_seat = 255;
            arg0.turn_deadline_ms = 0;
        } else {
            advance_v2_turn(arg0, v1);
        };
        let v8 = JasonBlackjackTableV2ActionEvent{
            table_id         : 0x2::object::uid_to_inner(&arg0.id),
            schema_version   : arg0.schema_version,
            round            : arg0.round,
            action_seq       : arg0.action_seq,
            seat             : arg5,
            player           : v2,
            action           : 1,
            card             : 0,
            player_total     : v6,
            turn_seat        : arg0.turn_seat,
            turn_deadline_ms : arg0.turn_deadline_ms,
            timed_out        : false,
        };
        0x2::event::emit<JasonBlackjackTableV2ActionEvent>(v8);
        if (v7) {
            let v9 = &mut v4;
            settle_jason_blackjack_table_v2(arg0, arg1, arg2, v9, arg7);
        };
    }

    entry fun stand_sui_blackjack_shared(arg0: &mut SharedBlackjackSession<0x2::sui::SUI>, arg1: &mut House, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.player == 0x2::tx_context::sender(arg5), 1);
        assert!(arg0.status == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg4) <= arg0.action_deadline_ms, 1);
        assert!(arg0.house_id == 0x2::object::uid_to_inner(&arg1.id), 12);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = blackjack_hand_total(&arg0.player_cards);
        let v1 = 0x2::random::new_generator(arg3, arg5);
        let v2 = blackjack_hand_total(&arg0.dealer_cards);
        while (v2 < 17) {
            let v3 = &mut v1;
            0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(v3));
            v2 = blackjack_hand_total(&arg0.dealer_cards);
        };
        let v4 = blackjack_result(&arg0.player_cards, v0, &arg0.dealer_cards, v2);
        let v5 = BlackjackActionEvent{
            session_id   : 0x2::object::uid_to_inner(&arg0.id),
            player       : arg0.player,
            action       : 1,
            card         : 0,
            player_total : v0,
            dealer_total : v2,
            status       : 1,
        };
        0x2::event::emit<BlackjackActionEvent>(v5);
        settle_shared_blackjack_sui(arg0, arg1, arg2, v0, v2, v4, arg5);
    }

    entry fun start_jason_blackjack_table(arg0: &mut JasonBlackjackTable, arg1: &JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun start_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        abort 2
    }

    entry fun start_jason_blackjack_table_v2_reserved(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 0, 8);
        assert!(0x2::tx_context::sender(arg5) == arg0.host, 9);
        assert!(!arg1.paused, 2);
        assert!(arg2.recipient == @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4 && arg2.fee_bps == 250, 7);
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 6) {
            let v3 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v2);
            if (v3.occupied) {
                v0 = v0 + 1;
                assert!(v3.ready, 11);
                let v4 = v1 + v3.wager * 230 / 100;
                v1 = v4 + v3.wager * arg2.fee_bps / 10000;
            };
            v2 = v2 + 1;
        };
        assert!(v0 >= 1, 11);
        assert!(house_has_reserve_room(0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg1.vault), locked_reserve(&arg1.id), v1), 4);
        let v5 = &mut arg1.id;
        add_locked_reserve(v5, v1);
        let v6 = BlackjackTableReserveKey{marker: true};
        if (0x2::dynamic_field::exists_<BlackjackTableReserveKey>(&arg0.id, v6)) {
            *0x2::dynamic_field::borrow_mut<BlackjackTableReserveKey, u64>(&mut arg0.id, v6) = v1;
        } else {
            0x2::dynamic_field::add<BlackjackTableReserveKey, u64>(&mut arg0.id, v6, v1);
        };
        let v7 = BlackjackTableHouseKey{marker: true};
        if (0x2::dynamic_field::exists_<BlackjackTableHouseKey>(&arg0.id, v7)) {
            *0x2::dynamic_field::borrow_mut<BlackjackTableHouseKey, 0x2::object::ID>(&mut arg0.id, v7) = 0x2::object::uid_to_inner(&arg1.id);
        } else {
            0x2::dynamic_field::add<BlackjackTableHouseKey, 0x2::object::ID>(&mut arg0.id, v7, 0x2::object::uid_to_inner(&arg1.id));
        };
        let v8 = 0x2::random::new_generator(arg3, arg5);
        let v9 = &mut v8;
        0x1::vector::push_back<u8>(&mut arg0.dealer_cards, blackjack_draw(v9));
        v2 = 0;
        while (v2 < 6) {
            let v10 = 0x1::vector::borrow_mut<JasonBlackjackTableV2Seat>(&mut arg0.seats, v2);
            if (v10.occupied) {
                let v11 = &mut v8;
                0x1::vector::push_back<u8>(&mut v10.player_cards, blackjack_draw(v11));
                let v12 = &mut v8;
                0x1::vector::push_back<u8>(&mut v10.player_cards, blackjack_draw(v12));
                v10.status = 0;
            };
            v2 = v2 + 1;
        };
        arg0.phase = 1;
        arg0.round = arg0.round + 1;
        arg0.action_seq = arg0.action_seq + 1;
        arg0.turn_seat = first_v2_active_seat(arg0);
        arg0.turn_deadline_ms = 0x2::clock::timestamp_ms(arg4) + 60000;
        let v13 = JasonBlackjackTableV2StartedEvent{
            table_id         : 0x2::object::uid_to_inner(&arg0.id),
            schema_version   : arg0.schema_version,
            round            : arg0.round,
            action_seq       : arg0.action_seq,
            seat_count       : (v0 as u8),
            turn_seat        : arg0.turn_seat,
            turn_deadline_ms : arg0.turn_deadline_ms,
            dealer_up_card   : *0x1::vector::borrow<u8>(&arg0.dealer_cards, 0),
        };
        0x2::event::emit<JasonBlackjackTableV2StartedEvent>(v13);
    }

    fun store_wager_metadata(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID, arg2: u64) {
        let v0 = WagerHouseKey{marker: true};
        0x2::dynamic_field::add<WagerHouseKey, 0x2::object::ID>(arg0, v0, arg1);
        let v1 = WagerReserveKey{marker: true};
        0x2::dynamic_field::add<WagerReserveKey, u64>(arg0, v1, arg2);
    }

    fun take_wager_metadata(arg0: &mut 0x2::object::UID, arg1: 0x2::object::ID, arg2: u64) : (0x2::object::ID, u64, bool) {
        let v0 = WagerHouseKey{marker: true};
        let v1 = WagerReserveKey{marker: true};
        let v2 = 0x2::dynamic_field::exists_<WagerReserveKey>(arg0, v1);
        let v3 = if (0x2::dynamic_field::exists_<WagerHouseKey>(arg0, v0)) {
            0x2::dynamic_field::remove<WagerHouseKey, 0x2::object::ID>(arg0, v0)
        } else {
            arg1
        };
        let v4 = if (v2) {
            0x2::dynamic_field::remove<WagerReserveKey, u64>(arg0, v1)
        } else {
            arg2
        };
        (v3, v4, v2)
    }

    fun teddy_picker_payout(arg0: u8) : u64 {
        if (arg0 < 35) {
            0
        } else if (arg0 < 65) {
            100
        } else if (arg0 < 85) {
            150
        } else if (arg0 < 95) {
            200
        } else {
            300
        }
    }

    entry fun timeout_jason_blackjack_table_v2(arg0: &mut JasonBlackjackTableV2, arg1: &mut JasonHouse, arg2: &RevenueConfig, arg3: &0x2::random::Random, arg4: &0x2::clock::Clock, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.turn_seat != 255, 11);
        let v0 = arg0.turn_seat;
        forfeit_jason_blackjack_table_v2_internal(arg0, arg1, arg2, arg3, arg4, v0, arg5, true, arg6);
    }

    entry fun transfer_jason_blackjack_table_v2_host(arg0: &mut JasonBlackjackTableV2, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(arg0.schema_version == 2, 8);
        assert!(arg0.phase == 0, 8);
        assert!(v0 == arg0.host, 9);
        assert!(arg1 != @0x0, 10);
        let v1 = false;
        let v2 = 0;
        while (v2 < 6) {
            let v3 = 0x1::vector::borrow<JasonBlackjackTableV2Seat>(&arg0.seats, v2);
            if (v3.occupied && v3.player == arg1) {
                v1 = true;
            };
            v2 = v2 + 1;
        };
        assert!(v1, 10);
        arg0.host = arg1;
        arg0.action_seq = arg0.action_seq + 1;
        let v4 = JasonBlackjackTableV2HostTransferredEvent{
            table_id       : 0x2::object::uid_to_inner(&arg0.id),
            schema_version : arg0.schema_version,
            round          : arg0.round,
            action_seq     : arg0.action_seq,
            old_host       : v0,
            new_host       : arg1,
        };
        0x2::event::emit<JasonBlackjackTableV2HostTransferredEvent>(v4);
    }

    fun validate_round(arg0: u8, arg1: u8, arg2: bool, arg3: u64) {
        assert!(arg0 <= 23 && arg0 != 19, 0);
        if (arg0 == 2) {
            assert!(arg1 >= 5 && arg1 <= 95, 3);
        } else if (arg0 == 4) {
            assert!(arg1 <= 2, 3);
            assert!(arg3 >= 500, 5);
        } else {
            let v0 = if (arg0 == 5) {
                true
            } else if (arg0 == 10) {
                true
            } else {
                arg0 == 13
            };
            if (v0) {
                assert!(arg1 <= 1, 3);
            } else if (arg0 == 6) {
                assert!(arg1 <= 2, 3);
            } else if (arg0 == 7 || arg0 == 11) {
                assert!(arg1 >= 2 && arg1 <= 50, 3);
            } else if (arg0 == 8) {
                assert!(arg1 <= 99, 3);
                assert!(arg3 >= 126, 5);
            } else if (arg0 == 12) {
                assert!(arg1 <= 2, 3);
            } else if (arg0 == 9) {
                assert!(arg1 <= 9, 3);
            } else if (arg0 == 14) {
                assert!(arg1 >= 2 && arg1 <= 5, 3);
            } else {
                let v1 = if (arg0 == 15) {
                    true
                } else if (arg0 == 17) {
                    true
                } else {
                    arg0 == 18
                };
                if (v1) {
                    assert!(arg1 <= 1, 3);
                } else if (arg0 == 16) {
                    assert!(arg1 == 0, 3);
                } else if (arg0 == 20) {
                    assert!(arg1 <= 3, 3);
                } else if (arg0 == 21) {
                    assert!(arg1 <= 2, 3);
                } else if (arg0 == 22) {
                    assert!(arg1 <= 3, 3);
                    assert!(arg3 >= 300, 5);
                } else if (arg0 == 23) {
                    assert!(arg1 <= 3, 3);
                };
            };
        };
        if (arg0 >= 14) {
            assert!(house_pack_payout_cap_sufficient(arg0, arg1, arg3), 5);
        };
    }

    fun wager_house_id(arg0: &0x2::object::UID, arg1: 0x2::object::ID) : 0x2::object::ID {
        let v0 = WagerHouseKey{marker: true};
        if (0x2::dynamic_field::exists_<WagerHouseKey>(arg0, v0)) {
            *0x2::dynamic_field::borrow<WagerHouseKey, 0x2::object::ID>(arg0, v0)
        } else {
            arg1
        }
    }

    fun wheel_payout(arg0: u8) : u64 {
        if (arg0 == 0 || arg0 == 8) {
            150
        } else if (arg0 == 2) {
            150
        } else if (arg0 == 4) {
            150
        } else if (arg0 == 6) {
            150
        } else if (arg0 == 10) {
            390
        } else {
            0
        }
    }

    entry fun withdraw(arg0: &mut House, arg1: u64, arg2: &AdminCap, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.paused, 6);
        let v0 = 0x2::balance::value<0x2::sui::SUI>(&arg0.vault);
        let v1 = locked_reserve(&arg0.id) + arg0.max_bet * arg0.max_payout_bps / 100 + arg0.max_bet * 250 / 10000;
        assert!(v0 >= v1 && arg1 <= v0 - v1, 4);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.vault, arg1), arg3), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        let v2 = HouseWithdrawalEvent{
            recipient : @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4,
            amount    : arg1,
        };
        0x2::event::emit<HouseWithdrawalEvent>(v2);
    }

    entry fun withdraw_jason(arg0: &mut JasonHouse, arg1: u64, arg2: &AdminCap, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.paused, 6);
        let v0 = 0x2::balance::value<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&arg0.vault);
        let v1 = locked_reserve(&arg0.id) + arg0.max_bet * arg0.max_payout_bps / 100 + arg0.max_bet * 250 / 10000;
        assert!(v0 >= v1 && arg1 <= v0 - v1, 4);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>>(0x2::coin::from_balance<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(0x2::balance::split<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(&mut arg0.vault, arg1), arg3), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        let v2 = HouseWithdrawalEvent{
            recipient : @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4,
            amount    : arg1,
        };
        0x2::event::emit<HouseWithdrawalEvent>(v2);
    }

    fun worst_case_payout_bps(arg0: u8, arg1: u8, arg2: bool, arg3: u64) : u64 {
        assert!(arg0 <= 23, 0);
        let v0 = if (arg0 == 0) {
            1960
        } else if (arg0 == 1) {
            390
        } else if (arg0 == 3) {
            230
        } else if (arg0 == 4) {
            plinko_max_payout_bps(arg1)
        } else if (arg0 == 5) {
            190
        } else if (arg0 == 10) {
            196
        } else if (arg0 == 6) {
            185
        } else if (arg0 == 12) {
            285
        } else if (arg0 == 13) {
            188
        } else if (arg0 == 8) {
            126
        } else if (arg0 == 9) {
            950
        } else if (arg0 == 7 || arg0 == 11) {
            9500 / 2
        } else if (arg0 == 14) {
            (arg1 as u64) * 95
        } else if (arg0 == 15) {
            190
        } else if (arg0 == 16) {
            189
        } else if (arg0 == 17 || arg0 == 18) {
            189
        } else if (arg0 == 19) {
            160
        } else if (arg0 == 20) {
            380
        } else if (arg0 == 21) {
            285
        } else if (arg0 == 22) {
            300
        } else if (arg0 == 23) {
            380
        } else {
            let v1 = if (arg2) {
                100 - arg1
            } else {
                arg1
            };
            9500 / (v1 as u64)
        };
        if (v0 > arg3) {
            arg3
        } else {
            v0
        }
    }

    // decompiled from Move bytecode v7
}

