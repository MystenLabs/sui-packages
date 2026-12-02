module 0x43557424001a6e43016206e6025968116dea967b2b91beb1c7c733e59b773e53::matchmaker {
    struct Matchmaker<phantom T0> has key {
        id: 0x2::object::UID,
        config: Config,
        occupied: u256,
        players: 0x2::table::Table<0x2::object::ID, u8>,
        size: u64,
    }

    struct Config has copy, drop, store {
        bucket_size: u64,
        bucket_capacity: u64,
        window_step: u64,
        window_step_ms: u64,
        max_window: u64,
        ticket_ttl_ms: u64,
    }

    struct Bucket has copy, drop, store {
        pos0: u8,
    }

    struct Ticket has copy, drop, store {
        id: 0x2::object::ID,
        player: 0x2::object::ID,
        rating: u64,
        window: u64,
        since_ms: u64,
    }

    struct Match has copy, drop, store {
        id: 0x2::object::ID,
        players: vector<0x2::object::ID>,
    }

    public fun new<T0>(arg0: 0x1::internal::Permit<T0>, arg1: Config, arg2: &mut 0x2::tx_context::TxContext) : Matchmaker<T0> {
        Matchmaker<T0>{
            id       : 0x2::object::new(arg2),
            config   : arg1,
            occupied : 0,
            players  : 0x2::table::new<0x2::object::ID, u8>(arg2),
            size     : 0,
        }
    }

    fun bucket_of(arg0: &Config, arg1: u64) : u8 {
        (0x1::u64::min(arg1 / arg0.bucket_size, 255) as u8)
    }

    public fun config<T0>(arg0: &Matchmaker<T0>) : Config {
        arg0.config
    }

    public fun default_config() : Config {
        Config{
            bucket_size     : 100,
            bucket_capacity : 32,
            window_step     : 50,
            window_step_ms  : 30000,
            max_window      : 1000,
            ticket_ttl_ms   : 600000,
        }
    }

    public fun destroy<T0>(arg0: 0x1::internal::Permit<T0>, arg1: Matchmaker<T0>) {
        assert!(arg1.size == 0, 3);
        let Matchmaker {
            id       : v0,
            config   : _,
            occupied : _,
            players  : v3,
            size     : _,
        } = arg1;
        0x2::table::destroy_empty<0x2::object::ID, u8>(v3);
        0x2::object::delete(v0);
    }

    public fun drain<T0>(arg0: 0x1::internal::Permit<T0>, arg1: &mut Matchmaker<T0>, arg2: u64) : u64 {
        let v0 = 0;
        while (arg1.occupied != 0 && v0 < arg2) {
            let v1 = 0;
            while (arg1.occupied & 1 << v1 == 0) {
                v1 = v1 + 1;
            };
            let v2 = Bucket{pos0: v1};
            let v3 = 0x2::dynamic_field::borrow_mut<Bucket, vector<Ticket>>(&mut arg1.id, v2);
            let v4 = 0x1::vector::empty<0x2::object::ID>();
            while (!0x1::vector::is_empty<Ticket>(v3) && v0 < arg2) {
                let v5 = 0x1::vector::pop_back<Ticket>(v3);
                0x1::vector::push_back<0x2::object::ID>(&mut v4, v5.player);
                v0 = v0 + 1;
            };
            if (0x1::vector::is_empty<Ticket>(v3)) {
                remove_bucket<T0>(arg1, v1);
            };
            0x1::vector::reverse<0x2::object::ID>(&mut v4);
            let v6 = 0;
            while (v6 < 0x1::vector::length<0x2::object::ID>(&v4)) {
                0x2::table::remove<0x2::object::ID, u8>(&mut arg1.players, 0x1::vector::pop_back<0x2::object::ID>(&mut v4));
                v6 = v6 + 1;
            };
            0x1::vector::destroy_empty<0x2::object::ID>(v4);
            arg1.size = arg1.size - 0x1::vector::length<0x2::object::ID>(&v4);
        };
        arg1.size
    }

    public fun find_game<T0>(arg0: 0x1::internal::Permit<T0>, arg1: &mut Matchmaker<T0>, arg2: 0x2::object::ID, arg3: &mut 0x2::random::RandomGenerator, arg4: &0x2::clock::Clock, arg5: u64, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) : (0x2::object::ID, 0x1::option::Option<Match>, vector<0x2::object::ID>) {
        let v0 = 0x2::clock::timestamp_ms(arg4);
        if (0x2::table::contains<0x2::object::ID, u8>(&arg1.players, arg2)) {
            let v1 = *0x2::table::borrow<0x2::object::ID, u8>(&arg1.players, arg2);
            let v2 = take<T0>(arg1, v1, arg2);
            assert!(is_expired(&arg1.config, &v2, v0), 0);
        };
        let v3 = 0x2::object::id_from_address(0x2::tx_context::fresh_object_address(arg7));
        let v4 = Ticket{
            id       : v3,
            player   : arg2,
            rating   : arg5,
            window   : arg6,
            since_ms : v0,
        };
        let v5 = window(&arg1.config, &v4, v0);
        let v6 = (bucket_of(&arg1.config, arg5) as u64);
        let v7 = 0x1::u64::min((v5 + arg1.config.max_window) / arg1.config.bucket_size + 1, 255);
        let v8 = 0x1::u256::bitwise_not(0);
        let v9 = if (v6 > v7) {
            v6 - v7
        } else {
            0
        };
        let v10 = arg1.occupied & v8 << (v9 as u8) & v8 >> ((255 - 0x1::u64::min(v6 + v7, 255)) as u8);
        let v11 = 0x1::vector::empty<0x2::object::ID>();
        let v12 = vector[];
        let v13 = vector[];
        let v14 = 0;
        loop {
            let v15 = if (v10 != 0) {
                if (0x1::vector::is_empty<u64>(&v13)) {
                    0x1::vector::is_empty<u64>(&v12)
                } else {
                    false
                }
            } else {
                false
            };
            if (v15) {
                if (v14 <= v6) {
                    let v16 = 1 << ((v6 - v14) as u8);
                    if (v10 & v16 != 0) {
                        v10 = v10 ^ v16;
                        let v17 = &mut v11;
                        v13 = scan_bucket<T0>(arg1, ((v6 - v14) as u8), arg5, v5, v0, v17);
                    };
                };
                if (v14 > 0 && v6 + v14 <= 255) {
                    let v18 = 1 << ((v6 + v14) as u8);
                    if (v10 & v18 != 0) {
                        v10 = v10 ^ v18;
                        let v19 = &mut v11;
                        v12 = scan_bucket<T0>(arg1, ((v6 + v14) as u8), arg5, v5, v0, v19);
                    };
                };
                v14 = v14 + 1;
            } else {
                break
            };
        };
        let v20 = 0x1::vector::length<u64>(&v13) + 0x1::vector::length<u64>(&v12);
        if (v20 == 0) {
            let v21 = insert<T0>(arg1, v4);
            if (0x1::option::is_some<0x2::object::ID>(&v21)) {
                0x1::vector::push_back<0x2::object::ID>(&mut v11, 0x1::option::destroy_some<0x2::object::ID>(v21));
            } else {
                0x1::option::destroy_none<0x2::object::ID>(v21);
            };
            return (v3, 0x1::option::none<Match>(), v11)
        };
        let v22 = 0x2::random::generate_u64_in_range(arg3, 0, v20 - 1);
        let v23 = if (v22 < 0x1::vector::length<u64>(&v13)) {
            take_at<T0>(arg1, ((v6 - v14 - 1) as u8), *0x1::vector::borrow<u64>(&v13, v22))
        } else {
            take_at<T0>(arg1, ((v6 + v14 - 1) as u8), *0x1::vector::borrow<u64>(&v12, v22 - 0x1::vector::length<u64>(&v13)))
        };
        let v24 = v23;
        let v25 = 0x1::vector::empty<0x2::object::ID>();
        let v26 = &mut v25;
        0x1::vector::push_back<0x2::object::ID>(v26, v24.player);
        0x1::vector::push_back<0x2::object::ID>(v26, arg2);
        let v27 = Match{
            id      : v24.id,
            players : v25,
        };
        (v3, 0x1::option::some<Match>(v27), v11)
    }

    fun insert<T0>(arg0: &mut Matchmaker<T0>, arg1: Ticket) : 0x1::option::Option<0x2::object::ID> {
        let v0 = bucket_of(&arg0.config, arg1.rating);
        0x2::table::add<0x2::object::ID, u8>(&mut arg0.players, arg1.player, v0);
        arg0.size = arg0.size + 1;
        if (!is_occupied<T0>(arg0, (v0 as u64))) {
            let v1 = Bucket{pos0: v0};
            let v2 = 0x1::vector::empty<Ticket>();
            0x1::vector::push_back<Ticket>(&mut v2, arg1);
            0x2::dynamic_field::add<Bucket, vector<Ticket>>(&mut arg0.id, v1, v2);
            arg0.occupied = arg0.occupied | 1 << v0;
            return 0x1::option::none<0x2::object::ID>()
        };
        let v3 = Bucket{pos0: v0};
        let v4 = 0x2::dynamic_field::borrow_mut<Bucket, vector<Ticket>>(&mut arg0.id, v3);
        let v5 = 0x1::option::none<0x2::object::ID>();
        if (0x1::vector::length<Ticket>(v4) >= arg0.config.bucket_capacity) {
            let Ticket {
                id       : _,
                player   : v7,
                rating   : _,
                window   : _,
                since_ms : _,
            } = 0x1::vector::remove<Ticket>(v4, 0);
            0x2::table::remove<0x2::object::ID, u8>(&mut arg0.players, v7);
            arg0.size = arg0.size - 1;
            0x1::option::fill<0x2::object::ID>(&mut v5, v7);
        };
        0x1::vector::push_back<Ticket>(v4, arg1);
        v5
    }

    fun is_expired(arg0: &Config, arg1: &Ticket, arg2: u64) : bool {
        arg2 - arg1.since_ms > arg0.ticket_ttl_ms
    }

    fun is_occupied<T0>(arg0: &Matchmaker<T0>, arg1: u64) : bool {
        arg0.occupied & 1 << (arg1 as u8) != 0
    }

    public fun is_queued<T0>(arg0: &Matchmaker<T0>, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, u8>(&arg0.players, arg1)
    }

    fun leave<T0>(arg0: &mut Matchmaker<T0>, arg1: 0x2::object::ID) {
        assert!(0x2::table::contains<0x2::object::ID, u8>(&arg0.players, arg1), 1);
        let v0 = *0x2::table::borrow<0x2::object::ID, u8>(&arg0.players, arg1);
        take<T0>(arg0, v0, arg1);
    }

    public fun match_id(arg0: &Match) : 0x2::object::ID {
        arg0.id
    }

    public fun new_config(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) : Config {
        let v0 = if (arg0 > 0) {
            if (arg1 > 0) {
                if (arg3 > 0) {
                    arg5 > 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 2);
        Config{
            bucket_size     : arg0,
            bucket_capacity : arg1,
            window_step     : arg2,
            window_step_ms  : arg3,
            max_window      : arg4,
            ticket_ttl_ms   : arg5,
        }
    }

    public fun players(arg0: &Match) : vector<0x2::object::ID> {
        arg0.players
    }

    public fun queue_length<T0>(arg0: &Matchmaker<T0>) : u64 {
        arg0.size
    }

    fun remove_bucket<T0>(arg0: &mut Matchmaker<T0>, arg1: u8) {
        let v0 = Bucket{pos0: arg1};
        0x2::dynamic_field::remove<Bucket, vector<Ticket>>(&mut arg0.id, v0);
        arg0.occupied = arg0.occupied & 0x1::u256::bitwise_not(1 << arg1);
    }

    public fun remove_ticket<T0>(arg0: 0x1::internal::Permit<T0>, arg1: &mut Matchmaker<T0>, arg2: 0x2::object::ID) {
        leave<T0>(arg1, arg2);
    }

    fun scan_bucket<T0>(arg0: &mut Matchmaker<T0>, arg1: u8, arg2: u64, arg3: u64, arg4: u64, arg5: &mut vector<0x2::object::ID>) : vector<u64> {
        let Config {
            bucket_size     : _,
            bucket_capacity : _,
            window_step     : v2,
            window_step_ms  : v3,
            max_window      : v4,
            ticket_ttl_ms   : v5,
        } = arg0.config;
        let v6 = Bucket{pos0: arg1};
        let v7 = 0x2::dynamic_field::borrow_mut<Bucket, vector<Ticket>>(&mut arg0.id, v6);
        let v8 = vector[];
        let v9 = 0x1::vector::length<Ticket>(v7);
        let v10 = 0;
        while (v10 < v9) {
            let v11 = 0x1::vector::borrow<Ticket>(v7, v10);
            let v12 = arg4 - v11.since_ms;
            if (v12 > v5) {
                let Ticket {
                    id       : _,
                    player   : v14,
                    rating   : _,
                    window   : _,
                    since_ms : _,
                } = 0x1::vector::remove<Ticket>(v7, v10);
                0x2::table::remove<0x2::object::ID, u8>(&mut arg0.players, v14);
                arg0.size = arg0.size - 1;
                0x1::vector::push_back<0x2::object::ID>(arg5, v14);
                v9 = v9 - 1;
                continue
            };
            let v18 = v11.window + v12 / v3 * v2;
            let v19 = if (v18 < v4) {
                v18
            } else {
                v4
            };
            let v20 = if (arg2 > v11.rating) {
                arg2 - v11.rating
            } else {
                v11.rating - arg2
            };
            if (v20 <= arg3 + v19) {
                0x1::vector::push_back<u64>(&mut v8, v10);
            };
            v10 = v10 + 1;
        };
        if (0x1::vector::is_empty<Ticket>(v7)) {
            remove_bucket<T0>(arg0, arg1);
        };
        v8
    }

    public fun set_config<T0>(arg0: 0x1::internal::Permit<T0>, arg1: &mut Matchmaker<T0>, arg2: Config) {
        assert!(arg1.size == 0, 3);
        arg1.config = arg2;
    }

    public fun share<T0>(arg0: Matchmaker<T0>) {
        0x2::transfer::share_object<Matchmaker<T0>>(arg0);
    }

    fun take<T0>(arg0: &mut Matchmaker<T0>, arg1: u8, arg2: 0x2::object::ID) : Ticket {
        let v0 = Bucket{pos0: arg1};
        let v1 = 0x2::dynamic_field::borrow_mut<Bucket, vector<Ticket>>(&mut arg0.id, v0);
        let v2 = 0;
        let v3;
        while (v2 < 0x1::vector::length<Ticket>(v1)) {
            if (0x1::vector::borrow<Ticket>(v1, v2).player == arg2) {
                v3 = 0x1::option::some<u64>(v2);
                /* label 4 */
                if (0x1::vector::is_empty<Ticket>(v1)) {
                    remove_bucket<T0>(arg0, arg1);
                };
                0x2::table::remove<0x2::object::ID, u8>(&mut arg0.players, arg2);
                arg0.size = arg0.size - 1;
                return 0x1::vector::remove<Ticket>(v1, 0x1::option::destroy_some<u64>(v3))
            };
            v2 = v2 + 1;
        };
        v3 = 0x1::option::none<u64>();
        /* goto 4 */
    }

    fun take_at<T0>(arg0: &mut Matchmaker<T0>, arg1: u8, arg2: u64) : Ticket {
        let v0 = Bucket{pos0: arg1};
        let v1 = 0x2::dynamic_field::borrow_mut<Bucket, vector<Ticket>>(&mut arg0.id, v0);
        let v2 = 0x1::vector::remove<Ticket>(v1, arg2);
        if (0x1::vector::is_empty<Ticket>(v1)) {
            remove_bucket<T0>(arg0, arg1);
        };
        0x2::table::remove<0x2::object::ID, u8>(&mut arg0.players, v2.player);
        arg0.size = arg0.size - 1;
        v2
    }

    fun window(arg0: &Config, arg1: &Ticket, arg2: u64) : u64 {
        0x1::u64::min(arg1.window + (arg2 - arg1.since_ms) / arg0.window_step_ms * arg0.window_step, arg0.max_window)
    }

    // decompiled from Move bytecode v7
}

