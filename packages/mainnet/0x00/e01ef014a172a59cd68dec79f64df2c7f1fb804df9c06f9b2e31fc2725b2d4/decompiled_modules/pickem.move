module 0xe01ef014a172a59cd68dec79f64df2c7f1fb804df9c06f9b2e31fc2725b2d4::pickem {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Contest<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        paused: bool,
        treasury: address,
        entry_fee: u64,
        lock_times_ms: vector<u64>,
        entrants: 0x2::table::Table<address, u64>,
    }

    struct ContestCreated has copy, drop {
        contest_id: 0x2::object::ID,
        coin_type: 0x1::ascii::String,
        treasury: address,
        entry_fee: u64,
        lock_times_ms: vector<u64>,
    }

    struct Joined has copy, drop {
        contest_id: 0x2::object::ID,
        player: address,
        fee: u64,
        entrants: u64,
        timestamp_ms: u64,
    }

    struct PicksSubmitted has copy, drop {
        contest_id: 0x2::object::ID,
        player: address,
        match_indexes: vector<u8>,
        ciphertexts: vector<vector<u8>>,
        timestamp_ms: u64,
    }

    struct LockTimeChanged has copy, drop {
        contest_id: 0x2::object::ID,
        match_index: u8,
        from_ms: u64,
        to_ms: u64,
    }

    struct PausedChanged has copy, drop {
        contest_id: 0x2::object::ID,
        paused: bool,
    }

    struct ContestMigrated has copy, drop {
        contest_id: 0x2::object::ID,
        from_version: u64,
        to_version: u64,
    }

    fun assert_current_version<T0>(arg0: &Contest<T0>) {
        assert!(arg0.version == 1, 1);
    }

    fun assert_live<T0>(arg0: &Contest<T0>) {
        assert_current_version<T0>(arg0);
        assert!(!arg0.paused, 2);
    }

    public fun create_contest<T0>(arg0: &AdminCap, arg1: address, arg2: u64, arg3: vector<u64>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg1 != @0x0, 15);
        assert!(arg2 > 0, 14);
        let v0 = 0x1::vector::length<u64>(&arg3);
        assert!(v0 > 0 && v0 <= 64, 11);
        let v1 = &arg3;
        let v2 = 0;
        let v3;
        while (v2 < 0x1::vector::length<u64>(v1)) {
            if (!(*0x1::vector::borrow<u64>(v1, v2) > 0x2::clock::timestamp_ms(arg4))) {
                v3 = false;
                /* label 17 */
                assert!(v3, 10);
                let v4 = Contest<T0>{
                    id            : 0x2::object::new(arg5),
                    version       : 1,
                    paused        : false,
                    treasury      : arg1,
                    entry_fee     : arg2,
                    lock_times_ms : arg3,
                    entrants      : 0x2::table::new<address, u64>(arg5),
                };
                let v5 = ContestCreated{
                    contest_id    : 0x2::object::id<Contest<T0>>(&v4),
                    coin_type     : 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()),
                    treasury      : arg1,
                    entry_fee     : arg2,
                    lock_times_ms : arg3,
                };
                0x2::event::emit<ContestCreated>(v5);
                0x2::transfer::share_object<Contest<T0>>(v4);
                return
            };
            v2 = v2 + 1;
        };
        v3 = true;
        /* goto 17 */
    }

    public fun entrant_count<T0>(arg0: &Contest<T0>) : u64 {
        0x2::table::length<address, u64>(&arg0.entrants)
    }

    public fun entries_close_ms<T0>(arg0: &Contest<T0>) : u64 {
        let v0 = 18446744073709551615;
        let v1 = arg0.lock_times_ms;
        0x1::vector::reverse<u64>(&mut v1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(&v1)) {
            v0 = 0x1::u64::min(v0, 0x1::vector::pop_back<u64>(&mut v1));
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<u64>(v1);
        v0
    }

    public fun entry_fee<T0>(arg0: &Contest<T0>) : u64 {
        arg0.entry_fee
    }

    public fun has_joined<T0>(arg0: &Contest<T0>, arg1: address) : bool {
        0x2::table::contains<address, u64>(&arg0.entrants, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
    }

    public fun is_paused<T0>(arg0: &Contest<T0>) : bool {
        arg0.paused
    }

    fun is_unlocked_identity<T0>(arg0: &vector<u8>, arg1: &Contest<T0>, arg2: u64) : bool {
        if (0x1::vector::length<u8>(arg0) != 33) {
            return false
        };
        let v0 = 0x2::object::id<Contest<T0>>(arg1);
        let v1 = 0x2::object::id_to_bytes(&v0);
        let v2 = 0;
        while (v2 < 32) {
            if (*0x1::vector::borrow<u8>(arg0, v2) != *0x1::vector::borrow<u8>(&v1, v2)) {
                return false
            };
            v2 = v2 + 1;
        };
        let v3 = (*0x1::vector::borrow<u8>(arg0, 32) as u64);
        v3 < 0x1::vector::length<u64>(&arg1.lock_times_ms) && arg2 >= *0x1::vector::borrow<u64>(&arg1.lock_times_ms, v3)
    }

    public fun join<T0>(arg0: &mut Contest<T0>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_live<T0>(arg0);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        assert!(v0 < entries_close_ms<T0>(arg0), 3);
        assert!(0x2::coin::value<T0>(&arg1) == arg0.entry_fee, 4);
        let v1 = 0x2::tx_context::sender(arg3);
        assert!(!0x2::table::contains<address, u64>(&arg0.entrants, v1), 5);
        0x2::table::add<address, u64>(&mut arg0.entrants, v1, v0);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg1, arg0.treasury);
        let v2 = Joined{
            contest_id   : 0x2::object::id<Contest<T0>>(arg0),
            player       : v1,
            fee          : arg0.entry_fee,
            entrants     : 0x2::table::length<address, u64>(&arg0.entrants),
            timestamp_ms : v0,
        };
        0x2::event::emit<Joined>(v2);
    }

    public fun lock_time_ms<T0>(arg0: &Contest<T0>, arg1: u8) : u64 {
        let v0 = (arg1 as u64);
        assert!(v0 < 0x1::vector::length<u64>(&arg0.lock_times_ms), 8);
        *0x1::vector::borrow<u64>(&arg0.lock_times_ms, v0)
    }

    public fun migrate<T0>(arg0: &AdminCap, arg1: &mut Contest<T0>) {
        assert!(arg1.version < 1, 12);
        arg1.version = 1;
        let v0 = ContestMigrated{
            contest_id   : 0x2::object::id<Contest<T0>>(arg1),
            from_version : arg1.version,
            to_version   : 1,
        };
        0x2::event::emit<ContestMigrated>(v0);
    }

    entry fun seal_approve<T0>(arg0: vector<u8>, arg1: &Contest<T0>, arg2: &0x2::clock::Clock) {
        assert!(arg1.version == 1, 1);
        assert!(is_unlocked_identity<T0>(&arg0, arg1, 0x2::clock::timestamp_ms(arg2)), 13);
    }

    public fun set_lock_time<T0>(arg0: &AdminCap, arg1: &mut Contest<T0>, arg2: u8, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_current_version<T0>(arg1);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        let v1 = lock_time_ms<T0>(arg1, arg2);
        assert!(v0 < v1, 7);
        assert!(v0 < arg3, 10);
        *0x1::vector::borrow_mut<u64>(&mut arg1.lock_times_ms, (arg2 as u64)) = arg3;
        let v2 = LockTimeChanged{
            contest_id  : 0x2::object::id<Contest<T0>>(arg1),
            match_index : arg2,
            from_ms     : v1,
            to_ms       : arg3,
        };
        0x2::event::emit<LockTimeChanged>(v2);
    }

    public fun set_paused<T0>(arg0: &AdminCap, arg1: &mut Contest<T0>, arg2: bool) {
        assert_current_version<T0>(arg1);
        arg1.paused = arg2;
        let v0 = PausedChanged{
            contest_id : 0x2::object::id<Contest<T0>>(arg1),
            paused     : arg2,
        };
        0x2::event::emit<PausedChanged>(v0);
    }

    public fun submit_picks<T0>(arg0: &Contest<T0>, arg1: vector<u8>, arg2: vector<vector<u8>>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_live<T0>(arg0);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(0x2::table::contains<address, u64>(&arg0.entrants, v0), 6);
        let v1 = 0x1::vector::length<u8>(&arg1);
        assert!(v1 > 0 && v1 == 0x1::vector::length<vector<u8>>(&arg2), 9);
        let v2 = 0x2::clock::timestamp_ms(arg3);
        let v3 = 0;
        while (v3 < v1) {
            let v4 = *0x1::vector::borrow<u8>(&arg1, v3);
            assert!(v2 < lock_time_ms<T0>(arg0, v4), 7);
            assert!(v3 == 0 || *0x1::vector::borrow<u8>(&arg1, v3 - 1) < v4, 9);
            let v5 = 0x1::vector::length<u8>(0x1::vector::borrow<vector<u8>>(&arg2, v3));
            assert!(v5 > 0 && v5 <= 2048, 9);
            v3 = v3 + 1;
        };
        let v6 = PicksSubmitted{
            contest_id    : 0x2::object::id<Contest<T0>>(arg0),
            player        : v0,
            match_indexes : arg1,
            ciphertexts   : arg2,
            timestamp_ms  : v2,
        };
        0x2::event::emit<PicksSubmitted>(v6);
    }

    public fun treasury<T0>(arg0: &Contest<T0>) : address {
        arg0.treasury
    }

    // decompiled from Move bytecode v7
}

