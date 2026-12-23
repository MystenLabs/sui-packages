module 0xe48575025991a198b84b87c7525ea5ce657f7934a4e60973c111698d7179496d::multi_lottery {
    struct MultiLotteryCreated has copy, drop {
        lottery_id: 0x2::object::ID,
        creator: address,
        ticket_price: u64,
        prize_bps: vector<u64>,
    }

    struct EntryRegistered has copy, drop {
        lottery_id: 0x2::object::ID,
        entry_index: u64,
        player: address,
        tickets: u64,
        head: vector<u8>,
    }

    struct EntryWithdrawn has copy, drop {
        lottery_id: 0x2::object::ID,
        entry_index: u64,
        refund: u64,
    }

    struct TicketsTraded has copy, drop {
        lottery_id: 0x2::object::ID,
        entry_index: u64,
        bought: u64,
        sold: u64,
        amount: u64,
        tickets_after: u64,
    }

    struct ChainHeadSet has copy, drop {
        lottery_id: 0x2::object::ID,
        entry_index: u64,
        link_index: u64,
        head: vector<u8>,
    }

    struct EntryDelegateSet has copy, drop {
        lottery_id: 0x2::object::ID,
        entry_index: u64,
        delegate: address,
    }

    struct StrictEntrySeq has copy, drop {
        lottery_id: 0x2::object::ID,
        entry_index: u64,
        owner: address,
        seq: u64,
    }

    struct RoundStarted has copy, drop {
        lottery_id: 0x2::object::ID,
        round: u64,
        entries_alive: u64,
    }

    struct MultiDuelOpened has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        round: u64,
        entry_a: u64,
        entry_b: u64,
        weight_a: u64,
        weight_b: u64,
    }

    struct MultiDuelSettled has copy, drop {
        lottery_id: 0x2::object::ID,
        duel_id: 0x2::object::ID,
        round: u64,
        entry_a: u64,
        entry_b: u64,
        weight_a: u64,
        weight_b: u64,
        commitment_a: 0x1::option::Option<vector<u8>>,
        commitment_b: 0x1::option::Option<vector<u8>>,
        secret_a: 0x1::option::Option<vector<u8>>,
        secret_b: 0x1::option::Option<vector<u8>>,
        winner: u64,
        reason: u8,
    }

    struct RoundWon has copy, drop {
        lottery_id: 0x2::object::ID,
        round: u64,
        entry_index: u64,
        player: address,
        tickets_left: u64,
    }

    struct MultiPrizeClaimed has copy, drop {
        lottery_id: 0x2::object::ID,
        round: u64,
        player: address,
        amount: u64,
    }

    struct MultiLottery has key {
        id: 0x2::object::UID,
        creator: address,
        pool: 0x2::balance::Balance<0x2::sui::SUI>,
        state: u8,
        ticket_price: u64,
        prize_bps: vector<u64>,
        commit_timeout_ms: u64,
        reveal_timeout_ms: u64,
        registration_deadline_ms: u64,
        players: vector<address>,
        tickets: vector<u64>,
        withdrawn: vector<bool>,
        total_tickets: u64,
        entries_with_tickets: u64,
        round: u64,
        weight: vector<u64>,
        busy: vector<bool>,
        alive: u64,
        winners: vector<u64>,
        prizes: vector<u64>,
        claimed: vector<bool>,
        remaining: u64,
        chained: bool,
        heads: vector<vector<u8>>,
        links: vector<u64>,
        trading: bool,
        trade_window_ms: u64,
        round_began_ms: u64,
        round_touched: bool,
        delegates: vector<address>,
        log_hash: vector<u8>,
        log_len: u64,
    }

    struct MultiGame has drop {
        dummy_field: bool,
    }

    struct FltKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FltPool has store {
        balance: 0x2::balance::Balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>,
        accounts: vector<0x2::object::ID>,
    }

    struct MultiDuel has key {
        id: 0x2::object::UID,
        lottery_id: 0x2::object::ID,
        round: u64,
        entry_a: u64,
        entry_b: u64,
        weight_a: u64,
        weight_b: u64,
        state: u8,
        commitment_a: 0x1::option::Option<vector<u8>>,
        commitment_b: 0x1::option::Option<vector<u8>>,
        secret_a: 0x1::option::Option<vector<u8>>,
        secret_b: 0x1::option::Option<vector<u8>>,
        winner: 0x1::option::Option<u64>,
        commit_deadline_ms: u64,
        reveal_deadline_ms: 0x1::option::Option<u64>,
    }

    struct StrictKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RestKey has copy, drop, store {
        dummy_field: bool,
    }

    public fun join(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg3: u64, arg4: vector<u8>, arg5: &mut 0x2::tx_context::TxContext) : u64 {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, 0x2::tx_context::sender(arg5));
        join_unchecked(arg0, arg2, arg3, arg4, arg5)
    }

    public fun account_of(arg0: &MultiLottery, arg1: u64) : 0x2::object::ID {
        let v0 = FltKey{dummy_field: false};
        *0x1::vector::borrow<0x2::object::ID>(&0x2::dynamic_field::borrow<FltKey, FltPool>(&arg0.id, v0).accounts, arg1)
    }

    fun acts_for(arg0: &MultiLottery, arg1: u64, arg2: address) : bool {
        *0x1::vector::borrow<address>(&arg0.players, arg1) == arg2 || *0x1::vector::borrow<address>(&arg0.delegates, arg1) == arg2
    }

    public fun alive(arg0: &MultiLottery) : u64 {
        arg0.alive
    }

    fun assert_registration_open(arg0: &MultiLottery, arg1: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg1) <= arg0.registration_deadline_ms, 43);
    }

    fun assert_trading(arg0: &MultiLottery) {
        assert!(!is_flt(arg0), 35);
        let v0 = if (arg0.trading) {
            if (arg0.state == 1) {
                !arg0.round_touched
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 36);
    }

    fun award(arg0: &mut MultiLottery, arg1: u64) {
        let v0 = next_prize(arg0.remaining, &arg0.prize_bps, arg0.round);
        arg0.remaining = arg0.remaining - v0;
        0x1::vector::push_back<u64>(&mut arg0.winners, arg1);
        0x1::vector::push_back<u64>(&mut arg0.prizes, v0);
        0x1::vector::push_back<bool>(&mut arg0.claimed, false);
        let v1 = 0x1::vector::borrow_mut<u64>(&mut arg0.tickets, arg1);
        *v1 = *v1 - 1;
        let v2 = *v1;
        arg0.total_tickets = arg0.total_tickets - 1;
        if (v2 == 0) {
            arg0.entries_with_tickets = arg0.entries_with_tickets - 1;
        };
        let v3 = RoundWon{
            lottery_id   : 0x2::object::id<MultiLottery>(arg0),
            round        : arg0.round,
            entry_index  : arg1,
            player       : *0x1::vector::borrow<address>(&arg0.players, arg1),
            tickets_left : v2,
        };
        record(arg0, 8, 0x1::bcs::to_bytes<RoundWon>(&v3));
        0x2::event::emit<RoundWon>(v3);
    }

    public fun buy_price(arg0: &MultiLottery, arg1: u64) : u64 {
        assert!(arg0.total_tickets > 0, 41);
        let v0 = (arg0.total_tickets as u128);
        ((((arg1 as u128) * (arg0.remaining as u128) + v0 - 1) / v0) as u64)
    }

    fun bytes_to_u256(arg0: &vector<u8>) : u256 {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 32) {
            let v2 = v0 << 8;
            v0 = v2 | (*0x1::vector::borrow<u8>(arg0, v1) as u256);
            v1 = v1 + 1;
        };
        v0
    }

    public fun chain_link(arg0: 0x2::object::ID, arg1: address, arg2: u64, arg3: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg3) == 64, 21);
        let v0 = 0x2::object::id_to_bytes(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, arg3);
        let v1 = b"FAIRLOTTERY_MULTI_V1/link/0";
        0x1::vector::append<u8>(&mut v1, v0);
        let v2 = b"FAIRLOTTERY_MULTI_V1/link/1";
        0x1::vector::append<u8>(&mut v2, v0);
        let v3 = 0x1::hash::sha3_256(v1);
        0x1::vector::append<u8>(&mut v3, 0x1::hash::sha3_256(v2));
        v3
    }

    public fun chain_link_seq(arg0: 0x2::object::ID, arg1: address, arg2: u64, arg3: u64, arg4: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg4) == 64, 21);
        let v0 = 0x2::object::id_to_bytes(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg3));
        0x1::vector::append<u8>(&mut v0, arg4);
        let v1 = b"FAIRLOTTERY_MULTI_V1/slink/0";
        0x1::vector::append<u8>(&mut v1, v0);
        let v2 = b"FAIRLOTTERY_MULTI_V1/slink/1";
        0x1::vector::append<u8>(&mut v2, v0);
        let v3 = 0x1::hash::sha3_256(v1);
        0x1::vector::append<u8>(&mut v3, 0x1::hash::sha3_256(v2));
        v3
    }

    public fun claim_prize(arg0: &mut MultiLottery, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        let (_, v1, v2) = take_prize(arg0, arg1);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.pool, v2), arg2), v1);
    }

    public fun claim_prize_flt(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        let (v0, _, v2) = take_prize(arg0, arg3);
        pay_entry(arg0, arg1, arg2, v0, v2, arg4);
    }

    public fun claim_timeout(arg0: &mut MultiLottery, arg1: &mut MultiDuel, arg2: &0x2::clock::Clock) {
        assert!(arg1.lottery_id == 0x2::object::id<MultiLottery>(arg0), 3);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let (v1, v2) = if (arg1.state == 0) {
            assert!(v0 > arg1.commit_deadline_ms, 7);
            (0x1::option::is_some<vector<u8>>(&arg1.commitment_a), 0x1::option::is_some<vector<u8>>(&arg1.commitment_b))
        } else {
            assert!(arg1.state == 1, 1);
            assert!(v0 > *0x1::option::borrow<u64>(&arg1.reveal_deadline_ms), 7);
            (0x1::option::is_some<vector<u8>>(&arg1.secret_a), 0x1::option::is_some<vector<u8>>(&arg1.secret_b))
        };
        let (v3, v4) = if (v1 && !v2) {
            (true, 1)
        } else if (!v1 && v2) {
            (false, 2)
        } else {
            (true, 3)
        };
        resolve(arg0, arg1, v3, v4, v0);
    }

    public fun commitment(arg0: &MultiDuel, arg1: bool, arg2: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg2) == 64, 21);
        let v0 = duel_context(arg0);
        let v1 = if (arg1) {
            0
        } else {
            1
        };
        commitment_of(&v0, v1, &arg2)
    }

    fun commitment_of(arg0: &vector<u8>, arg1: u8, arg2: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::push_back<u8>(&mut v0, arg1);
        0x1::vector::append<u8>(&mut v0, *arg2);
        let v1 = b"FAIRLOTTERY_MULTI_V1/commit/0";
        0x1::vector::append<u8>(&mut v1, v0);
        let v2 = b"FAIRLOTTERY_MULTI_V1/commit/1";
        0x1::vector::append<u8>(&mut v2, v0);
        let v3 = 0x1::hash::sha3_256(v1);
        0x1::vector::append<u8>(&mut v3, 0x1::hash::sha3_256(v2));
        v3
    }

    public fun create_flt_multi_lottery(arg0: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::GrantCap, arg2: u64, arg3: vector<u64>, arg4: u64, arg5: u64, arg6: u64, arg7: bool, arg8: &mut 0x2::tx_context::TxContext) {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_grant_cap(arg0, arg1);
        assert!(!arg7, 42);
        let v0 = new_lottery(arg2, arg3, arg4, arg5, arg6, false, 0, false, arg8);
        let v1 = FltKey{dummy_field: false};
        let v2 = FltPool{
            balance  : 0x2::balance::zero<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(),
            accounts : 0x1::vector::empty<0x2::object::ID>(),
        };
        0x2::dynamic_field::add<FltKey, FltPool>(&mut v0.id, v1, v2);
        0x2::transfer::share_object<MultiLottery>(v0);
    }

    public fun create_multi_lottery(arg0: u64, arg1: vector<u64>, arg2: u64, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        create_multi_lottery_ext(arg0, arg1, arg2, arg3, arg4, false, 0, false, arg5);
    }

    public fun create_multi_lottery_ext(arg0: u64, arg1: vector<u64>, arg2: u64, arg3: u64, arg4: u64, arg5: bool, arg6: u64, arg7: bool, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(!arg7, 42);
        0x2::transfer::share_object<MultiLottery>(new_lottery(arg0, arg1, arg2, arg3, arg4, arg5, arg6, false, arg8));
    }

    public fun current_round(arg0: &MultiLottery) : u64 {
        arg0.round
    }

    public fun delegate_of(arg0: &MultiLottery, arg1: u64) : address {
        *0x1::vector::borrow<address>(&arg0.delegates, arg1)
    }

    public fun destroy_duel(arg0: MultiDuel) {
        assert!(arg0.state == 2, 1);
        let MultiDuel {
            id                 : v0,
            lottery_id         : _,
            round              : _,
            entry_a            : _,
            entry_b            : _,
            weight_a           : _,
            weight_b           : _,
            state              : _,
            commitment_a       : _,
            commitment_b       : _,
            secret_a           : _,
            secret_b           : _,
            winner             : _,
            commit_deadline_ms : _,
            reveal_deadline_ms : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun duel_context(arg0: &MultiDuel) : vector<u8> {
        let v0 = 0x2::object::id_to_bytes(&arg0.lottery_id);
        let v1 = 0x2::object::id<MultiDuel>(arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::object::id_to_bytes(&v1));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg0.round));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg0.weight_a));
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg0.weight_b));
        v0
    }

    public fun duel_info(arg0: &MultiDuel) : (0x2::object::ID, u64, u64, u64, u64, u64, u8, 0x1::option::Option<u64>) {
        (arg0.lottery_id, arg0.round, arg0.entry_a, arg0.entry_b, arg0.weight_a, arg0.weight_b, arg0.state, arg0.winner)
    }

    public fun entry_seq(arg0: &MultiLottery, arg1: u64) : u64 {
        let v0 = StrictKey{dummy_field: false};
        *0x1::vector::borrow<u64>(0x2::dynamic_field::borrow<StrictKey, vector<u64>>(&arg0.id, v0), arg1)
    }

    public fun event_log(arg0: &MultiLottery) : (vector<u8>, u64) {
        (arg0.log_hash, arg0.log_len)
    }

    fun fold(arg0: &vector<u8>, arg1: u64, arg2: u8, arg3: &vector<u8>) : vector<u8> {
        let v0 = *arg0;
        0x1::vector::append<u8>(&mut v0, 0x1::bcs::to_bytes<u64>(&arg1));
        0x1::vector::push_back<u8>(&mut v0, arg2);
        0x1::vector::append<u8>(&mut v0, *arg3);
        let v1 = b"FAIRLOTTERY_MULTI_V1/log/0";
        0x1::vector::append<u8>(&mut v1, v0);
        let v2 = b"FAIRLOTTERY_MULTI_V1/log/1";
        0x1::vector::append<u8>(&mut v2, v0);
        let v3 = 0x1::hash::sha3_256(v1);
        0x1::vector::append<u8>(&mut v3, 0x1::hash::sha3_256(v2));
        v3
    }

    public fun head_of(arg0: &MultiLottery, arg1: u64) : vector<u8> {
        *0x1::vector::borrow<vector<u8>>(&arg0.heads, arg1)
    }

    public fun is_chained(arg0: &MultiLottery) : bool {
        arg0.chained
    }

    public fun is_flt(arg0: &MultiLottery) : bool {
        let v0 = FltKey{dummy_field: false};
        0x2::dynamic_field::exists_<FltKey>(&arg0.id, v0)
    }

    public fun is_strict(arg0: &MultiLottery) : bool {
        let v0 = StrictKey{dummy_field: false};
        0x2::dynamic_field::exists_<StrictKey>(&arg0.id, v0)
    }

    public(friend) fun join_unchecked(arg0: &mut MultiLottery, arg1: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg2: u64, arg3: vector<u8>, arg4: &mut 0x2::tx_context::TxContext) : u64 {
        assert_trading(arg0);
        assert!(arg2 > 0, 2);
        if (arg0.chained) {
            assert!(0x1::vector::length<u8>(&arg3) == 64, 19);
        } else {
            assert!(0x1::vector::is_empty<u8>(&arg3), 35);
        };
        let v0 = buy_price(arg0, arg2);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.pool, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(arg1, v0, arg4)));
        arg0.remaining = arg0.remaining + v0;
        let v1 = 0x2::tx_context::sender(arg4);
        let v2 = push_entry(arg0, arg2, arg3, v1, v1);
        let v3 = TicketsTraded{
            lottery_id    : 0x2::object::id<MultiLottery>(arg0),
            entry_index   : v2,
            bought        : arg2,
            sold          : 0,
            amount        : v0,
            tickets_after : arg2,
        };
        record(arg0, 3, 0x1::bcs::to_bytes<TicketsTraded>(&v3));
        0x2::event::emit<TicketsTraded>(v3);
        v2
    }

    public fun link_index(arg0: &MultiLottery, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.links, arg1)
    }

    fun load_round(arg0: &mut MultiLottery, arg1: u64) {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<address>(&arg0.players)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.tickets, v1);
            *0x1::vector::borrow_mut<u64>(&mut arg0.weight, v1) = v2;
            *0x1::vector::borrow_mut<bool>(&mut arg0.busy, v1) = false;
            if (v2 > 0) {
                v0 = v0 + 1;
            };
            v1 = v1 + 1;
        };
        arg0.alive = v0;
        arg0.round_began_ms = arg1;
        arg0.round_touched = false;
        let v3 = RoundStarted{
            lottery_id    : 0x2::object::id<MultiLottery>(arg0),
            round         : arg0.round,
            entries_alive : v0,
        };
        record(arg0, 5, 0x1::bcs::to_bytes<RoundStarted>(&v3));
        0x2::event::emit<RoundStarted>(v3);
    }

    public fun log_start() : vector<u8> {
        x"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
    }

    public fun log_step(arg0: vector<u8>, arg1: u64, arg2: u8, arg3: vector<u8>) : vector<u8> {
        assert!(0x1::vector::length<u8>(&arg0) == 64, 21);
        fold(&arg0, arg1, arg2, &arg3)
    }

    fun mark_settled(arg0: &mut MultiLottery, arg1: u64, arg2: u64) {
        let v0 = RestKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<RestKey>(&arg0.id, v0)) {
            let v1 = RestKey{dummy_field: false};
            0x2::dynamic_field::add<RestKey, vector<u64>>(&mut arg0.id, v1, vector[]);
        };
        let v2 = RestKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<RestKey, vector<u64>>(&mut arg0.id, v2);
        while (0x1::vector::length<u64>(v3) <= arg1) {
            0x1::vector::push_back<u64>(v3, 0);
        };
        *0x1::vector::borrow_mut<u64>(v3, arg1) = arg2;
    }

    fun new_lottery(arg0: u64, arg1: vector<u64>, arg2: u64, arg3: u64, arg4: u64, arg5: bool, arg6: u64, arg7: bool, arg8: &mut 0x2::tx_context::TxContext) : MultiLottery {
        assert!(arg0 >= 100000000, 2);
        assert!(arg6 <= 604800000, 1);
        assert!(!arg5 || arg6 >= 60000, 1);
        let v0 = if (arg5) {
            arg6
        } else {
            0
        };
        assert!(arg2 >= 60000 && arg2 <= 604800000, 1);
        assert!(arg3 >= 60000 && arg3 <= 604800000, 1);
        assert!(valid_prizes(&arg1), 30);
        assert!(arg4 <= 0x2::tx_context::epoch_timestamp_ms(arg8) + 691200000, 1);
        let v1 = MultiLottery{
            id                       : 0x2::object::new(arg8),
            creator                  : 0x2::tx_context::sender(arg8),
            pool                     : 0x2::balance::zero<0x2::sui::SUI>(),
            state                    : 0,
            ticket_price             : arg0,
            prize_bps                : arg1,
            commit_timeout_ms        : arg2,
            reveal_timeout_ms        : arg3,
            registration_deadline_ms : arg4,
            players                  : vector[],
            tickets                  : vector[],
            withdrawn                : vector[],
            total_tickets            : 0,
            entries_with_tickets     : 0,
            round                    : 0,
            weight                   : vector[],
            busy                     : vector[],
            alive                    : 0,
            winners                  : vector[],
            prizes                   : vector[],
            claimed                  : vector[],
            remaining                : 0,
            chained                  : arg7,
            heads                    : vector[],
            links                    : vector[],
            trading                  : arg5,
            trade_window_ms          : v0,
            round_began_ms           : 0,
            round_touched            : false,
            delegates                : vector[],
            log_hash                 : x"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
            log_len                  : 0,
        };
        let v2 = MultiLotteryCreated{
            lottery_id   : 0x2::object::id<MultiLottery>(&v1),
            creator      : v1.creator,
            ticket_price : arg0,
            prize_bps    : v1.prize_bps,
        };
        let v3 = &mut v1;
        record(v3, 0, 0x1::bcs::to_bytes<MultiLotteryCreated>(&v2));
        0x2::event::emit<MultiLotteryCreated>(v2);
        v1
    }

    fun next_prize(arg0: u64, arg1: &vector<u64>, arg2: u64) : u64 {
        let v0 = 0x1::vector::length<u64>(arg1);
        if (arg2 + 1 == v0) {
            return arg0
        };
        let v1 = 0;
        while (arg2 < v0) {
            v1 = v1 + *0x1::vector::borrow<u64>(arg1, arg2);
            arg2 = arg2 + 1;
        };
        ((((arg0 as u128) * (*0x1::vector::borrow<u64>(arg1, arg2) as u128) + (v1 as u128) - 1) / (v1 as u128)) as u64)
    }

    fun only_alive(arg0: &MultiLottery) : u64 {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.weight)) {
            if (*0x1::vector::borrow<u64>(&arg0.weight, v0) > 0) {
                return v0
            };
            v0 = v0 + 1;
        };
        abort 1
    }

    public fun open_duel(arg0: &mut MultiLottery, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(arg0.state == 1, 1);
        let v0 = 0x2::clock::timestamp_ms(arg3);
        assert!(v0 >= arg0.round_began_ms + arg0.trade_window_ms, 37);
        assert!(arg1 != arg2, 6);
        let v1 = 0x1::vector::length<address>(&arg0.players);
        assert!(arg1 < v1 && arg2 < v1, 4);
        let v2 = *0x1::vector::borrow<u64>(&arg0.weight, arg1);
        let v3 = *0x1::vector::borrow<u64>(&arg0.weight, arg2);
        assert!(v2 > 0 && v3 > 0, 5);
        assert!(!*0x1::vector::borrow<bool>(&arg0.busy, arg1) && !*0x1::vector::borrow<bool>(&arg0.busy, arg2), 5);
        if (arg0.chained) {
            assert!(v0 >= rest_until(arg0, arg1) && v0 >= rest_until(arg0, arg2), 38);
        };
        *0x1::vector::borrow_mut<bool>(&mut arg0.busy, arg1) = true;
        *0x1::vector::borrow_mut<bool>(&mut arg0.busy, arg2) = true;
        arg0.round_touched = true;
        let (v4, v5) = if (arg0.chained) {
            (1, 0x1::option::some<u64>(v0 + arg0.reveal_timeout_ms))
        } else {
            (0, 0x1::option::none<u64>())
        };
        let v6 = MultiDuel{
            id                 : 0x2::object::new(arg4),
            lottery_id         : 0x2::object::id<MultiLottery>(arg0),
            round              : arg0.round,
            entry_a            : arg1,
            entry_b            : arg2,
            weight_a           : v2,
            weight_b           : v3,
            state              : v4,
            commitment_a       : 0x1::option::none<vector<u8>>(),
            commitment_b       : 0x1::option::none<vector<u8>>(),
            secret_a           : 0x1::option::none<vector<u8>>(),
            secret_b           : 0x1::option::none<vector<u8>>(),
            winner             : 0x1::option::none<u64>(),
            commit_deadline_ms : v0 + arg0.commit_timeout_ms,
            reveal_deadline_ms : v5,
        };
        let v7 = 0x2::object::id<MultiDuel>(&v6);
        let v8 = MultiDuelOpened{
            lottery_id : 0x2::object::id<MultiLottery>(arg0),
            duel_id    : v7,
            round      : arg0.round,
            entry_a    : arg1,
            entry_b    : arg2,
            weight_a   : v2,
            weight_b   : v3,
        };
        record(arg0, 6, 0x1::bcs::to_bytes<MultiDuelOpened>(&v8));
        0x2::event::emit<MultiDuelOpened>(v8);
        0x2::transfer::share_object<MultiDuel>(v6);
        v7
    }

    fun pay_entry(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(account_of(arg0, arg3) == 0x2::object::id<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account>(arg2), 39);
        let v0 = MultiGame{dummy_field: false};
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::pay_to_account<MultiGame>(v0, arg1, arg2, 0x2::coin::from_balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(0x2::balance::split<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(&mut pool_mut(arg0).balance, arg4), arg5));
    }

    fun pool_mut(arg0: &mut MultiLottery) : &mut FltPool {
        let v0 = FltKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<FltKey, FltPool>(&mut arg0.id, v0)
    }

    public fun pool_value(arg0: &MultiLottery) : u64 {
        if (is_flt(arg0)) {
            let v1 = FltKey{dummy_field: false};
            0x2::balance::value<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(&0x2::dynamic_field::borrow<FltKey, FltPool>(&arg0.id, v1).balance)
        } else {
            0x2::balance::value<0x2::sui::SUI>(&arg0.pool)
        }
    }

    public fun pot(arg0: &MultiLottery) : u64 {
        let v0 = arg0.remaining;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0.prizes)) {
            v0 = v0 + *0x1::vector::borrow<u64>(&arg0.prizes, v1);
            v1 = v1 + 1;
        };
        v0
    }

    public fun prize_amount(arg0: &MultiLottery, arg1: u64) : u64 {
        assert!(arg1 < 0x1::vector::length<u64>(&arg0.prize_bps), 40);
        let v0 = 0x1::vector::length<u64>(&arg0.prizes);
        if (arg1 < v0) {
            return *0x1::vector::borrow<u64>(&arg0.prizes, arg1)
        };
        let v1 = arg0.remaining;
        let v2;
        loop {
            v2 = next_prize(v1, &arg0.prize_bps, v0);
            if (v0 == arg1) {
                break
            };
            v1 = v1 - v2;
            v0 = v0 + 1;
        };
        v2
    }

    public fun prize_count(arg0: &MultiLottery) : u64 {
        0x1::vector::length<u64>(&arg0.prize_bps)
    }

    fun push_entry(arg0: &mut MultiLottery, arg1: u64, arg2: vector<u8>, arg3: address, arg4: address) : u64 {
        assert!(0x1::vector::length<address>(&arg0.players) < 1000, 31);
        let v0 = 0x1::vector::length<address>(&arg0.players);
        0x1::vector::push_back<address>(&mut arg0.players, arg3);
        0x1::vector::push_back<u64>(&mut arg0.tickets, arg1);
        0x1::vector::push_back<bool>(&mut arg0.withdrawn, false);
        let v1 = if (arg0.state == 1) {
            arg1
        } else {
            0
        };
        0x1::vector::push_back<u64>(&mut arg0.weight, v1);
        0x1::vector::push_back<bool>(&mut arg0.busy, false);
        0x1::vector::push_back<vector<u8>>(&mut arg0.heads, arg2);
        0x1::vector::push_back<u64>(&mut arg0.links, 0);
        0x1::vector::push_back<address>(&mut arg0.delegates, arg4);
        arg0.total_tickets = arg0.total_tickets + arg1;
        arg0.entries_with_tickets = arg0.entries_with_tickets + 1;
        if (arg0.state == 1) {
            arg0.alive = arg0.alive + 1;
        };
        let v2 = EntryRegistered{
            lottery_id  : 0x2::object::id<MultiLottery>(arg0),
            entry_index : v0,
            player      : arg3,
            tickets     : arg1,
            head        : arg2,
        };
        record(arg0, 1, 0x1::bcs::to_bytes<EntryRegistered>(&v2));
        0x2::event::emit<EntryRegistered>(v2);
        if (is_strict(arg0)) {
            let v3 = 0;
            let v4 = 0;
            while (v4 < v0) {
                if (*0x1::vector::borrow<address>(&arg0.players, v4) == arg3) {
                    v3 = v3 + 1;
                };
                v4 = v4 + 1;
            };
            let v5 = StrictKey{dummy_field: false};
            0x1::vector::push_back<u64>(0x2::dynamic_field::borrow_mut<StrictKey, vector<u64>>(&mut arg0.id, v5), v3);
            let v6 = StrictEntrySeq{
                lottery_id  : 0x2::object::id<MultiLottery>(arg0),
                entry_index : v0,
                owner       : arg3,
                seq         : v3,
            };
            record(arg0, 10, 0x1::bcs::to_bytes<StrictEntrySeq>(&v6));
            0x2::event::emit<StrictEntrySeq>(v6);
        };
        v0
    }

    fun record(arg0: &mut MultiLottery, arg1: u8, arg2: vector<u8>) {
        arg0.log_hash = fold(&arg0.log_hash, arg0.log_len, arg1, &arg2);
        arg0.log_len = arg0.log_len + 1;
    }

    public fun register(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : u64 {
        assert_registration_open(arg0, arg3);
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, 0x2::tx_context::sender(arg4));
        register_unchecked(arg0, arg2, arg4)
    }

    public fun register_chained(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: 0x2::coin::Coin<0x2::sui::SUI>, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : u64 {
        assert_registration_open(arg0, arg4);
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, 0x2::tx_context::sender(arg5));
        register_chained_unchecked(arg0, arg2, arg3, arg5)
    }

    public(friend) fun register_chained_unchecked(arg0: &mut MultiLottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg0.chained && !is_flt(arg0), 35);
        assert!(0x1::vector::length<u8>(&arg2) == 64, 19);
        register_internal(arg0, arg1, arg2, arg3)
    }

    public fun register_flt(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(is_flt(arg0), 35);
        assert!(arg0.state == 0, 1);
        assert_registration_open(arg0, arg5);
        assert!(arg3 > 0, 2);
        if (arg0.chained) {
            assert!(0x1::vector::length<u8>(&arg4) == 64, 19);
        } else {
            assert!(0x1::vector::is_empty<u8>(&arg4), 35);
        };
        let v0 = arg3 * arg0.ticket_price;
        let v1 = MultiGame{dummy_field: false};
        let v2 = pool_mut(arg0);
        0x2::balance::join<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(&mut v2.balance, 0x2::coin::into_balance<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::FLT>(0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::stake_for_game<MultiGame>(v1, arg1, arg2, v0, arg6)));
        0x1::vector::push_back<0x2::object::ID>(&mut v2.accounts, 0x2::object::id<0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account>(arg2));
        arg0.remaining = arg0.remaining + v0;
        push_entry(arg0, arg3, arg4, 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::owner(arg2), 0x2::tx_context::sender(arg6))
    }

    fun register_internal(arg0: &mut MultiLottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: vector<u8>, arg3: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg0.state == 0, 1);
        let v0 = 0x2::coin::value<0x2::sui::SUI>(&arg1);
        assert!(v0 >= arg0.ticket_price && v0 % arg0.ticket_price == 0, 2);
        let v1 = v0 / arg0.ticket_price;
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.pool, 0x2::coin::into_balance<0x2::sui::SUI>(arg1));
        arg0.remaining = arg0.remaining + v0;
        let v2 = 0x2::tx_context::sender(arg3);
        push_entry(arg0, v1, arg2, v2, v2)
    }

    public(friend) fun register_unchecked(arg0: &mut MultiLottery, arg1: 0x2::coin::Coin<0x2::sui::SUI>, arg2: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(!arg0.chained && !is_flt(arg0), 35);
        register_internal(arg0, arg1, b"", arg2)
    }

    public fun remaining(arg0: &MultiLottery) : u64 {
        arg0.remaining
    }

    fun resolve(arg0: &mut MultiLottery, arg1: &mut MultiDuel, arg2: bool, arg3: u8, arg4: u64) {
        assert!(arg1.state != 2, 1);
        assert!(arg0.state == 1 && arg1.round == arg0.round, 1);
        arg1.state = 2;
        let (v0, v1) = if (arg2) {
            (arg1.entry_a, arg1.entry_b)
        } else {
            (arg1.entry_b, arg1.entry_a)
        };
        arg1.winner = 0x1::option::some<u64>(v0);
        let v2 = 0x1::vector::borrow_mut<u64>(&mut arg0.weight, v0);
        *v2 = *v2 + *0x1::vector::borrow<u64>(&arg0.weight, v1);
        *0x1::vector::borrow_mut<u64>(&mut arg0.weight, v1) = 0;
        *0x1::vector::borrow_mut<bool>(&mut arg0.busy, v0) = false;
        *0x1::vector::borrow_mut<bool>(&mut arg0.busy, v1) = false;
        if (arg0.chained && !is_strict(arg0)) {
            mark_settled(arg0, v0, arg4);
        };
        arg0.alive = arg0.alive - 1;
        let v3 = MultiDuelSettled{
            lottery_id   : arg1.lottery_id,
            duel_id      : 0x2::object::id<MultiDuel>(arg1),
            round        : arg1.round,
            entry_a      : arg1.entry_a,
            entry_b      : arg1.entry_b,
            weight_a     : arg1.weight_a,
            weight_b     : arg1.weight_b,
            commitment_a : arg1.commitment_a,
            commitment_b : arg1.commitment_b,
            secret_a     : arg1.secret_a,
            secret_b     : arg1.secret_b,
            winner       : v0,
            reason       : arg3,
        };
        record(arg0, 7, 0x1::bcs::to_bytes<MultiDuelSettled>(&v3));
        0x2::event::emit<MultiDuelSettled>(v3);
        settle_rounds(arg0, arg4);
    }

    public fun rest_ms() : u64 {
        15000
    }

    public fun rest_until(arg0: &MultiLottery, arg1: u64) : u64 {
        let v0 = settled_at(arg0, arg1);
        let v1 = if (v0 > arg0.round_began_ms) {
            v0
        } else {
            arg0.round_began_ms
        };
        if (is_strict(arg0)) {
            v1
        } else {
            v1 + 15000
        }
    }

    public fun reveal_secret(arg0: &mut MultiLottery, arg1: &mut MultiDuel, arg2: bool, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg1.lottery_id == 0x2::object::id<MultiLottery>(arg0), 3);
        assert!(arg1.state == 1, 1);
        assert!(0x1::vector::length<u8>(&arg3) == 64, 21);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 <= *0x1::option::borrow<u64>(&arg1.reveal_deadline_ms), 23);
        let v1 = if (arg2) {
            arg1.entry_a
        } else {
            arg1.entry_b
        };
        if (!arg0.chained) {
            assert!(acts_for(arg0, v1, 0x2::tx_context::sender(arg5)), 4);
        };
        let v2 = duel_context(arg1);
        if (arg2) {
            assert!(0x1::option::is_none<vector<u8>>(&arg1.secret_a), 22);
        } else {
            assert!(0x1::option::is_none<vector<u8>>(&arg1.secret_b), 22);
        };
        if (arg0.chained) {
            let v3 = *0x1::vector::borrow<u64>(&arg0.links, v1) + 1;
            let v4 = if (is_strict(arg0)) {
                chain_link_seq(0x2::object::id<MultiLottery>(arg0), *0x1::vector::borrow<address>(&arg0.players, v1), entry_seq(arg0, v1), v3, arg3)
            } else {
                chain_link(0x2::object::id<MultiLottery>(arg0), *0x1::vector::borrow<address>(&arg0.players, v1), v3, arg3)
            };
            assert!(v4 == *0x1::vector::borrow<vector<u8>>(&arg0.heads, v1), 21);
            *0x1::vector::borrow_mut<vector<u8>>(&mut arg0.heads, v1) = arg3;
            *0x1::vector::borrow_mut<u64>(&mut arg0.links, v1) = v3;
        } else {
            let (v5, v6) = if (arg2) {
                (0, &arg1.commitment_a)
            } else {
                (1, &arg1.commitment_b)
            };
            assert!(commitment_of(&v2, v5, &arg3) == *0x1::option::borrow<vector<u8>>(v6), 21);
        };
        if (arg2) {
            arg1.secret_a = 0x1::option::some<vector<u8>>(arg3);
        } else {
            arg1.secret_b = 0x1::option::some<vector<u8>>(arg3);
        };
        if (0x1::option::is_some<vector<u8>>(&arg1.secret_a) && 0x1::option::is_some<vector<u8>>(&arg1.secret_b)) {
            let v7 = b"FAIRLOTTERY_MULTI_V1/draw";
            0x1::vector::append<u8>(&mut v7, v2);
            0x1::vector::append<u8>(&mut v7, *0x1::option::borrow<vector<u8>>(&arg1.secret_a));
            0x1::vector::append<u8>(&mut v7, *0x1::option::borrow<vector<u8>>(&arg1.secret_b));
            let v8 = 0x1::hash::sha3_256(v7);
            let v9 = bytes_to_u256(&v8) % ((arg1.weight_a as u256) + (arg1.weight_b as u256)) < (arg1.weight_a as u256);
            resolve(arg0, arg1, v9, 0, v0);
        };
    }

    public fun sell_tickets(arg0: &mut MultiLottery, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert_trading(arg0);
        assert!(arg1 < 0x1::vector::length<address>(&arg0.players), 4);
        let v0 = *0x1::vector::borrow<address>(&arg0.players, arg1);
        assert!(v0 == 0x2::tx_context::sender(arg4), 4);
        let v1 = *0x1::vector::borrow<u64>(&arg0.tickets, arg1);
        assert!(arg2 > 0 && arg2 <= v1, 34);
        assert!(arg0.total_tickets - arg2 >= 0x1::vector::length<u64>(&arg0.prize_bps) - arg0.round, 34);
        let v2 = sell_value(arg0, arg2);
        arg0.remaining = arg0.remaining - v2;
        let v3 = v1 - arg2;
        *0x1::vector::borrow_mut<u64>(&mut arg0.tickets, arg1) = v3;
        *0x1::vector::borrow_mut<u64>(&mut arg0.weight, arg1) = v3;
        arg0.total_tickets = arg0.total_tickets - arg2;
        if (v3 == 0) {
            arg0.entries_with_tickets = arg0.entries_with_tickets - 1;
            arg0.alive = arg0.alive - 1;
        };
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.pool, v2), arg4), v0);
        let v4 = TicketsTraded{
            lottery_id    : 0x2::object::id<MultiLottery>(arg0),
            entry_index   : arg1,
            bought        : 0,
            sold          : arg2,
            amount        : v2,
            tickets_after : v3,
        };
        record(arg0, 3, 0x1::bcs::to_bytes<TicketsTraded>(&v4));
        0x2::event::emit<TicketsTraded>(v4);
        settle_rounds(arg0, 0x2::clock::timestamp_ms(arg3));
    }

    public fun sell_value(arg0: &MultiLottery, arg1: u64) : u64 {
        assert!(arg0.total_tickets > 0, 41);
        (((arg1 as u128) * (arg0.remaining as u128) / (arg0.total_tickets as u128)) as u64)
    }

    public fun set_chain_head(arg0: &mut MultiLottery, arg1: u64, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        assert!(arg0.chained && !is_strict(arg0), 35);
        assert!(arg1 < 0x1::vector::length<address>(&arg0.players), 4);
        assert!(acts_for(arg0, arg1, 0x2::tx_context::sender(arg3)), 4);
        assert!(!*0x1::vector::borrow<bool>(&arg0.busy, arg1), 5);
        assert!(0x1::vector::length<u8>(&arg2) == 64, 19);
        *0x1::vector::borrow_mut<vector<u8>>(&mut arg0.heads, arg1) = arg2;
        let v0 = ChainHeadSet{
            lottery_id  : 0x2::object::id<MultiLottery>(arg0),
            entry_index : arg1,
            link_index  : *0x1::vector::borrow<u64>(&arg0.links, arg1),
            head        : arg2,
        };
        record(arg0, 4, 0x1::bcs::to_bytes<ChainHeadSet>(&v0));
        0x2::event::emit<ChainHeadSet>(v0);
    }

    public fun set_delegate(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: u64, arg3: address, arg4: &0x2::tx_context::TxContext) {
        0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::assert_pq_key(arg1, arg3);
        set_delegate_unchecked(arg0, arg2, arg3, arg4);
    }

    public(friend) fun set_delegate_unchecked(arg0: &mut MultiLottery, arg1: u64, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert!(arg1 < 0x1::vector::length<address>(&arg0.players), 4);
        assert!(*0x1::vector::borrow<address>(&arg0.players, arg1) == 0x2::tx_context::sender(arg3), 4);
        *0x1::vector::borrow_mut<address>(&mut arg0.delegates, arg1) = arg2;
        let v0 = EntryDelegateSet{
            lottery_id  : 0x2::object::id<MultiLottery>(arg0),
            entry_index : arg1,
            delegate    : arg2,
        };
        record(arg0, 11, 0x1::bcs::to_bytes<EntryDelegateSet>(&v0));
        0x2::event::emit<EntryDelegateSet>(v0);
    }

    fun settle_rounds(arg0: &mut MultiLottery, arg1: u64) {
        while (arg0.state == 1 && arg0.alive == 1) {
            let v0 = only_alive(arg0);
            award(arg0, v0);
            if (arg0.round + 1 == 0x1::vector::length<u64>(&arg0.prize_bps)) {
                arg0.state = 2;
                continue
            };
            arg0.round = arg0.round + 1;
            load_round(arg0, arg1);
        };
    }

    fun settled_at(arg0: &MultiLottery, arg1: u64) : u64 {
        let v0 = RestKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<RestKey>(&arg0.id, v0)) {
            return 0
        };
        let v1 = RestKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<RestKey, vector<u64>>(&arg0.id, v1);
        if (arg1 < 0x1::vector::length<u64>(v2)) {
            *0x1::vector::borrow<u64>(v2, arg1)
        } else {
            0
        }
    }

    public fun start(arg0: &mut MultiLottery, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.creator, 0);
        start_internal(arg0, 0x2::clock::timestamp_ms(arg1));
    }

    public fun start_after_deadline(arg0: &mut MultiLottery, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        assert!(v0 > arg0.registration_deadline_ms, 26);
        start_internal(arg0, v0);
    }

    fun start_internal(arg0: &mut MultiLottery, arg1: u64) {
        assert!(arg0.state == 0, 1);
        assert!(arg0.entries_with_tickets >= 2, 34);
        assert!(arg0.total_tickets >= 0x1::vector::length<u64>(&arg0.prize_bps), 34);
        arg0.state = 1;
        load_round(arg0, arg1);
        settle_rounds(arg0, arg1);
    }

    public fun state(arg0: &MultiLottery) : u8 {
        arg0.state
    }

    public fun submit_commitment(arg0: &MultiLottery, arg1: &mut MultiDuel, arg2: bool, arg3: vector<u8>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert!(arg1.lottery_id == 0x2::object::id<MultiLottery>(arg0), 3);
        assert!(!arg0.chained, 35);
        assert!(arg1.state == 0, 1);
        assert!(0x1::vector::length<u8>(&arg3) == 64, 19);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        assert!(v0 <= arg1.commit_deadline_ms, 23);
        let v1 = if (arg2) {
            arg1.entry_a
        } else {
            arg1.entry_b
        };
        assert!(acts_for(arg0, v1, 0x2::tx_context::sender(arg5)), 4);
        if (arg2) {
            assert!(0x1::option::is_none<vector<u8>>(&arg1.commitment_a), 20);
            arg1.commitment_a = 0x1::option::some<vector<u8>>(arg3);
        } else {
            assert!(0x1::option::is_none<vector<u8>>(&arg1.commitment_b), 20);
            arg1.commitment_b = 0x1::option::some<vector<u8>>(arg3);
        };
        if (0x1::option::is_some<vector<u8>>(&arg1.commitment_a) && 0x1::option::is_some<vector<u8>>(&arg1.commitment_b)) {
            arg1.state = 1;
            arg1.reveal_deadline_ms = 0x1::option::some<u64>(v0 + arg0.reveal_timeout_ms);
        };
    }

    fun take_prize(arg0: &mut MultiLottery, arg1: u64) : (u64, address, u64) {
        assert!(arg1 < 0x1::vector::length<u64>(&arg0.winners), 32);
        let v0 = *0x1::vector::borrow<u64>(&arg0.winners, arg1);
        let v1 = *0x1::vector::borrow<address>(&arg0.players, v0);
        assert!(!*0x1::vector::borrow<bool>(&arg0.claimed, arg1), 33);
        *0x1::vector::borrow_mut<bool>(&mut arg0.claimed, arg1) = true;
        let v2 = *0x1::vector::borrow<u64>(&arg0.prizes, arg1);
        let v3 = MultiPrizeClaimed{
            lottery_id : 0x2::object::id<MultiLottery>(arg0),
            round      : arg1,
            player     : v1,
            amount     : v2,
        };
        record(arg0, 9, 0x1::bcs::to_bytes<MultiPrizeClaimed>(&v3));
        0x2::event::emit<MultiPrizeClaimed>(v3);
        (v0, v1, v2)
    }

    public fun tickets_of(arg0: &MultiLottery, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.tickets, arg1)
    }

    public fun top_up(arg0: &mut MultiLottery, arg1: u64, arg2: &mut 0x2::coin::Coin<0x2::sui::SUI>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert_trading(arg0);
        assert!(arg3 > 0, 2);
        assert!(arg1 < 0x1::vector::length<address>(&arg0.players), 4);
        assert!(*0x1::vector::borrow<address>(&arg0.players, arg1) == 0x2::tx_context::sender(arg4), 4);
        assert!(!*0x1::vector::borrow<bool>(&arg0.withdrawn, arg1), 5);
        let v0 = buy_price(arg0, arg3);
        0x2::balance::join<0x2::sui::SUI>(&mut arg0.pool, 0x2::coin::into_balance<0x2::sui::SUI>(0x2::coin::split<0x2::sui::SUI>(arg2, v0, arg4)));
        arg0.remaining = arg0.remaining + v0;
        let v1 = 0x1::vector::borrow_mut<u64>(&mut arg0.tickets, arg1);
        let v2 = *v1;
        *v1 = v2 + arg3;
        let v3 = *v1;
        *0x1::vector::borrow_mut<u64>(&mut arg0.weight, arg1) = v3;
        arg0.total_tickets = arg0.total_tickets + arg3;
        if (v2 == 0) {
            arg0.entries_with_tickets = arg0.entries_with_tickets + 1;
            arg0.alive = arg0.alive + 1;
        };
        let v4 = TicketsTraded{
            lottery_id    : 0x2::object::id<MultiLottery>(arg0),
            entry_index   : arg1,
            bought        : arg3,
            sold          : 0,
            amount        : v0,
            tickets_after : v3,
        };
        record(arg0, 3, 0x1::bcs::to_bytes<TicketsTraded>(&v4));
        0x2::event::emit<TicketsTraded>(v4);
    }

    public fun total_tickets(arg0: &MultiLottery) : u64 {
        arg0.total_tickets
    }

    public fun trading_open(arg0: &MultiLottery) : bool {
        if (arg0.trading) {
            if (arg0.state == 1) {
                !arg0.round_touched
            } else {
                false
            }
        } else {
            false
        }
    }

    fun valid_prizes(arg0: &vector<u64>) : bool {
        let v0 = 0x1::vector::length<u64>(arg0);
        if (v0 == 0 || v0 > 50) {
            return false
        };
        let v1 = 0;
        let v2 = 0;
        while (v2 < v0) {
            let v3 = *0x1::vector::borrow<u64>(arg0, v2);
            if (v3 == 0) {
                return false
            };
            if (v2 > 0 && v3 > *0x1::vector::borrow<u64>(arg0, v2 - 1)) {
                return false
            };
            v1 = v1 + v3;
            v2 = v2 + 1;
        };
        v1 == 10000
    }

    public fun weight_of(arg0: &MultiLottery, arg1: u64) : u64 {
        *0x1::vector::borrow<u64>(&arg0.weight, arg1)
    }

    public fun winners(arg0: &MultiLottery) : vector<u64> {
        arg0.winners
    }

    fun withdraw_entry(arg0: &mut MultiLottery, arg1: u64, arg2: bool, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) : u64 {
        assert!(arg0.state == 0, 1);
        assert!(0x2::clock::timestamp_ms(arg3) > arg0.registration_deadline_ms, 26);
        assert!(arg1 < 0x1::vector::length<address>(&arg0.players), 4);
        assert!(arg2 && acts_for(arg0, arg1, 0x2::tx_context::sender(arg4)) || *0x1::vector::borrow<address>(&arg0.players, arg1) == 0x2::tx_context::sender(arg4), 4);
        assert!(!*0x1::vector::borrow<bool>(&arg0.withdrawn, arg1), 5);
        let v0 = *0x1::vector::borrow<u64>(&arg0.tickets, arg1);
        *0x1::vector::borrow_mut<bool>(&mut arg0.withdrawn, arg1) = true;
        *0x1::vector::borrow_mut<u64>(&mut arg0.tickets, arg1) = 0;
        arg0.total_tickets = arg0.total_tickets - v0;
        arg0.entries_with_tickets = arg0.entries_with_tickets - 1;
        let v1 = v0 * arg0.ticket_price;
        arg0.remaining = arg0.remaining - v1;
        let v2 = EntryWithdrawn{
            lottery_id  : 0x2::object::id<MultiLottery>(arg0),
            entry_index : arg1,
            refund      : v1,
        };
        record(arg0, 2, 0x1::bcs::to_bytes<EntryWithdrawn>(&v2));
        0x2::event::emit<EntryWithdrawn>(v2);
        v1
    }

    public fun withdraw_registration(arg0: &mut MultiLottery, arg1: u64, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(!is_flt(arg0), 35);
        let v0 = withdraw_entry(arg0, arg1, false, arg2, arg3);
        0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(0x2::coin::from_balance<0x2::sui::SUI>(0x2::balance::split<0x2::sui::SUI>(&mut arg0.pool, v0), arg3), 0x2::tx_context::sender(arg3));
    }

    public fun withdraw_registration_flt(arg0: &mut MultiLottery, arg1: &0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Mint, arg2: &mut 0xea2c2ef441e7efeffa1d8c8fa47815ad81ee93f34aa4cebec84e128421efcbbc::flt::Account, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(is_flt(arg0), 35);
        let v0 = withdraw_entry(arg0, arg3, true, arg4, arg5);
        pay_entry(arg0, arg1, arg2, arg3, v0, arg5);
    }

    // decompiled from Move bytecode v7
}

