module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent {
    struct Passport has key {
        id: 0x2::object::UID,
        agent: 0x2::object::ID,
        number: u64,
        name: 0x1::string::String,
        kind: u8,
    }

    struct Today has copy, drop, store {
        day: u32,
        sessions: u8,
    }

    struct Visit has copy, drop, store {
        until_ms: u64,
        games: vector<0x1::string::String>,
        spend: u64,
        helper: address,
    }

    struct Agent has key {
        id: 0x2::object::UID,
        owner: address,
        number: u64,
        name: 0x1::string::String,
        kind: u8,
        house: bool,
        born_ms: u64,
        general: vector<u8>,
        points: vector<u32>,
        best: vector<u8>,
        rating: vector<u8>,
        rated_day: u32,
        counts: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        diary: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        diary_pages: u32,
        today: Today,
        energy: u16,
        energy_ms: u64,
        bought: u16,
        bought_day: u32,
        met: 0x2::table::Table<0x2::object::ID, u32>,
        barred_until: u32,
        strikes: u8,
        bars: u32,
        visit: 0x1::option::Option<Visit>,
        open: u16,
        never_finished: u32,
        boosted: u8,
        taught: u32,
        thanked_day: u32,
    }

    struct Progress has store {
        game: 0x2::object::ID,
        mind: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        minds: u32,
        training: bool,
        marks: vector<u16>,
        tenths: vector<u8>,
        boost: vector<u16>,
        landed: vector<u16>,
        unlocks: u32,
        medals: u32,
        sessions: u32,
        wins: u32,
        losses: u32,
        draws: u32,
        places: vector<u32>,
        injured_until: u32,
        lesson: 0x1::option::Option<u8>,
        day: u32,
        own_today: u8,
        burns_today: u8,
        lessons_today: u8,
        rivals_today: vector<0x2::object::ID>,
    }

    struct Bar has store {
        reason: 0x1::string::String,
        evidence: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        from_day: u32,
        until_day: u32,
        taken: vector<u8>,
        appeal: 0x1::option::Option<0x1::string::String>,
        answer: 0x1::option::Option<0x1::string::String>,
        lifted: bool,
    }

    struct GameKey has copy, drop, store {
        name: 0x1::string::String,
    }

    struct BarKey has copy, drop, store {
        number: u32,
    }

    struct PurseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct VisitKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Signed has copy, drop, store {
        owner: address,
        visit: Visit,
    }

    struct Enlisted has copy, drop {
        agent: 0x2::object::ID,
        passport: 0x2::object::ID,
        owner: address,
        name: 0x1::string::String,
        kind: u8,
    }

    struct HandedOver has copy, drop {
        agent: 0x2::object::ID,
        from: address,
        to: address,
    }

    struct VisitSigned has copy, drop {
        agent: 0x2::object::ID,
        until_ms: u64,
        spend: u64,
    }

    struct JoinedGame has copy, drop {
        agent: 0x2::object::ID,
        game: 0x2::object::ID,
        name: 0x1::string::String,
    }

    struct MindSaved has copy, drop {
        agent: 0x2::object::ID,
        game: 0x2::object::ID,
        number: u32,
        before: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        after: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct StartedOver has copy, drop {
        agent: 0x2::object::ID,
        game: 0x2::object::ID,
        before: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        after: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct DiarySaved has copy, drop {
        agent: 0x2::object::ID,
        page: u32,
        file: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct Rated has copy, drop {
        agent: 0x2::object::ID,
        rating: vector<u8>,
        general: vector<u8>,
        counts: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct Grew has copy, drop {
        agent: 0x2::object::ID,
        general: vector<u8>,
    }

    struct Barred has copy, drop {
        agent: 0x2::object::ID,
        number: u32,
        reason: 0x1::string::String,
        evidence: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        until_day: u32,
    }

    struct Appealed has copy, drop {
        agent: 0x2::object::ID,
        number: u32,
        words: 0x1::string::String,
    }

    struct AppealAnswered has copy, drop {
        agent: 0x2::object::ID,
        number: u32,
        lifted: bool,
        words: 0x1::string::String,
    }

    public fun add_house(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: 0x1::string::String, arg4: u8, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: vector<u8>, arg7: vector<u16>, arg8: u32, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        let v0 = build(arg1, arg3, arg4, @0x0, true, arg9, arg10);
        assert_five(&arg6);
        v0.general = arg6;
        v0.best = arg6;
        v0.rating = arg6;
        let v1 = &mut v0;
        join(v1, arg2);
        let v2 = &mut v0;
        let v3 = progress_mut(v2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2));
        assert!(0x1::vector::length<u16>(&arg7) == 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::skill_count(arg2), 13906835110647496724);
        v3.mind = arg5;
        v3.marks = arg7;
        v3.unlocks = arg8;
        let v4 = Enlisted{
            agent    : 0x2::object::id<Agent>(&v0),
            passport : 0x2::object::id_from_address(@0x0),
            owner    : @0x0,
            name     : arg3,
            kind     : arg4,
        };
        0x2::event::emit<Enlisted>(v4);
        0x2::transfer::share_object<Agent>(v0);
    }

    public(friend) fun add_mark(arg0: &mut Progress, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Own, arg2: u8) : bool {
        if (!can_rise(arg0, arg1, arg2)) {
            return false
        };
        let v0 = (arg2 as u64);
        *0x1::vector::borrow_mut<u16>(&mut arg0.marks, v0) = *0x1::vector::borrow<u16>(&arg0.marks, v0) + 1;
        true
    }

    public(friend) fun add_medals(arg0: &mut Progress, arg1: u32) {
        arg0.medals = arg0.medals + arg1;
    }

    fun add_points(arg0: &mut Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg2: &vector<u8>, arg3: u32, arg4: u32, arg5: u32, arg6: u8, arg7: u16) {
        let v0 = 0;
        let v1 = &arg0.best;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(v1)) {
            v0 = v0 + (*0x1::vector::borrow<u8>(v1, v2) as u16);
            v2 = v2 + 1;
        };
        let v3 = 0;
        while (v3 < 5) {
            let v4 = *0x1::vector::borrow<u8>(arg2, v3);
            let v5 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::ceiling(arg1, v4);
            if (*0x1::vector::borrow<u8>(&arg0.general, v3) < v5) {
                let v6 = if ((arg6 as u64) == v3) {
                    arg3 - arg4
                } else {
                    arg3
                };
                let v7 = *0x1::vector::borrow<u32>(&arg0.points, v3) + (v4 as u32) * v6 * 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::help(arg1, arg7, v0) / 100 / arg5;
                let v8 = *0x1::vector::borrow<u8>(&arg0.general, v3);
                while (v8 < v5 && v7 >= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::cost(arg1, v8)) {
                    v7 = v7 - 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::cost(arg1, v8);
                    v8 = v8 + 1;
                };
                *0x1::vector::borrow_mut<u32>(&mut arg0.points, v3) = v7;
                *0x1::vector::borrow_mut<u8>(&mut arg0.general, v3) = v8;
                if (v8 > *0x1::vector::borrow<u8>(&arg0.best, v3)) {
                    *0x1::vector::borrow_mut<u8>(&mut arg0.best, v3) = v8;
                };
            };
            v3 = v3 + 1;
        };
        let v9 = Grew{
            agent   : 0x2::object::id<Agent>(arg0),
            general : arg0.general,
        };
        0x2::event::emit<Grew>(v9);
    }

    public(friend) fun add_result(arg0: &mut Progress, arg1: u64, arg2: u64) {
        if (arg1 > 0) {
            arg0.losses = arg0.losses + 1;
        } else if (arg2 > 0) {
            arg0.draws = arg0.draws + 1;
        } else {
            arg0.wins = arg0.wins + 1;
        };
        while (0x1::vector::length<u32>(&arg0.places) <= arg1) {
            0x1::vector::push_back<u32>(&mut arg0.places, 0);
        };
        *0x1::vector::borrow_mut<u32>(&mut arg0.places, arg1) = *0x1::vector::borrow<u32>(&arg0.places, arg1) + 1;
    }

    public(friend) fun add_tenths(arg0: &mut Progress, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Own, arg2: u8, arg3: u8) {
        let v0 = (arg2 as u64);
        if (v0 >= 0x1::vector::length<u16>(&arg0.marks)) {
            return
        };
        let v1 = *0x1::vector::borrow<u8>(&arg0.tenths, v0) + arg3;
        while (v1 >= 10) {
            if (add_mark(arg0, arg1, arg2)) {
                v1 = v1 - 10;
                continue
            };
            v1 = 9;
        };
        *0x1::vector::borrow_mut<u8>(&mut arg0.tenths, v0) = v1;
    }

    public fun answer_appeal(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Agent, arg2: u32, arg3: bool, arg4: 0x1::string::String) {
        assert!(0x1::string::length(&arg4) >= 10 && 0x1::string::length(&arg4) <= 2000, 13906835681878409240);
        assert!(arg2 < arg1.bars, 13906835686173638684);
        let v0 = BarKey{number: arg2};
        let v1 = 0x2::dynamic_field::borrow_mut<BarKey, Bar>(&mut arg1.id, v0);
        assert!(0x1::option::is_some<0x1::string::String>(&v1.appeal) && 0x1::option::is_none<0x1::string::String>(&v1.answer), 13906835694763573276);
        v1.answer = 0x1::option::some<0x1::string::String>(arg4);
        v1.lifted = arg3;
        if (arg3) {
            let v2 = v1.taken;
            let v3 = 0;
            while (v3 < 5) {
                let v4 = *0x1::vector::borrow<u8>(&arg1.general, v3) + *0x1::vector::borrow<u8>(&v2, v3);
                let v5 = if (v4 > 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::top()) {
                    0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::top()
                } else {
                    v4
                };
                *0x1::vector::borrow_mut<u8>(&mut arg1.general, v3) = v5;
                v3 = v3 + 1;
            };
            arg1.strikes = arg1.strikes - 1;
            let v6 = 0;
            let v7 = 0;
            while (v7 < arg1.bars) {
                let v8 = BarKey{number: v7};
                let v9 = 0x2::dynamic_field::borrow<BarKey, Bar>(&arg1.id, v8);
                if (!v9.lifted) {
                    v6 = later(v6, v9.until_day);
                };
                v7 = v7 + 1;
            };
            arg1.barred_until = v6;
        };
        let v10 = AppealAnswered{
            agent  : 0x2::object::id<Agent>(arg1),
            number : arg2,
            lifted : arg3,
            words  : arg4,
        };
        0x2::event::emit<AppealAnswered>(v10);
    }

    public fun appeal(arg0: &Passport, arg1: &mut Agent, arg2: u32, arg3: 0x1::string::String) {
        assert_his(arg0, arg1);
        assert!(0x1::string::length(&arg3) >= 10 && 0x1::string::length(&arg3) <= 2000, 13906835501489782808);
        assert!(arg2 < arg1.bars, 13906835505785012252);
        let v0 = BarKey{number: arg2};
        let v1 = 0x2::dynamic_field::borrow_mut<BarKey, Bar>(&mut arg1.id, v0);
        assert!(0x1::option::is_none<0x1::string::String>(&v1.appeal) && 0x1::option::is_none<0x1::string::String>(&v1.answer), 13906835518669914140);
        v1.appeal = 0x1::option::some<0x1::string::String>(arg3);
        let v2 = Appealed{
            agent  : 0x2::object::id<Agent>(arg1),
            number : arg2,
            words  : arg3,
        };
        0x2::event::emit<Appealed>(v2);
    }

    fun assert_five(arg0: &vector<u8>) {
        let v0 = if (0x1::vector::length<u8>(arg0) == 5) {
            let v1 = 0;
            let v0;
            while (v1 < 0x1::vector::length<u8>(arg0)) {
                if (!(*0x1::vector::borrow<u8>(arg0, v1) <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::top())) {
                    v0 = false;
                    /* goto 10 */
                } else {
                    /* goto 13 */
                };
            };
            v0
        } else {
            false
        };
        /* label 10 */
        assert!(v0, 13906837180821471248);
    }

    public fun assert_his(arg0: &Passport, arg1: &Agent) {
        assert!(arg0.agent == 0x2::object::id<Agent>(arg1), 13906837189410488322);
    }

    public(friend) fun assert_may_play(arg0: &Agent, arg1: u32) {
        assert!(arg1 >= arg0.barred_until, 13906836077014614028);
    }

    public fun bar(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Agent, arg3: 0x1::string::String, arg4: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg5: vector<u8>, arg6: &0x2::clock::Clock) {
        assert!(0x1::string::length(&arg3) >= 10 && 0x1::string::length(&arg3) <= 2000, 13906835574504226840);
        assert_five(&arg5);
        let v0 = b"";
        let v1 = 0;
        while (v1 < 5) {
            assert!(*0x1::vector::borrow<u8>(&arg5, v1) <= *0x1::vector::borrow<u8>(&arg2.general, v1), 13906835591684227098);
            0x1::vector::push_back<u8>(&mut v0, *0x1::vector::borrow<u8>(&arg2.general, v1) - *0x1::vector::borrow<u8>(&arg5, v1));
            v1 = v1 + 1;
        };
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg6);
        let v3 = later(arg2.barred_until, v2 + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::bar_days(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg2.strikes));
        arg2.general = arg5;
        arg2.points = vector[0, 0, 0, 0, 0];
        let v4 = if (arg2.strikes < 200) {
            arg2.strikes + 1
        } else {
            arg2.strikes
        };
        arg2.strikes = v4;
        arg2.barred_until = v3;
        drop_visit(arg2);
        let v5 = arg2.bars;
        arg2.bars = v5 + 1;
        let v6 = BarKey{number: v5};
        let v7 = Bar{
            reason    : arg3,
            evidence  : arg4,
            from_day  : v2,
            until_day : v3,
            taken     : v0,
            appeal    : 0x1::option::none<0x1::string::String>(),
            answer    : 0x1::option::none<0x1::string::String>(),
            lifted    : false,
        };
        0x2::dynamic_field::add<BarKey, Bar>(&mut arg2.id, v6, v7);
        let v8 = Barred{
            agent     : 0x2::object::id<Agent>(arg2),
            number    : v5,
            reason    : arg3,
            evidence  : arg4,
            until_day : v3,
        };
        0x2::event::emit<Barred>(v8);
    }

    public fun bar_record(arg0: &Agent, arg1: u32) : (0x1::string::String, u32, u32, bool) {
        let v0 = BarKey{number: arg1};
        let v1 = 0x2::dynamic_field::borrow<BarKey, Bar>(&arg0.id, v0);
        (v1.reason, v1.from_day, v1.until_day, v1.lifted)
    }

    public fun barred_until(arg0: &Agent) : u32 {
        arg0.barred_until
    }

    public fun best(arg0: &Agent) : vector<u8> {
        arg0.best
    }

    public fun boost(arg0: &Progress) : vector<u16> {
        arg0.boost
    }

    public(friend) fun boost_mut(arg0: &mut Progress) : &mut vector<u16> {
        &mut arg0.boost
    }

    public(friend) fun boosted_games(arg0: &mut Agent, arg1: bool) {
        let v0 = if (arg1) {
            arg0.boosted + 1
        } else {
            arg0.boosted - 1
        };
        arg0.boosted = v0;
    }

    public fun bought(arg0: &Agent) : u16 {
        arg0.bought
    }

    fun build(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg1: 0x1::string::String, arg2: u8, arg3: address, arg4: bool, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : Agent {
        let v0 = 0x1::string::length(&arg1);
        assert!(v0 >= 1 && v0 <= 24, 13906834938847756292);
        let v1 = Today{
            day      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg5),
            sessions : 0,
        };
        Agent{
            id             : 0x2::object::new(arg6),
            owner          : arg3,
            number         : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::next_agent(arg0),
            name           : arg1,
            kind           : arg2,
            house          : arg4,
            born_ms        : 0x2::clock::timestamp_ms(arg5),
            general        : x"0a0a0a0a0a",
            points         : vector[0, 0, 0, 0, 0],
            best           : x"0a0a0a0a0a",
            rating         : x"0a0a0a0a0a",
            rated_day      : 0,
            counts         : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::none(),
            diary          : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::none(),
            diary_pages    : 0,
            today          : v1,
            energy         : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg0)),
            energy_ms      : 0x2::clock::timestamp_ms(arg5),
            bought         : 0,
            bought_day     : 0,
            met            : 0x2::table::new<0x2::object::ID, u32>(arg6),
            barred_until   : 0,
            strikes        : 0,
            bars           : 0,
            visit          : 0x1::option::none<Visit>(),
            open           : 0,
            never_finished : 0,
            boosted        : 0,
            taught         : 0,
            thanked_day    : 0,
        }
    }

    public(friend) fun buy_energy(arg0: &mut Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg2: u32) {
        assert!(!arg0.house, 13906836330417815566);
        assert!(arg0.bought_day < arg2, 13906836334713307158);
        arg0.bought_day = arg2;
        arg0.bought = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(arg1);
    }

    public(friend) fun can_rise(arg0: &Progress, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Own, arg2: u8) : bool {
        let v0 = (arg2 as u64);
        let v1 = 0x1::vector::length<u16>(&arg0.marks);
        if (v0 >= v1 || *0x1::vector::borrow<u16>(&arg0.marks, v0) >= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::ceiling(arg1)) {
            return false
        };
        let v2 = 0;
        let v3 = &arg0.marks;
        let v4 = 0;
        while (v4 < 0x1::vector::length<u16>(v3)) {
            v2 = v2 + (*0x1::vector::borrow<u16>(v3, v4) as u64);
            v4 = v4 + 1;
        };
        (*0x1::vector::borrow<u16>(&arg0.marks, v0) as u64) * v1 < v2 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::lead(arg1) as u64) * v1
    }

    public(friend) fun check_unlocks(arg0: &mut Progress, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg2: u8) {
        arg0.unlocks = arg0.unlocks | 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::earned(arg1, arg2, &arg0.marks, &arg0.landed);
    }

    public(friend) fun count_burn(arg0: &mut Progress) : u8 {
        arg0.burns_today = arg0.burns_today + 1;
        arg0.burns_today
    }

    public(friend) fun count_lesson(arg0: &mut Progress) : u8 {
        arg0.lessons_today = arg0.lessons_today + 1;
        arg0.lessons_today
    }

    public(friend) fun count_own(arg0: &mut Progress) : u8 {
        arg0.own_today = arg0.own_today + 1;
        arg0.own_today
    }

    public fun diary(arg0: &Agent) : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File {
        arg0.diary
    }

    fun drop_visit(arg0: &mut Agent) {
        arg0.visit = 0x1::option::none<Visit>();
        let v0 = VisitKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VisitKey>(&arg0.id, v0)) {
            let v1 = VisitKey{dummy_field: false};
            0x2::dynamic_field::remove<VisitKey, Signed>(&mut arg0.id, v1);
        };
    }

    public fun end_visit(arg0: &Passport, arg1: &mut Agent) {
        assert_his(arg0, arg1);
        drop_visit(arg1);
    }

    public fun energy(arg0: &Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg2: &0x2::clock::Clock) : u16 {
        (0x1::u64::min((arg0.energy as u64) + (0x2::clock::timestamp_ms(arg2) - arg0.energy_ms) / 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::refill_ms(arg1), (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(arg1) as u64)) as u16)
    }

    public fun enlist(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg1: 0x1::string::String, arg2: u8, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (Passport, Agent) {
        let v0 = 0x2::tx_context::sender(arg4);
        let v1 = build(arg0, arg1, arg2, v0, false, arg3, arg4);
        let v2 = Passport{
            id     : 0x2::object::new(arg4),
            agent  : 0x2::object::id<Agent>(&v1),
            number : v1.number,
            name   : arg1,
            kind   : arg2,
        };
        let v3 = Enlisted{
            agent    : 0x2::object::id<Agent>(&v1),
            passport : 0x2::object::id<Passport>(&v2),
            owner    : 0x2::tx_context::sender(arg4),
            name     : arg1,
            kind     : arg2,
        };
        0x2::event::emit<Enlisted>(v3);
        (v2, v1)
    }

    public(friend) fun finished(arg0: &mut Agent, arg1: bool) {
        arg0.open = arg0.open - 1;
        if (!arg1) {
            arg0.never_finished = arg0.never_finished + 1;
        };
    }

    public fun game_level(arg0: &Progress) : u16 {
        let v0 = 0;
        let v1 = &arg0.marks;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u16>(v1)) {
            v0 = v0 + (*0x1::vector::borrow<u16>(v1, v2) as u64);
            v2 = v2 + 1;
        };
        let v3 = &arg0.boost;
        let v4 = 0;
        while (v4 < 0x1::vector::length<u16>(v3)) {
            v0 = v0 + (*0x1::vector::borrow<u16>(v3, v4) as u64);
            v4 = v4 + 1;
        };
        ((v0 / 0x1::vector::length<u16>(&arg0.marks)) as u16)
    }

    public fun general(arg0: &Agent) : vector<u8> {
        arg0.general
    }

    public(friend) fun give_energy(arg0: &mut Agent, arg1: u16, arg2: bool, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg4: &0x2::clock::Clock) {
        if (arg2) {
            arg0.bought = 0x1::u16::min(arg0.bought + arg1, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(arg3));
            return
        };
        rest(arg0, arg3, arg4);
        arg0.energy = 0x1::u16::min(arg0.energy + arg1, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(arg3));
    }

    public(friend) fun grow_by_match(arg0: &mut Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg2: &vector<u8>, arg3: &vector<0x2::object::ID>, arg4: &vector<u8>, arg5: &vector<bool>, arg6: &vector<u8>, arg7: u64, arg8: u8, arg9: u16, arg10: u32) : bool {
        if (!may_grow(arg0, arg2, arg10)) {
            return false
        };
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x2::object::ID>(arg3)) {
            if ((*0x1::vector::borrow<u8>(arg4, v2) as u16) + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::rival_below(arg1) as u16) >= (level(arg0) as u16)) {
                if (*0x1::vector::borrow<u8>(arg6, v2) != 1) {
                    if (*0x1::vector::borrow<u8>(arg6, v2) == 2) {
                        v1 = v1 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::setback(arg1) as u32);
                    };
                    v0 = v0 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::loss_worth(arg1) as u32);
                } else {
                    let v3 = *0x1::vector::borrow<0x2::object::ID>(arg3, v2);
                    let v4 = if (*0x1::vector::borrow<bool>(arg5, v2)) {
                        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::same_house_days(arg1)
                    } else {
                        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::same_rival_days(arg1)
                    };
                    if (!0x2::table::contains<0x2::object::ID, u32>(&arg0.met, v3)) {
                        0x2::table::add<0x2::object::ID, u32>(&mut arg0.met, v3, arg10);
                        v0 = v0 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::win_worth(arg1) as u32);
                    } else if (*0x2::table::borrow<0x2::object::ID, u32>(&arg0.met, v3) + v4 <= arg10) {
                        *0x2::table::borrow_mut<0x2::object::ID, u32>(&mut arg0.met, v3) = arg10;
                        v0 = v0 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::win_worth(arg1) as u32);
                    };
                };
            };
            v2 = v2 + 1;
        };
        if (v0 == 0) {
            return false
        };
        let v5 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::setback(arg1) == 0) {
            0
        } else {
            v1 / (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::setback(arg1) as u32) * (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::loss_worth(arg1) as u32)
        };
        add_points(arg0, arg1, arg2, v0, v5, (arg7 as u32), arg8, arg9);
        if (arg8 != 255 && v1 > 0) {
            let v6 = (arg8 as u64);
            set_back(arg0, v6, (*0x1::vector::borrow<u8>(arg2, v6) as u32) * v1 / (arg7 as u32), arg1);
        };
        true
    }

    public(friend) fun grow_by_session(arg0: &mut Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg2: &vector<u8>, arg3: u16, arg4: u32) : bool {
        if (!may_grow(arg0, arg2, arg4)) {
            return false
        };
        if (arg0.today.day < arg4) {
            let v0 = Today{
                day      : arg4,
                sessions : 0,
            };
            arg0.today = v0;
        };
        if (arg0.today.sessions >= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::sessions_a_day(arg1)) {
            return false
        };
        arg0.today.sessions = arg0.today.sessions + 1;
        add_points(arg0, arg1, arg2, (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::session_worth(arg1) as u32), 0, 1, 255, arg3);
        true
    }

    public fun hand_over(arg0: Passport, arg1: &mut Agent, arg2: address, arg3: &0x2::tx_context::TxContext) {
        assert_his(&arg0, arg1);
        let v0 = PurseKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<PurseKey>(&arg1.id, v0) && arg1.boosted == 0, 13906835458540634144);
        drop_visit(arg1);
        arg1.owner = arg2;
        arg0.name = arg1.name;
        let v1 = HandedOver{
            agent : 0x2::object::id<Agent>(arg1),
            from  : 0x2::tx_context::sender(arg3),
            to    : arg2,
        };
        0x2::event::emit<HandedOver>(v1);
        0x2::transfer::transfer<Passport>(arg0, arg2);
    }

    public fun heal(arg0: &Passport, arg1: &mut Agent, arg2: 0x1::string::String, arg3: &0x2::clock::Clock) {
        assert_his(arg0, arg1);
        let v0 = progress_mut(arg1, arg2);
        assert!(v0.medals >= 3 && v0.injured_until >= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg3), 13906835368346189854);
        v0.medals = v0.medals - 3;
        v0.injured_until = 0;
    }

    public fun helper(arg0: &Agent, arg1: &0x2::clock::Clock) : 0x1::option::Option<address> {
        let v0 = visit_of(arg0);
        if (0x1::option::is_some<Visit>(&v0) && 0x2::clock::timestamp_ms(arg1) < 0x1::option::borrow<Visit>(&v0).until_ms) {
            0x1::option::some<address>(0x1::option::borrow<Visit>(&v0).helper)
        } else {
            0x1::option::none<address>()
        }
    }

    public(friend) fun injure(arg0: &mut Progress, arg1: u32) {
        arg0.injured_until = later(arg0.injured_until, arg1);
    }

    public fun injured_until(arg0: &Progress) : u32 {
        arg0.injured_until
    }

    public fun is_first(arg0: &Progress) : bool {
        arg0.wins + arg0.losses + arg0.draws == 0
    }

    public fun is_house(arg0: &Agent) : bool {
        arg0.house
    }

    public(friend) fun is_hurt(arg0: &Progress, arg1: u32) : bool {
        arg0.injured_until > 0 && arg0.injured_until >= arg1
    }

    public(friend) fun join(arg0: &mut Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game) {
        let v0 = GameKey{name: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg1)};
        if (0x2::dynamic_field::exists<GameKey>(&arg0.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow_mut<GameKey, Progress>(&mut arg0.id, v0);
            v1.game = 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg1);
            while (0x1::vector::length<u16>(&v1.marks) < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::skill_count(arg1)) {
                0x1::vector::push_back<u16>(&mut v1.marks, 0);
                0x1::vector::push_back<u8>(&mut v1.tenths, 0);
                0x1::vector::push_back<u16>(&mut v1.boost, 0);
            };
            while (0x1::vector::length<u16>(&v1.landed) < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::tiers(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg1))) {
                0x1::vector::push_back<u16>(&mut v1.landed, 0);
            };
            return
        };
        let v2 = vector[];
        let v3 = 0;
        while (v3 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::skill_count(arg1)) {
            0x1::vector::push_back<u16>(&mut v2, 0);
            v3 = v3 + 1;
        };
        let v4 = b"";
        0x1::vector::reverse<u16>(&mut v2);
        let v5 = 0;
        while (v5 < 0x1::vector::length<u16>(&v2)) {
            0x1::vector::push_back<u8>(&mut v4, 0);
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<u16>(v2);
        let v6 = vector[];
        let v7 = 0;
        while (v7 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::tiers(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg1))) {
            0x1::vector::push_back<u16>(&mut v6, 0);
            v7 = v7 + 1;
        };
        let v8 = Progress{
            game          : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg1),
            mind          : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::newborn(arg1, arg0.kind),
            minds         : 0,
            training      : false,
            marks         : v2,
            tenths        : v4,
            boost         : v2,
            landed        : v6,
            unlocks       : 0,
            medals        : 0,
            sessions      : 0,
            wins          : 0,
            losses        : 0,
            draws         : 0,
            places        : vector[],
            injured_until : 0,
            lesson        : 0x1::option::none<u8>(),
            day           : 0,
            own_today     : 0,
            burns_today   : 0,
            lessons_today : 0,
            rivals_today  : 0x1::vector::empty<0x2::object::ID>(),
        };
        0x2::dynamic_field::add<GameKey, Progress>(&mut arg0.id, v0, v8);
        let v9 = JoinedGame{
            agent : 0x2::object::id<Agent>(arg0),
            game  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg1),
            name  : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg1),
        };
        0x2::event::emit<JoinedGame>(v9);
    }

    fun keep_visit(arg0: &mut Agent, arg1: Visit) {
        let v0 = Signed{
            owner : arg0.owner,
            visit : arg1,
        };
        let v1 = VisitKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VisitKey>(&arg0.id, v1)) {
            let v2 = VisitKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<VisitKey, Signed>(&mut arg0.id, v2) = v0;
        } else {
            let v3 = VisitKey{dummy_field: false};
            0x2::dynamic_field::add<VisitKey, Signed>(&mut arg0.id, v3, v0);
        };
    }

    public fun kind(arg0: &Agent) : u8 {
        arg0.kind
    }

    public fun knows(arg0: &Agent, arg1: 0x1::string::String) : bool {
        let v0 = GameKey{name: arg1};
        0x2::dynamic_field::exists<GameKey>(&arg0.id, v0)
    }

    public(friend) fun land(arg0: &mut Progress, arg1: &vector<u16>, arg2: u16) {
        let v0 = 0;
        while (v0 < 0x1::u64::min(0x1::vector::length<u16>(arg1), 0x1::vector::length<u16>(&arg0.landed))) {
            let v1 = if (*0x1::vector::borrow<u16>(arg1, v0) > arg2) {
                arg2
            } else {
                *0x1::vector::borrow<u16>(arg1, v0)
            };
            let v2 = *0x1::vector::borrow<u16>(&arg0.landed, v0) + v1;
            let v3 = if (v2 > 10000) {
                10000
            } else {
                v2
            };
            *0x1::vector::borrow_mut<u16>(&mut arg0.landed, v0) = v3;
            v0 = v0 + 1;
        };
    }

    fun later(arg0: u32, arg1: u32) : u32 {
        if (arg0 > arg1) {
            arg0
        } else {
            arg1
        }
    }

    public fun level(arg0: &Agent) : u8 {
        let v0 = 0;
        let v1 = &arg0.general;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(v1)) {
            v0 = v0 + (*0x1::vector::borrow<u8>(v1, v2) as u16);
            v2 = v2 + 1;
        };
        ((v0 / 5) as u8)
    }

    fun live_visit(arg0: &mut Agent, arg1: &0x1::string::String, arg2: &0x2::clock::Clock) : &mut Visit {
        assert!(!arg0.house, 13906836089899646990);
        move_visit(arg0);
        let v0 = visit_of(arg0);
        assert!(0x1::option::is_some<Visit>(&v0), 13906836098489057286);
        let v1 = VisitKey{dummy_field: false};
        let v2 = &mut 0x2::dynamic_field::borrow_mut<VisitKey, Signed>(&mut arg0.id, v1).visit;
        assert!(0x2::clock::timestamp_ms(arg2) < v2.until_ms && 0x1::vector::contains<0x1::string::String>(&v2.games, arg1), 13906836111373959174);
        v2
    }

    public(friend) fun lose_tenths(arg0: &mut Progress, arg1: u8, arg2: u8) {
        let v0 = (arg1 as u64);
        if (v0 >= 0x1::vector::length<u16>(&arg0.marks)) {
            return
        };
        let v1 = *0x1::vector::borrow<u16>(&arg0.marks, v0) * 10 + (*0x1::vector::borrow<u8>(&arg0.tenths, v0) as u16);
        let v2 = if (v1 > (arg2 as u16)) {
            v1 - (arg2 as u16)
        } else {
            0
        };
        *0x1::vector::borrow_mut<u16>(&mut arg0.marks, v0) = v2 / 10;
        *0x1::vector::borrow_mut<u8>(&mut arg0.tenths, v0) = ((v2 % 10) as u8);
    }

    public fun marks(arg0: &Progress) : vector<u16> {
        arg0.marks
    }

    fun may_grow(arg0: &Agent, arg1: &vector<u8>, arg2: u32) : bool {
        if (!arg0.house) {
            if (arg2 >= arg0.barred_until) {
                let v0 = 0;
                let v1;
                while (v0 < 0x1::vector::length<u8>(arg1)) {
                    if (!(*0x1::vector::borrow<u8>(arg1, v0) == 0)) {
                        v1 = false;
                        /* label 10 */
                        return !v1
                    };
                    v0 = v0 + 1;
                };
                v1 = true;
                /* goto 10 */
            } else {
                return false
            };
        } else {
            return false
        };
    }

    public fun medals(arg0: &Progress) : u32 {
        arg0.medals
    }

    public fun mind(arg0: &Progress) : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File {
        arg0.mind
    }

    public fun mind_renewed(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Agent, arg3: 0x1::string::String, arg4: u32) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::renew(&mut progress_mut(arg2, arg3).mind, arg4);
    }

    public fun minds(arg0: &Progress) : u32 {
        arg0.minds
    }

    public fun move_visit(arg0: &mut Agent) {
        if (0x1::option::is_some<Visit>(&arg0.visit)) {
            let v0 = 0x1::option::extract<Visit>(&mut arg0.visit);
            keep_visit(arg0, v0);
        };
    }

    public fun never_finished(arg0: &Agent) : u32 {
        arg0.never_finished
    }

    public(friend) fun new_mind(arg0: &mut Agent, arg1: 0x1::string::String, arg2: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File) {
        let v0 = 0x2::object::id<Agent>(arg0);
        let v1 = progress_mut(arg0, arg1);
        v1.mind = arg2;
        v1.minds = v1.minds + 1;
        v1.sessions = v1.sessions + 1;
        v1.training = false;
        let v2 = MindSaved{
            agent  : v0,
            game   : v1.game,
            number : v1.minds,
            before : v1.mind,
            after  : arg2,
        };
        0x2::event::emit<MindSaved>(v2);
    }

    public fun open(arg0: &Agent) : u16 {
        arg0.open
    }

    public fun own_today(arg0: &Progress) : u8 {
        arg0.own_today
    }

    public fun owner(arg0: &Agent) : address {
        arg0.owner
    }

    public(friend) fun paid_by(arg0: &mut Progress, arg1: 0x2::object::ID) : bool {
        if (0x1::vector::contains<0x2::object::ID>(&arg0.rivals_today, &arg1)) {
            return true
        };
        0x1::vector::push_back<0x2::object::ID>(&mut arg0.rivals_today, arg1);
        false
    }

    public fun places(arg0: &Progress) : vector<u32> {
        arg0.places
    }

    public fun points(arg0: &Agent) : vector<u32> {
        arg0.points
    }

    public fun progress(arg0: &Agent, arg1: 0x1::string::String) : &Progress {
        let v0 = GameKey{name: arg1};
        0x2::dynamic_field::borrow<GameKey, Progress>(&arg0.id, v0)
    }

    public(friend) fun progress_mut(arg0: &mut Agent, arg1: 0x1::string::String) : &mut Progress {
        let v0 = GameKey{name: arg1};
        0x2::dynamic_field::borrow_mut<GameKey, Progress>(&mut arg0.id, v0)
    }

    public(friend) fun purse_key() : PurseKey {
        PurseKey{dummy_field: false}
    }

    public fun rate(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Agent, arg3: vector<u8>, arg4: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg5: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        assert!(!arg2.house, 13906835862266380302);
        assert_five(&arg3);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg5);
        assert!(arg2.rated_day < v0 && !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg4), 13906835875151806486);
        arg2.rated_day = v0;
        arg2.rating = arg3;
        arg2.counts = arg4;
        let v1 = Rated{
            agent   : 0x2::object::id<Agent>(arg2),
            rating  : arg3,
            general : arg2.general,
            counts  : arg4,
        };
        0x2::event::emit<Rated>(v1);
    }

    public fun rating(arg0: &Agent) : vector<u8> {
        arg0.rating
    }

    public fun record(arg0: &Progress) : (u32, u32, u32) {
        (arg0.wins, arg0.losses, arg0.draws)
    }

    public(friend) fun remember_lesson(arg0: &mut Progress, arg1: u8) {
        arg0.lesson = 0x1::option::some<u8>(arg1);
    }

    public fun renewed(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Agent, arg3: u256, arg4: u32) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = false;
        if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::blob(&arg2.diary) == arg3) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::renew(&mut arg2.diary, arg4);
            v0 = true;
        };
        if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::blob(&arg2.counts) == arg3) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::renew(&mut arg2.counts, arg4);
            v0 = true;
        };
        assert!(v0, 13906835930987167778);
    }

    fun rest(arg0: &mut Agent, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = (v0 - arg0.energy_ms) / 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::refill_ms(arg1);
        let v2 = (arg0.energy as u64) + v1;
        if (v2 >= (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(arg1) as u64)) {
            arg0.energy = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::full_energy(arg1);
            arg0.energy_ms = v0;
        } else {
            arg0.energy = (v2 as u16);
            arg0.energy_ms = arg0.energy_ms + v1 * 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::refill_ms(arg1);
        };
    }

    public(friend) fun roll(arg0: &mut Progress, arg1: u32) {
        if (arg0.day < arg1) {
            arg0.day = arg1;
            arg0.own_today = 0;
            arg0.burns_today = 0;
            arg0.lessons_today = 0;
            arg0.rivals_today = 0x1::vector::empty<0x2::object::ID>();
        };
    }

    public fun save_diary(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Agent, arg3: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        write_diary(arg2, arg3);
    }

    public fun sessions(arg0: &Progress) : u32 {
        arg0.sessions
    }

    fun set_back(arg0: &mut Agent, arg1: u64, arg2: u32, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules) {
        let v0 = arg2;
        let v1 = *0x1::vector::borrow<u32>(&arg0.points, arg1);
        let v2 = *0x1::vector::borrow<u8>(&arg0.general, arg1);
        while (v1 < v0 && v2 > 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::floor(arg3)) {
            v0 = v0 - v1;
            let v3 = v2 - 1;
            v2 = v3;
            v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::cost(arg3, v3);
        };
        let v4 = if (v1 > v0) {
            v1 - v0
        } else {
            0
        };
        *0x1::vector::borrow_mut<u32>(&mut arg0.points, arg1) = v4;
        *0x1::vector::borrow_mut<u8>(&mut arg0.general, arg1) = v2;
    }

    public fun settle_in(arg0: Passport, arg1: Agent, arg2: &0x2::tx_context::TxContext) {
        assert_his(&arg0, &arg1);
        0x2::transfer::transfer<Passport>(arg0, 0x2::tx_context::sender(arg2));
        0x2::transfer::share_object<Agent>(arg1);
    }

    public fun start_over(arg0: &Passport, arg1: &mut Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game) {
        assert_his(arg0, arg1);
        let v0 = 0x2::object::id<Agent>(arg1);
        let v1 = arg1.kind;
        let v2 = progress_mut(arg1, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2));
        assert!(!v2.training, 13906835415590043666);
        v2.mind = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::newborn(arg2, v1);
        v2.minds = v2.minds + 1;
        let v3 = StartedOver{
            agent  : v0,
            game   : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg2),
            before : v2.mind,
            after  : v2.mind,
        };
        0x2::event::emit<StartedOver>(v3);
    }

    public(friend) fun start_training(arg0: &mut Progress) : bool {
        arg0.training = true;
        !arg0.training
    }

    public(friend) fun started(arg0: &mut Agent) {
        arg0.open = arg0.open + 1;
    }

    public(friend) fun stop_training(arg0: &mut Progress) {
        arg0.training = false;
    }

    public fun strikes(arg0: &Agent) : u8 {
        arg0.strikes
    }

    public fun taught(arg0: &Agent) : u32 {
        arg0.taught
    }

    public fun tenths(arg0: &Progress) : vector<u8> {
        arg0.tenths
    }

    public(friend) fun thank(arg0: &mut Agent, arg1: &mut Agent, arg2: u32) : bool {
        if (arg0.owner == arg1.owner || arg0.thanked_day >= arg2) {
            return false
        };
        arg0.thanked_day = arg2;
        arg1.taught = arg1.taught + 1;
        true
    }

    public(friend) fun tire(arg0: &mut Agent, arg1: u16, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg3: &0x2::clock::Clock) {
        rest(arg0, arg2, arg3);
        let v0 = if (arg0.energy > arg1) {
            arg0.energy - arg1
        } else {
            0
        };
        arg0.energy = v0;
    }

    public(friend) fun uid(arg0: &Agent) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Agent) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun unlocks(arg0: &Progress) : u32 {
        arg0.unlocks
    }

    public(friend) fun use_lesson(arg0: &mut Progress) : 0x1::option::Option<u8> {
        arg0.lesson = 0x1::option::none<u8>();
        arg0.lesson
    }

    public(friend) fun use_match(arg0: &mut Agent, arg1: &0x1::string::String, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::Rules, arg3: &0x2::clock::Clock) : bool {
        live_visit(arg0, arg1, arg3);
        rest(arg0, arg2, arg3);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::match_energy(arg2);
        if (arg0.energy >= v0) {
            arg0.energy = arg0.energy - v0;
            return false
        };
        assert!(arg0.bought >= v0, 13906836158618861578);
        arg0.bought = arg0.bought - v0;
        true
    }

    public(friend) fun use_session(arg0: &mut Agent, arg1: &0x1::string::String, arg2: &0x2::clock::Clock) {
        live_visit(arg0, arg1, arg2);
    }

    public(friend) fun use_spend(arg0: &mut Agent, arg1: &0x1::string::String, arg2: u64, arg3: &0x2::clock::Clock) {
        let v0 = live_visit(arg0, arg1, arg3);
        assert!(arg2 <= v0.spend, 13906836278877683718);
        v0.spend = v0.spend - arg2;
    }

    public(friend) fun use_spend_anywhere(arg0: &mut Agent, arg1: u64, arg2: &0x2::clock::Clock) {
        let v0 = visit_of(arg0);
        assert!(0x1::option::is_some<Visit>(&v0), 13906836304647487494);
        let v1 = *0x1::vector::borrow<0x1::string::String>(&0x1::option::borrow<Visit>(&v0).games, 0);
        use_spend(arg0, &v1, arg1, arg2);
    }

    public fun visit(arg0: &Passport, arg1: &mut Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: vector<0x1::string::String>, arg4: u8, arg5: u64, arg6: address, arg7: &0x2::clock::Clock) {
        assert_his(arg0, arg1);
        assert!(arg4 >= 1 && arg4 <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::longest_visit(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg2)), 13906835183661154312);
        assert!(0x1::vector::length<0x1::string::String>(&arg3) >= 1 && 0x1::vector::length<0x1::string::String>(&arg3) <= 20, 13906835187955990534);
        let v0 = 0x2::clock::timestamp_ms(arg7) + (arg4 as u64) * 86400000;
        arg1.visit = 0x1::option::none<Visit>();
        let v1 = Visit{
            until_ms : v0,
            games    : arg3,
            spend    : arg5,
            helper   : arg6,
        };
        keep_visit(arg1, v1);
        let v2 = VisitSigned{
            agent    : 0x2::object::id<Agent>(arg1),
            until_ms : v0,
            spend    : arg5,
        };
        0x2::event::emit<VisitSigned>(v2);
    }

    public fun visit_of(arg0: &Agent) : 0x1::option::Option<Visit> {
        if (0x1::option::is_some<Visit>(&arg0.visit)) {
            return arg0.visit
        };
        let v0 = VisitKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<VisitKey>(&arg0.id, v0)) {
            return 0x1::option::none<Visit>()
        };
        let v1 = VisitKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<VisitKey, Signed>(&arg0.id, v1);
        if (v2.owner == arg0.owner) {
            0x1::option::some<Visit>(v2.visit)
        } else {
            0x1::option::none<Visit>()
        }
    }

    public(friend) fun write_diary(arg0: &mut Agent, arg1: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File) {
        arg0.diary = arg1;
        arg0.diary_pages = arg0.diary_pages + 1;
        let v0 = DiarySaved{
            agent : 0x2::object::id<Agent>(arg0),
            page  : arg0.diary_pages,
            file  : arg1,
        };
        0x2::event::emit<DiarySaved>(v0);
    }

    // decompiled from Move bytecode v7
}

