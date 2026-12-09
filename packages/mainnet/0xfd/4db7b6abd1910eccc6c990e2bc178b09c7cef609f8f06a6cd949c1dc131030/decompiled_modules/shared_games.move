module 0xfd4db7b6abd1910eccc6c990e2bc178b09c7cef609f8f06a6cd949c1dc131030::shared_games {
    struct SharedGamePayout<phantom T0> has key {
        id: 0x2::object::UID,
        player: address,
        amount: 0x2::balance::Balance<T0>,
    }

    struct HorseRacePool<phantom T0> has key {
        id: 0x2::object::UID,
        host: address,
        phase: u8,
        winning_runner: u8,
        closes_at_ms: u64,
        entries: vector<RaceEntry>,
        total: 0x2::balance::Balance<T0>,
    }

    struct RaceEntry has copy, drop, store {
        player: address,
        runner: u8,
        stake: u64,
    }

    struct TicTacToeTable<phantom T0> has key {
        id: 0x2::object::UID,
        host: address,
        guest: address,
        host_stake: u64,
        phase: u8,
        result: u8,
        board: vector<u8>,
        turn: u8,
        action_seq: u64,
        lobby_deadline_ms: u64,
        turn_deadline_ms: u64,
        pot: 0x2::balance::Balance<T0>,
    }

    struct HorseRacePoolCreatedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        host: address,
        closes_at_ms: u64,
    }

    struct HorseRaceEntryEvent has copy, drop {
        pool_id: 0x2::object::ID,
        player: address,
        runner: u8,
        stake: u64,
        entry_count: u64,
    }

    struct HorseRaceSettledEvent has copy, drop {
        pool_id: 0x2::object::ID,
        winning_runner: u8,
        total_stake: u64,
        winning_stake: u64,
        fee: u64,
    }

    struct HorseRacePoolClosedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        host: address,
        entry_count: u64,
        total_stake: u64,
    }

    struct HorseRacePoolRefundedEvent has copy, drop {
        pool_id: 0x2::object::ID,
        entry_count: u64,
        total_refunded: u64,
    }

    struct TicTacToeCreatedEvent has copy, drop {
        table_id: 0x2::object::ID,
        host: address,
        stake: u64,
        lobby_deadline_ms: u64,
    }

    struct TicTacToeJoinedEvent has copy, drop {
        table_id: 0x2::object::ID,
        guest: address,
        stake: u64,
        action_seq: u64,
        turn_deadline_ms: u64,
    }

    struct TicTacToeMoveEvent has copy, drop {
        table_id: 0x2::object::ID,
        player: address,
        cell: u8,
        mark: u8,
        action_seq: u64,
        next_turn: u8,
        turn_deadline_ms: u64,
    }

    struct TicTacToeSettledEvent has copy, drop {
        table_id: 0x2::object::ID,
        host: address,
        guest: address,
        winner: u8,
        fee: u64,
        round_total: u64,
    }

    struct TicTacToeTimedOutEvent has copy, drop {
        table_id: 0x2::object::ID,
        expired_player: address,
        winner: u8,
        action_seq: u64,
    }

    struct TicTacToeLobbyRefundedEvent has copy, drop {
        table_id: 0x2::object::ID,
        host: address,
        amount: u64,
    }

    struct SharedPayoutCreatedEvent has copy, drop {
        payout_id: 0x2::object::ID,
        player: address,
        amount: u64,
    }

    fun board_is_full(arg0: &vector<u8>) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg0)) {
            if (*0x1::vector::borrow<u8>(arg0, v0) == 0) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    entry fun claim_shared_game_payout<T0>(arg0: SharedGamePayout<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        let SharedGamePayout {
            id     : v0,
            player : v1,
            amount : v2,
        } = arg0;
        assert!(v1 == 0x2::tx_context::sender(arg1), 6);
        0x2::object::delete(v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v2, arg1), v1);
    }

    fun close_horse_race_pool<T0>(arg0: &mut HorseRacePool<T0>, arg1: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 1);
        assert!(0x2::tx_context::sender(arg1) == arg0.host, 11);
        assert!(0x1::vector::length<RaceEntry>(&arg0.entries) >= 2, 10);
        arg0.phase = 1;
        let v0 = HorseRacePoolClosedEvent{
            pool_id     : 0x2::object::uid_to_inner(&arg0.id),
            host        : arg0.host,
            entry_count : 0x1::vector::length<RaceEntry>(&arg0.entries),
            total_stake : 0x2::balance::value<T0>(&arg0.total),
        };
        0x2::event::emit<HorseRacePoolClosedEvent>(v0);
    }

    entry fun close_jason_horse_race_pool(arg0: &mut HorseRacePool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &mut 0x2::tx_context::TxContext) {
        close_horse_race_pool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1);
    }

    entry fun close_sui_horse_race_pool(arg0: &mut HorseRacePool<0x2::sui::SUI>, arg1: &mut 0x2::tx_context::TxContext) {
        close_horse_race_pool<0x2::sui::SUI>(arg0, arg1);
    }

    fun create_horse_race_pool<T0>(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) + 120000;
        let v2 = HorseRacePool<T0>{
            id             : 0x2::object::new(arg1),
            host           : v0,
            phase          : 0,
            winning_runner : 255,
            closes_at_ms   : v1,
            entries        : 0x1::vector::empty<RaceEntry>(),
            total          : 0x2::balance::zero<T0>(),
        };
        let v3 = HorseRacePoolCreatedEvent{
            pool_id      : 0x2::object::uid_to_inner(&v2.id),
            host         : v0,
            closes_at_ms : v1,
        };
        0x2::event::emit<HorseRacePoolCreatedEvent>(v3);
        0x2::transfer::share_object<HorseRacePool<T0>>(v2);
    }

    entry fun create_jason_horse_race_pool(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) {
        create_horse_race_pool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1);
    }

    entry fun create_jason_tic_tac_toe(arg0: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        create_tic_tac_toe<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2);
    }

    fun create_payout<T0>(arg0: address, arg1: 0x2::balance::Balance<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = SharedGamePayout<T0>{
            id     : 0x2::object::new(arg2),
            player : arg0,
            amount : arg1,
        };
        let v1 = SharedPayoutCreatedEvent{
            payout_id : 0x2::object::uid_to_inner(&v0.id),
            player    : arg0,
            amount    : 0x2::balance::value<T0>(&v0.amount),
        };
        0x2::event::emit<SharedPayoutCreatedEvent>(v1);
        0x2::transfer::transfer<SharedGamePayout<T0>>(v0, arg0);
    }

    entry fun create_sui_horse_race_pool(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) {
        create_horse_race_pool<0x2::sui::SUI>(arg0, arg1);
    }

    entry fun create_sui_tic_tac_toe(arg0: 0x2::coin::Coin<0x2::sui::SUI>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        create_tic_tac_toe<0x2::sui::SUI>(arg0, arg1, arg2);
    }

    fun create_tic_tac_toe<T0>(arg0: 0x2::coin::Coin<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg0);
        assert!(v0 >= 1000000 && v0 <= 10000000000, 0);
        let v1 = 0x2::tx_context::sender(arg2);
        let v2 = TicTacToeTable<T0>{
            id                : 0x2::object::new(arg2),
            host              : v1,
            guest             : @0x0,
            host_stake        : v0,
            phase             : 0,
            result            : 255,
            board             : x"000000000000000000",
            turn              : 0,
            action_seq        : 0,
            lobby_deadline_ms : 0x2::clock::timestamp_ms(arg1) + 300000,
            turn_deadline_ms  : 0,
            pot               : 0x2::coin::into_balance<T0>(arg0),
        };
        let v3 = TicTacToeCreatedEvent{
            table_id          : 0x2::object::uid_to_inner(&v2.id),
            host              : v1,
            stake             : v0,
            lobby_deadline_ms : v2.lobby_deadline_ms,
        };
        0x2::event::emit<TicTacToeCreatedEvent>(v3);
        0x2::transfer::share_object<TicTacToeTable<T0>>(v2);
    }

    fun enter_horse_race_pool<T0>(arg0: &mut HorseRacePool<T0>, arg1: u8, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::coin::value<T0>(&arg2);
        let v1 = 0x2::tx_context::sender(arg4);
        assert!(arg0.phase == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg3) < arg0.closes_at_ms, 3);
        assert!(arg1 < 4, 2);
        assert!(v0 >= 1000000 && v0 <= 10000000000, 0);
        assert!(0x1::vector::length<RaceEntry>(&arg0.entries) < 64, 5);
        let v2 = 0;
        while (v2 < 0x1::vector::length<RaceEntry>(&arg0.entries)) {
            assert!(0x1::vector::borrow<RaceEntry>(&arg0.entries, v2).player != v1, 4);
            v2 = v2 + 1;
        };
        0x2::balance::join<T0>(&mut arg0.total, 0x2::coin::into_balance<T0>(arg2));
        let v3 = RaceEntry{
            player : v1,
            runner : arg1,
            stake  : v0,
        };
        0x1::vector::push_back<RaceEntry>(&mut arg0.entries, v3);
        let v4 = HorseRaceEntryEvent{
            pool_id     : 0x2::object::uid_to_inner(&arg0.id),
            player      : v1,
            runner      : arg1,
            stake       : v0,
            entry_count : 0x1::vector::length<RaceEntry>(&arg0.entries),
        };
        0x2::event::emit<HorseRaceEntryEvent>(v4);
    }

    entry fun enter_jason_horse_race_pool(arg0: &mut HorseRacePool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: u8, arg2: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        enter_horse_race_pool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun enter_sui_horse_race_pool(arg0: &mut HorseRacePool<0x2::sui::SUI>, arg1: u8, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        enter_horse_race_pool<0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun join_jason_tic_tac_toe(arg0: &mut TicTacToeTable<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: 0x2::coin::Coin<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        join_tic_tac_toe<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun join_sui_tic_tac_toe(arg0: &mut TicTacToeTable<0x2::sui::SUI>, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        join_tic_tac_toe<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    fun join_tic_tac_toe<T0>(arg0: &mut TicTacToeTable<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = 0x2::clock::timestamp_ms(arg2);
        let v2 = 0x2::coin::value<T0>(&arg1);
        assert!(arg0.phase == 0, 1);
        assert!(v1 < arg0.lobby_deadline_ms, 3);
        assert!(v0 != arg0.host && v0 != @0x0, 6);
        assert!(v2 == arg0.host_stake, 0);
        0x2::balance::join<T0>(&mut arg0.pot, 0x2::coin::into_balance<T0>(arg1));
        arg0.guest = v0;
        arg0.phase = 1;
        arg0.action_seq = arg0.action_seq + 1;
        arg0.turn_deadline_ms = v1 + 90000;
        let v3 = TicTacToeJoinedEvent{
            table_id         : 0x2::object::uid_to_inner(&arg0.id),
            guest            : v0,
            stake            : v2,
            action_seq       : arg0.action_seq,
            turn_deadline_ms : arg0.turn_deadline_ms,
        };
        0x2::event::emit<TicTacToeJoinedEvent>(v3);
    }

    entry fun play_jason_tic_tac_toe(arg0: &mut TicTacToeTable<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: u8, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        play_tic_tac_toe<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3, arg4);
    }

    entry fun play_sui_tic_tac_toe(arg0: &mut TicTacToeTable<0x2::sui::SUI>, arg1: u8, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        play_tic_tac_toe<0x2::sui::SUI>(arg0, arg1, arg2, arg3, arg4);
    }

    fun play_tic_tac_toe<T0>(arg0: &mut TicTacToeTable<T0>, arg1: u8, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(arg0.phase == 1, 1);
        assert!(v0 < arg0.turn_deadline_ms, 3);
        assert!(arg0.action_seq == arg2, 9);
        assert!(arg1 < 9, 8);
        let v1 = if (arg0.turn == 0) {
            arg0.host
        } else {
            arg0.guest
        };
        assert!(0x2::tx_context::sender(arg4) == v1, 7);
        assert!(*0x1::vector::borrow<u8>(&arg0.board, (arg1 as u64)) == 0, 8);
        let v2 = arg0.turn + 1;
        *0x1::vector::borrow_mut<u8>(&mut arg0.board, (arg1 as u64)) = v2;
        arg0.action_seq = arg0.action_seq + 1;
        let v3 = tic_tac_toe_winner(&arg0.board);
        let v4 = v3 == 0 && board_is_full(&arg0.board);
        if (v3 == 0 && !v4) {
            arg0.turn = 1 - arg0.turn;
            arg0.turn_deadline_ms = v0 + 90000;
        } else {
            arg0.turn_deadline_ms = 0;
        };
        let v5 = TicTacToeMoveEvent{
            table_id         : 0x2::object::uid_to_inner(&arg0.id),
            player           : v1,
            cell             : arg1,
            mark             : v2,
            action_seq       : arg0.action_seq,
            next_turn        : arg0.turn,
            turn_deadline_ms : arg0.turn_deadline_ms,
        };
        0x2::event::emit<TicTacToeMoveEvent>(v5);
        if (v3 != 0) {
            settle_tic_tac_toe<T0>(arg0, v3 - 1, arg4);
        } else if (v4) {
            settle_tic_tac_toe<T0>(arg0, 2, arg4);
        };
    }

    fun race_share(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg2 as u128) / (arg1 as u128)) as u64)
    }

    entry fun refund_expired_jason_tic_tac_toe(arg0: &mut TicTacToeTable<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        refund_expired_tic_tac_toe<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2);
    }

    entry fun refund_expired_sui_tic_tac_toe(arg0: &mut TicTacToeTable<0x2::sui::SUI>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        refund_expired_tic_tac_toe<0x2::sui::SUI>(arg0, arg1, arg2);
    }

    fun refund_expired_tic_tac_toe<T0>(arg0: &mut TicTacToeTable<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.lobby_deadline_ms, 3);
        let v0 = 0x2::balance::value<T0>(&arg0.pot);
        create_payout<T0>(arg0.host, 0x2::balance::split<T0>(&mut arg0.pot, v0), arg2);
        arg0.phase = 3;
        arg0.result = 3;
        let v1 = TicTacToeLobbyRefundedEvent{
            table_id : 0x2::object::uid_to_inner(&arg0.id),
            host     : arg0.host,
            amount   : v0,
        };
        0x2::event::emit<TicTacToeLobbyRefundedEvent>(v1);
    }

    fun refund_horse_race_pool<T0>(arg0: &mut HorseRacePool<T0>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg1) >= arg0.closes_at_ms, 3);
        assert!(0x1::vector::length<RaceEntry>(&arg0.entries) < 2, 10);
        let v0 = 0;
        while (v0 < 0x1::vector::length<RaceEntry>(&arg0.entries)) {
            let v1 = 0x1::vector::borrow<RaceEntry>(&arg0.entries, v0);
            create_payout<T0>(v1.player, 0x2::balance::split<T0>(&mut arg0.total, v1.stake), arg2);
            v0 = v0 + 1;
        };
        arg0.phase = 3;
        let v2 = HorseRacePoolRefundedEvent{
            pool_id        : 0x2::object::uid_to_inner(&arg0.id),
            entry_count    : 0x1::vector::length<RaceEntry>(&arg0.entries),
            total_refunded : 0x2::balance::value<T0>(&arg0.total),
        };
        0x2::event::emit<HorseRacePoolRefundedEvent>(v2);
    }

    entry fun refund_jason_horse_race_pool(arg0: &mut HorseRacePool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        refund_horse_race_pool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2);
    }

    entry fun refund_sui_horse_race_pool(arg0: &mut HorseRacePool<0x2::sui::SUI>, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        refund_horse_race_pool<0x2::sui::SUI>(arg0, arg1, arg2);
    }

    fun settle_horse_race_pool<T0>(arg0: &mut HorseRacePool<T0>, arg1: &0x2::random::Random, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 0 || arg0.phase == 1, 1);
        assert!(arg0.phase == 1 || 0x2::clock::timestamp_ms(arg2) >= arg0.closes_at_ms, 3);
        assert!(0x1::vector::length<RaceEntry>(&arg0.entries) >= 2, 10);
        let v0 = 0x2::random::new_generator(arg1, arg3);
        let v1 = 0x2::random::generate_u8_in_range(&mut v0, 0, 3);
        let v2 = 0x2::balance::value<T0>(&arg0.total);
        let v3 = 0;
        let v4 = 0;
        let v5 = 0;
        while (v5 < 0x1::vector::length<RaceEntry>(&arg0.entries)) {
            let v6 = 0x1::vector::borrow<RaceEntry>(&arg0.entries, v5);
            if (v6.runner == v1) {
                v3 = v3 + v6.stake;
                v4 = v4 + 1;
            };
            v5 = v5 + 1;
        };
        let v7 = 0;
        if (v3 > 0) {
            let v8 = v2 * 250 / 10000;
            v7 = v8;
            assert!(v8 > 0, 0);
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.total, v8), arg3), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
            let v9 = v2 - v8;
            let v10 = 0;
            v5 = 0;
            while (v5 < 0x1::vector::length<RaceEntry>(&arg0.entries)) {
                let v11 = 0x1::vector::borrow<RaceEntry>(&arg0.entries, v5);
                if (v11.runner == v1) {
                    let v12 = if (v10 + 1 == v4) {
                        v9
                    } else {
                        race_share(v9, v3, v11.stake)
                    };
                    v9 = v9 - v12;
                    v10 = v10 + 1;
                    create_payout<T0>(v11.player, 0x2::balance::split<T0>(&mut arg0.total, v12), arg3);
                };
                v5 = v5 + 1;
            };
        } else {
            v5 = 0;
            while (v5 < 0x1::vector::length<RaceEntry>(&arg0.entries)) {
                let v13 = 0x1::vector::borrow<RaceEntry>(&arg0.entries, v5);
                create_payout<T0>(v13.player, 0x2::balance::split<T0>(&mut arg0.total, v13.stake), arg3);
                v5 = v5 + 1;
            };
        };
        arg0.winning_runner = v1;
        arg0.phase = 2;
        let v14 = HorseRaceSettledEvent{
            pool_id        : 0x2::object::uid_to_inner(&arg0.id),
            winning_runner : v1,
            total_stake    : v2,
            winning_stake  : v3,
            fee            : v7,
        };
        0x2::event::emit<HorseRaceSettledEvent>(v14);
    }

    entry fun settle_jason_horse_race_pool(arg0: &mut HorseRacePool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: &0x2::random::Random, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        settle_horse_race_pool<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun settle_sui_horse_race_pool(arg0: &mut HorseRacePool<0x2::sui::SUI>, arg1: &0x2::random::Random, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        settle_horse_race_pool<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    fun settle_tic_tac_toe<T0>(arg0: &mut TicTacToeTable<T0>, arg1: u8, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T0>(&arg0.pot);
        let v1 = v0 * 250 / 10000;
        assert!(v1 > 0, 0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.pot, v1), arg2), @0xd2cebe8666352e1ddb3dc7f271340432c983fc81017b3d6f7873dd66881433a4);
        if (arg1 == 0) {
            create_payout<T0>(arg0.host, 0x2::balance::split<T0>(&mut arg0.pot, 0x2::balance::value<T0>(&arg0.pot)), arg2);
        } else if (arg1 == 1) {
            create_payout<T0>(arg0.guest, 0x2::balance::split<T0>(&mut arg0.pot, 0x2::balance::value<T0>(&arg0.pot)), arg2);
        } else {
            let v2 = 0x2::balance::value<T0>(&arg0.pot);
            let v3 = v2 / 2;
            create_payout<T0>(arg0.host, 0x2::balance::split<T0>(&mut arg0.pot, v2 - v3), arg2);
            create_payout<T0>(arg0.guest, 0x2::balance::split<T0>(&mut arg0.pot, v3), arg2);
        };
        arg0.result = arg1;
        arg0.phase = 2;
        let v4 = TicTacToeSettledEvent{
            table_id    : 0x2::object::uid_to_inner(&arg0.id),
            host        : arg0.host,
            guest       : arg0.guest,
            winner      : arg1,
            fee         : v1,
            round_total : v0,
        };
        0x2::event::emit<TicTacToeSettledEvent>(v4);
    }

    fun tic_tac_toe_winner(arg0: &vector<u8>) : u8 {
        let v0 = 0;
        while (v0 < 3) {
            let v1 = v0 * 3;
            let v2 = *0x1::vector::borrow<u8>(arg0, v1);
            let v3 = if (v2 != 0) {
                if (v2 == *0x1::vector::borrow<u8>(arg0, v1 + 1)) {
                    v2 == *0x1::vector::borrow<u8>(arg0, v1 + 2)
                } else {
                    false
                }
            } else {
                false
            };
            if (v3) {
                return v2
            };
            let v4 = *0x1::vector::borrow<u8>(arg0, v0);
            let v5 = if (v4 != 0) {
                if (v4 == *0x1::vector::borrow<u8>(arg0, v0 + 3)) {
                    v4 == *0x1::vector::borrow<u8>(arg0, v0 + 6)
                } else {
                    false
                }
            } else {
                false
            };
            if (v5) {
                return v4
            };
            v0 = v0 + 1;
        };
        let v6 = *0x1::vector::borrow<u8>(arg0, 4);
        let v7 = if (v6 != 0) {
            if (v6 == *0x1::vector::borrow<u8>(arg0, 0)) {
                v6 == *0x1::vector::borrow<u8>(arg0, 8)
            } else {
                false
            }
        } else {
            false
        };
        if (v7) {
            return v6
        };
        let v8 = if (v6 != 0) {
            if (v6 == *0x1::vector::borrow<u8>(arg0, 2)) {
                v6 == *0x1::vector::borrow<u8>(arg0, 6)
            } else {
                false
            }
        } else {
            false
        };
        if (v8) {
            return v6
        };
        0
    }

    entry fun timeout_jason_tic_tac_toe(arg0: &mut TicTacToeTable<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        timeout_tic_tac_toe<0x4ddca40b10ff92ccaa1b1797b14dc63ad15e0c87cb7b5669af9bdc49e11e8dab::suipump::SUIPUMP>(arg0, arg1, arg2, arg3);
    }

    entry fun timeout_sui_tic_tac_toe(arg0: &mut TicTacToeTable<0x2::sui::SUI>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        timeout_tic_tac_toe<0x2::sui::SUI>(arg0, arg1, arg2, arg3);
    }

    fun timeout_tic_tac_toe<T0>(arg0: &mut TicTacToeTable<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.phase == 1, 1);
        assert!(0x2::clock::timestamp_ms(arg2) >= arg0.turn_deadline_ms, 3);
        assert!(arg0.action_seq == arg1, 9);
        let v0 = if (arg0.turn == 0) {
            arg0.host
        } else {
            arg0.guest
        };
        let v1 = 1 - arg0.turn;
        arg0.action_seq = arg0.action_seq + 1;
        let v2 = TicTacToeTimedOutEvent{
            table_id       : 0x2::object::uid_to_inner(&arg0.id),
            expired_player : v0,
            winner         : v1,
            action_seq     : arg0.action_seq,
        };
        0x2::event::emit<TicTacToeTimedOutEvent>(v2);
        settle_tic_tac_toe<T0>(arg0, v1, arg3);
    }

    // decompiled from Move bytecode v7
}

