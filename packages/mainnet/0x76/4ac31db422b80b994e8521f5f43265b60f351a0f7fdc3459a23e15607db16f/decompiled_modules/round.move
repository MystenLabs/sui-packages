module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::round {
    struct EntriesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Entries has store {
        matches: vector<Match>,
        sessions: vector<Session>,
    }

    struct Seat has copy, drop, store {
        agent: 0x2::object::ID,
        owner: address,
        house: bool,
        kind: u8,
        mind: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        general: vector<u8>,
        marks: vector<u16>,
        boost: vector<u16>,
        unlocks: u32,
        level: u8,
        game_level: u16,
        bought: bool,
        applied: bool,
    }

    struct Match has store {
        game: 0x2::object::ID,
        book: 0x1::string::String,
        size: u8,
        code: vector<u8>,
        chosen: bool,
        seats: vector<Seat>,
        state: u8,
        scores: vector<u64>,
        moves: vector<u8>,
        record: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        best_skill: vector<u8>,
        worst_skill: vector<u8>,
        used_lesson: vector<bool>,
        let_down: vector<u8>,
        agree: u32,
        disagree: u32,
    }

    struct Session has store {
        game: 0x2::object::ID,
        book: 0x1::string::String,
        code: vector<u8>,
        agent: 0x2::object::ID,
        price: u64,
        skill: u8,
        before: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        plan: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        general: vector<u8>,
        marks: vector<u16>,
        boost: vector<u16>,
        unlocks: u32,
        after: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        state: u8,
        mentor: 0x1::option::Option<0x2::object::ID>,
        mentor_mind: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct Round has key {
        id: 0x2::object::UID,
        day: u32,
        sealed_ms: u64,
        deadline_ms: u64,
        seed: vector<u8>,
        rules_version: u32,
        kit: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        matches: vector<Match>,
        sessions: vector<Session>,
    }

    struct CheckKey has copy, drop, store {
        match_number: u64,
        by: address,
    }

    struct RoundSealed has copy, drop {
        round: 0x2::object::ID,
        seed: vector<u8>,
        matches: u64,
        sessions: u64,
        deadline_ms: u64,
    }

    struct Result has copy, drop {
        round: 0x2::object::ID,
        number: u64,
        game: 0x2::object::ID,
        scores: vector<u64>,
        moves: vector<u8>,
        record: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
    }

    struct Paid has copy, drop {
        round: 0x2::object::ID,
        number: u64,
        agent: 0x2::object::ID,
        place: u8,
        of: u8,
        grew: bool,
        marks: vector<u16>,
    }

    struct Checked has copy, drop {
        round: 0x2::object::ID,
        number: u64,
        by: address,
        agrees: bool,
        moves: vector<u8>,
    }

    struct Taught has copy, drop {
        round: 0x2::object::ID,
        number: u64,
        pupil: 0x2::object::ID,
        mentor: 0x2::object::ID,
        game: 0x2::object::ID,
        counts: bool,
    }

    struct NeverCame has copy, drop {
        round: 0x2::object::ID,
        number: u64,
        agent: 0x2::object::ID,
    }

    fun sessions(arg0: &Round) : &vector<Session> {
        let v0 = EntriesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<EntriesKey>(&arg0.id, v0)) {
            let v2 = EntriesKey{dummy_field: false};
            &0x2::dynamic_field::borrow<EntriesKey, Entries>(&arg0.id, v2).sessions
        } else {
            &arg0.sessions
        }
    }

    public fun add_match(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg2: bool) {
        assert!(arg0.sealed_ms == 0, 13906834998979330083);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_open(arg1), 13906835003272593417);
        assert!(0x1::vector::length<Match>(matches(arg0)) < 200, 13906835007567429639);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::code(arg1);
        let v1 = Match{
            game        : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg1),
            book        : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg1),
            size        : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::seats(arg1),
            code        : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::hash(&v0),
            chosen      : arg2,
            seats       : 0x1::vector::empty<Seat>(),
            state       : 0,
            scores      : vector[],
            moves       : b"",
            record      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::none(),
            best_skill  : b"",
            worst_skill : b"",
            used_lesson : vector[],
            let_down    : b"",
            agree       : 0,
            disagree    : 0,
        };
        0x1::vector::push_back<Match>(matches_mut(arg0), v1);
    }

    public fun apply(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: u64, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg6: &0x2::clock::Clock) {
        let v0 = 0x2::object::id<Round>(arg0);
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg6);
        let v2 = matches_mut(arg0);
        let v3 = 0x1::vector::borrow_mut<Match>(v2, arg2);
        assert!(v3.state == 1, 13906835780662591511);
        assert!(v3.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg5), 13906835784956641289);
        let v4 = *0x1::vector::borrow<Seat>(&v3.seats, arg3);
        assert!(v4.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4), 13906835793547624473);
        assert!(!v4.applied, 13906835797842329621);
        0x1::vector::borrow_mut<Seat>(&mut v3.seats, arg3).applied = true;
        let v5 = 0x1::vector::borrow<Match>(matches(arg0), arg2);
        let v6 = *0x1::vector::borrow<u64>(&v5.scores, arg3);
        let v7 = 0x1::vector::length<Seat>(&v5.seats) - 1;
        let v8 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg5);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg4, true);
        let v9 = b"";
        let v10 = vector[];
        let v11 = b"";
        let v12 = 0x1::vector::empty<0x2::object::ID>();
        let v13 = 0;
        let v14 = 0;
        let v15 = 0;
        let v16 = 0;
        while (v16 < 0x1::vector::length<Seat>(&v5.seats)) {
            if (v16 != arg3) {
                let v17 = 0x1::vector::borrow<Seat>(&v5.seats, v16);
                let v18 = *0x1::vector::borrow<u64>(&v5.scores, v16);
                let v19 = if (v6 > v18) {
                    1
                } else if (v6 < v18) {
                    2
                } else {
                    0
                };
                if (v19 == 1) {
                    v15 = v15 + 1;
                };
                if (v19 == 2) {
                    v14 = v14 + 1;
                    if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::crushing(v8, v18 - v6)) {
                        v13 = v13 + 1;
                    };
                };
                if (v17.game_level + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rival_below(v8) >= v4.game_level) {
                    0x1::vector::push_back<0x2::object::ID>(&mut v12, v17.agent);
                    0x1::vector::push_back<u8>(&mut v11, v17.level);
                    0x1::vector::push_back<bool>(&mut v10, v17.house);
                    0x1::vector::push_back<u8>(&mut v9, v19);
                };
            };
            v16 = v16 + 1;
        };
        let v20 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg5)) {
            if (!v4.bought) {
                let v21 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::strengths(arg5);
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::grow_by_match(arg4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), &v21, &v12, &v11, &v10, &v9, v7, *0x1::vector::borrow<u8>(&v5.let_down, arg3), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::middle(arg1), v1)
            } else {
                false
            }
        } else {
            false
        };
        if (v13 > 0 && !v4.house) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::tire(arg4, (((0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::beating_energy(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1)) as u64) * v13 / v7) as u16), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg6);
        };
        let v22 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg4, v5.book);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::roll(v22, v1);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_result(v22, v14, v7 - v15 - v14);
        if (!v4.house && !(v1 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::barred_until(arg4))) {
            let v23 = false;
            let v24 = false;
            let v25 = 0;
            let v26 = 0;
            let v27 = 0;
            while (v27 < 0x1::vector::length<Seat>(&v5.seats)) {
                if (v27 != arg3) {
                    let v28 = 0x1::vector::borrow<Seat>(&v5.seats, v27);
                    let v29 = *0x1::vector::borrow<u64>(&v5.scores, v27);
                    let v30 = if (v6 > v29) {
                        if (v28.game_level + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rival_below(v8) >= v4.game_level) {
                            !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::paid_by(v22, v28.agent)
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v30) {
                        let v31 = if (v5.chosen) {
                            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::chosen_marks(v8)
                        } else {
                            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::marks_for_win(v8, v6 - v29)
                        };
                        v26 = v26 + (v31 as u64);
                        v24 = true;
                        if (v28.game_level >= v4.game_level + 10) {
                            v23 = true;
                        };
                    };
                    if (v6 < v29) {
                        v25 = v25 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::marks_for_loss(v8, v29 - v6) as u64);
                    };
                };
                v27 = v27 + 1;
            };
            if (v26 > 0) {
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_tenths(v22, v8, *0x1::vector::borrow<u8>(&v5.best_skill, arg3), ((v26 / v7) as u8));
            };
            if (v24 && v15 > v14) {
                let v32 = if (v23) {
                    2
                } else {
                    1
                };
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_medals(v22, v32);
            };
            if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_first(v22)) {
                let v33 = &v5.seats;
                let v34 = 0;
                while (v34 < 0x1::vector::length<Seat>(v33)) {
                    let v35 = 0x1::vector::borrow<Seat>(v33, v34);
                    let v36 = v35.house || v35.agent == v4.agent;
                    if (!v36) {
                        /* label 83 */
                        /* label 84 */
                        if (!false) {
                            if (v25 > 0) {
                                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::lose_tenths(v22, *0x1::vector::borrow<u8>(&v5.worst_skill, arg3), ((v25 / v7) as u8));
                            };
                            if (v13 * 2 > v7) {
                                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::injure(v22, v1 + 1);
                            };
                        };
                        if (*0x1::vector::borrow<bool>(&v5.used_lesson, arg3)) {
                            let v37 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_lesson(v22);
                            if (0x1::option::is_some<u8>(&v37)) {
                                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v22, v8, *0x1::option::borrow<u8>(&v37));
                            };
                        };
                        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::check_unlocks(v22, arg5, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::kind(arg4));
                        /* goto 95 */
                    } else {
                        /* goto 96 */
                    };
                };
            } else {
                /* goto 98 */
            };
        };
        /* label 95 */
        let v38 = Paid{
            round  : v0,
            number : arg2,
            agent  : v4.agent,
            place  : place(v5, arg3),
            of     : (0x1::vector::length<Seat>(&v5.seats) as u8),
            grew   : v20,
            marks  : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::marks(v22),
        };
        0x2::event::emit<Paid>(v38);
        return
        /* label 96 */
        /* goto 74 */
        continue;
        /* goto 83 */
        /* label 98 */
        /* goto 84 */
    }

    public fun begin(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x2::tx_context::TxContext) : Round {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = Round{
            id            : 0x2::object::new(arg2),
            day           : 0,
            sealed_ms     : 0,
            deadline_ms   : 0,
            seed          : b"",
            rules_version : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules_version(arg1),
            kit           : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::kit(arg1),
            matches       : 0x1::vector::empty<Match>(),
            sessions      : 0x1::vector::empty<Session>(),
        };
        let v1 = EntriesKey{dummy_field: false};
        let v2 = Entries{
            matches  : 0x1::vector::empty<Match>(),
            sessions : 0x1::vector::empty<Session>(),
        };
        0x2::dynamic_field::add<EntriesKey, Entries>(&mut v0.id, v1, v2);
        v0
    }

    public fun check(arg0: &mut Round, arg1: u64, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::object::id<Round>(arg0);
        let v1 = 0x2::tx_context::sender(arg3);
        let v2 = CheckKey{
            match_number : arg1,
            by           : v1,
        };
        let v3 = 0x2::dynamic_field::exists<CheckKey>(&arg0.id, v2);
        let v4 = matches_mut(arg0);
        let v5 = 0x1::vector::borrow_mut<Match>(v4, arg1);
        assert!(v5.state == 1 && 0x1::vector::length<u8>(&arg2) == 32, 13906836734145331223);
        assert!(!v3, 13906836738440167445);
        let v6 = arg2 == v5.moves;
        if (v6) {
            v5.agree = v5.agree + 1;
        } else {
            v5.disagree = v5.disagree + 1;
        };
        0x2::dynamic_field::add<CheckKey, bool>(&mut arg0.id, v2, v6);
        let v7 = Checked{
            round  : v0,
            number : arg1,
            by     : v1,
            agrees : v6,
            moves  : arg2,
        };
        0x2::event::emit<Checked>(v7);
    }

    public fun checks(arg0: &Match) : (u32, u32) {
        (arg0.agree, arg0.disagree)
    }

    fun deliver(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg6: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: vector<u8>, arg9: vector<u16>, arg10: 0x1::option::Option<u8>, arg11: &0x2::clock::Clock) : bool {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg2, arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg11);
        let v1 = 0x1::vector::borrow_mut<Session>(sessions_mut(arg0), arg3);
        assert!(v1.state == 0, 13906836308943437845);
        assert!(v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg5), 13906836313237618697);
        let v2 = if (v1.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4)) {
            if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg6)) {
                !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg7)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13906836317533634585);
        let v3 = v1.book;
        let v4 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg4, v3));
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::same(&v4, &v1.before), 13906836326123175955);
        v1.state = 1;
        v1.after = arg6;
        let v5 = v1.price > 0;
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg4, true);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::new_mind(arg4, v3, arg6);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::write_diary(arg4, arg7);
        if (!v5 && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg5)) {
            let v6 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::strengths(arg5);
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::grow_by_session(arg4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg2), &v6, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::middle(arg2), v0);
        };
        if (v0 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::barred_until(arg4)) {
            return !v5
        };
        let v7 = true;
        let v8 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg4, v3);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::roll(v8, v0);
        let v9 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg5);
        if (v5) {
            let v10 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v8, v9, v1.skill)) {
                true
            } else {
                let v11 = &arg8;
                let v12 = 0;
                let v10;
                while (v12 < 0x1::vector::length<u8>(v11)) {
                    if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v8, v9, *0x1::vector::borrow<u8>(v11, v12))) {
                        /* label 35 */
                        v10 = true;
                        /* goto 36 */
                    } else {
                        /* goto 40 */
                    };
                };
                v10
            };
            /* label 36 */
            v7 = v10;
            /* label 37 */
            if (!v5) {
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::land(v8, &arg9, 40);
            };
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::check_unlocks(v8, arg5, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::kind(arg4));
            return v7
            /* label 40 */
            /* goto 30 */
            continue;
            /* goto 35 */
        };
        if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_hurt(v8, v0)) {
            let v13 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::session_marks(v9);
            let v14 = b"";
            0x1::vector::reverse<u8>(&mut arg8);
            let v15 = 0;
            while (v15 < 0x1::vector::length<u8>(&arg8)) {
                let v16 = 0x1::vector::pop_back<u8>(&mut arg8);
                if (v13 > 0 && !0x1::vector::contains<u8>(&v14, &v16)) {
                    0x1::vector::push_back<u8>(&mut v14, v16);
                    if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v8, v9, v16)) {
                        v13 = v13 - 1;
                    };
                };
                v15 = v15 + 1;
            };
            0x1::vector::destroy_empty<u8>(arg8);
            if (0x1::option::is_some<u8>(&arg10) && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::count_lesson(v8) == 1) {
                let v17 = *0x1::option::borrow<u8>(&arg10);
                let v18 = 0;
                while (v18 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::lesson_marks(v9)) {
                    0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v8, v9, v17);
                    v18 = v18 + 1;
                };
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::remember_lesson(v8, v17);
                /* goto 37 */
            } else {
                /* goto 37 */
            };
        } else {
            /* goto 37 */
        };
    }

    fun free_session(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: &0x2::clock::Clock) {
        let v0 = 0x2::object::id<Round>(arg0);
        assert!(0x2::clock::timestamp_ms(arg4) > arg0.deadline_ms, 13906836648245985303);
        let v1 = 0x1::vector::borrow_mut<Session>(sessions_mut(arg0), arg1);
        assert!(v1.state == 0, 13906836656835788821);
        assert!(v1.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2) && v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg3), 13906836661131018265);
        v1.state = 2;
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::stop_training(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg2, v1.book));
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg2, false);
        let v2 = NeverCame{
            round  : v0,
            number : arg1,
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2),
        };
        0x2::event::emit<NeverCame>(v2);
    }

    public fun match_at(arg0: &Round, arg1: u64) : &Match {
        0x1::vector::borrow<Match>(matches(arg0), arg1)
    }

    fun matches(arg0: &Round) : &vector<Match> {
        let v0 = EntriesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<EntriesKey>(&arg0.id, v0)) {
            let v2 = EntriesKey{dummy_field: false};
            &0x2::dynamic_field::borrow<EntriesKey, Entries>(&arg0.id, v2).matches
        } else {
            &arg0.matches
        }
    }

    fun matches_mut(arg0: &mut Round) : &mut vector<Match> {
        let v0 = EntriesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<EntriesKey>(&arg0.id, v0)) {
            let v2 = EntriesKey{dummy_field: false};
            &mut 0x2::dynamic_field::borrow_mut<EntriesKey, Entries>(&mut arg0.id, v2).matches
        } else {
            &mut arg0.matches
        }
    }

    public fun mentor_of(arg0: &Round, arg1: u64) : (0x1::option::Option<0x2::object::ID>, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File) {
        (0x1::vector::borrow<Session>(sessions(arg0), arg1).mentor, 0x1::vector::borrow<Session>(sessions(arg0), arg1).mentor_mind)
    }

    fun pin_session(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: u64, arg4: u8, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: &0x2::clock::Clock) {
        assert!(arg0.sealed_ms == 0, 13906835205137760291);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg6);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_open(arg2), 13906835213725990921);
        assert!(0x1::vector::length<Session>(sessions(arg0)) < 200, 13906835218020827143);
        assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg5), 13906835222316974105);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_may_play(arg1, v0);
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::join(arg1, arg2);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg1, v1);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::roll(v2, v0);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::start_training(v2), 13906835256676057103);
        if (arg3 == 0) {
            assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::count_own(v2) == 1, 13906835260971155473);
        } else {
            assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::count_burn(v2) <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::burns_a_day(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2)), 13906835269561090065);
            assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_hurt(v2, v0) && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::can_rise(v2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2), arg4), 13906835278152073249);
        };
        let v3 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::code(arg2);
        let v4 = Session{
            game        : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg2),
            book        : v1,
            code        : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::hash(&v3),
            agent       : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1),
            price       : arg3,
            skill       : arg4,
            before      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(v2),
            plan        : arg5,
            general     : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::general(arg1),
            marks       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::marks(v2),
            boost       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost(v2),
            unlocks     : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::unlocks(v2),
            after       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::none(),
            state       : 0,
            mentor      : 0x1::option::none<0x2::object::ID>(),
            mentor_mind : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::none(),
        };
        0x1::vector::push_back<Session>(sessions_mut(arg0), v4);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::started(arg1);
    }

    public fun place(arg0: &Match, arg1: u64) : u8 {
        let v0 = &arg0.scores;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(v0)) {
            if (*0x1::vector::borrow<u64>(v0, v2) > *0x1::vector::borrow<u64>(&arg0.scores, arg1)) {
                v1 = v1 + 1;
            };
            v2 = v2 + 1;
        };
        1 + (v1 as u8)
    }

    public fun release_match(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: u64, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x2::clock::Clock) {
        let v0 = 0x2::object::id<Round>(arg0);
        assert!(0x2::clock::timestamp_ms(arg5) > arg0.deadline_ms, 13906836515101999127);
        let v1 = 0x1::vector::borrow_mut<Match>(matches_mut(arg0), arg2);
        assert!(v1.state != 1, 13906836523691802645);
        v1.state = 2;
        let v2 = 0x1::vector::borrow_mut<Seat>(&mut v1.seats, arg3);
        assert!(v2.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4), 13906836536576966681);
        assert!(!v2.applied, 13906836540871671829);
        v2.applied = true;
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg4, false);
        if (!v2.house) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::give_energy(arg4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::match_energy(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1)), v2.bought, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg5);
        };
        let v3 = NeverCame{
            round  : v0,
            number : arg2,
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4),
        };
        0x2::event::emit<NeverCame>(v3);
    }

    public fun release_paid<T0>(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::Vault<T0>, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: &0x2::clock::Clock) {
        abort 13906836596706902047
    }

    public fun release_session(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: &0x2::clock::Clock) {
        assert!(0x1::vector::borrow<Session>(sessions(arg0), arg1).price == 0, 13906836575231803419);
        free_session(arg0, arg1, arg2, arg3, arg4);
    }

    public fun release_upgrade<T0>(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::Lofi<T0>, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: &0x2::clock::Clock) {
        let v0 = 0x1::vector::borrow<Session>(sessions(arg0), arg1).price;
        assert!(v0 > 0, 13906836618181476379);
        free_session(arg0, arg1, arg2, arg4, arg5);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::give_back<T0>(arg2, v0);
    }

    public fun report(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: vector<u64>, arg6: vector<u8>, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<bool>, arg11: vector<u8>) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = 0x2::object::id<Round>(arg2);
        let v1 = 0x1::vector::borrow_mut<Match>(matches_mut(arg2), arg3);
        assert!(v1.state == 0, 13906835634633572373);
        assert!(v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg4), 13906835638927753225);
        let v2 = 0x1::vector::length<Seat>(&v1.seats);
        let v3 = if (0x1::vector::length<u64>(&arg5) == v2) {
            if (0x1::vector::length<u8>(&arg6) == 32) {
                !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg7)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906835647518736409);
        let v4 = if (0x1::vector::length<u8>(&arg8) == v2) {
            if (0x1::vector::length<u8>(&arg9) == v2) {
                0x1::vector::length<bool>(&arg10) == v2
            } else {
                false
            }
        } else {
            false
        };
        assert!(v4, 13906835651813703705);
        if (0x1::vector::length<u8>(&arg11) == v2) {
            let v5 = &arg11;
            let v6 = 0;
            let v7;
            while (v6 < 0x1::vector::length<u8>(v5)) {
                let v8 = 0x1::vector::borrow<u8>(v5, v6);
                let v9 = *v8 == 255 || *v8 < 5 && *v8 != 3;
                if (!v9) {
                    v7 = false;
                    /* label 36 */
                    /* label 37 */
                    assert!(v7, 13906835660403638297);
                    v1.state = 1;
                    v1.scores = arg5;
                    v1.moves = arg6;
                    v1.record = arg7;
                    v1.best_skill = arg8;
                    v1.worst_skill = arg9;
                    v1.used_lesson = arg10;
                    v1.let_down = arg11;
                    let v10 = Result{
                        round  : v0,
                        number : arg3,
                        game   : v1.game,
                        scores : arg5,
                        moves  : arg6,
                        record : arg7,
                    };
                    0x2::event::emit<Result>(v10);
                    return
                };
                v6 = v6 + 1;
            };
            v7 = true;
            /* goto 36 */
        } else {
            /* goto 37 */
        };
    }

    public fun scores(arg0: &Match) : vector<u64> {
        arg0.scores
    }

    entry fun seal(arg0: Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &0x2::random::Random, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.sealed_ms == 0, 13906835492900569123);
        let v0 = 0x1::vector::length<Match>(matches(&arg0));
        let v1 = 0x1::vector::length<Session>(sessions(&arg0));
        assert!(v0 + v1 > 0, 13906835501488668679);
        let v2 = matches(&arg0);
        let v3 = 0;
        let v4;
        while (v3 < 0x1::vector::length<Match>(v2)) {
            let v5 = 0x1::vector::borrow<Match>(v2, v3);
            if (!(0x1::vector::length<Seat>(&v5.seats) == (v5.size as u64))) {
                v4 = false;
                /* label 11 */
                assert!(v4, 13906835505783898123);
                arg0.day = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg3);
                arg0.sealed_ms = 0x2::clock::timestamp_ms(arg3);
                arg0.deadline_ms = arg0.sealed_ms + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::deliver_within_ms(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1));
                let v6 = 0x2::random::new_generator(arg2, arg4);
                arg0.seed = 0x2::random::generate_bytes(&mut v6, 32);
                let v7 = RoundSealed{
                    round       : 0x2::object::id<Round>(&arg0),
                    seed        : arg0.seed,
                    matches     : v0,
                    sessions    : v1,
                    deadline_ms : arg0.deadline_ms,
                };
                0x2::event::emit<RoundSealed>(v7);
                0x2::transfer::share_object<Round>(arg0);
                return
            };
            v3 = v3 + 1;
        };
        v4 = true;
        /* goto 11 */
    }

    public fun seat(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: &0x2::clock::Clock) {
        assert!(arg0.sealed_ms == 0, 13906835050518937635);
        let v0 = 0x1::vector::length<Match>(matches(arg0));
        assert!(v0 > 0, 13906835063402004487);
        let v1 = 0x1::vector::borrow_mut<Match>(matches_mut(arg0), v0 - 1);
        assert!(v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg3), 13906835071992070153);
        assert!(0x1::vector::length<Seat>(&v1.seats) < (v1.size as u64), 13906835076287168523);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_may_play(arg2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg4));
        let v2 = v1.book;
        let v3 = false;
        if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg2)) {
            let v4 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg3);
            v3 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_match(arg2, &v4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg4);
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::join(arg2, arg3);
        };
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::knows(arg2, v2), 13906835110646775817);
        let v5 = 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2);
        let v6 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::owner(arg2);
        let v7 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg2);
        let v8 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg2, v2);
        let v9 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::game_level(v8);
        let v10 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::marks(v8);
        let v11 = &v1.seats;
        let v12 = 0;
        while (v12 < 0x1::vector::length<Seat>(v11)) {
            let v13 = 0x1::vector::borrow<Seat>(v11, v12);
            assert!(v13.agent != v5, 13906835140711677963);
            if (!v7 && !v13.house) {
                assert!(v13.owner != v6, 13906835149301612555);
                let v14 = if (v13.game_level > v9) {
                    v13.game_level - v9
                } else {
                    v9 - v13.game_level
                };
                assert!(v1.chosen || v14 <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::level_gap(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1)), 13906835157891678221);
            };
            v12 = v12 + 1;
        };
        let v15 = Seat{
            agent      : v5,
            owner      : v6,
            house      : v7,
            kind       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::kind(arg2),
            mind       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(v8),
            general    : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::general(arg2),
            marks      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::marks(v8),
            boost      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::yeti::lift(arg2, arg1, &v10, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost(v8), arg4),
            unlocks    : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::unlocks(v8),
            level      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::level(arg2),
            game_level : v9,
            bought     : v3,
            applied    : false,
        };
        0x1::vector::push_back<Seat>(&mut v1.seats, v15);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::started(arg2);
    }

    public fun seed(arg0: &Round) : vector<u8> {
        arg0.seed
    }

    public fun seed_of(arg0: &Round, arg1: bool, arg2: u64) : vector<u8> {
        let v0 = arg0.seed;
        let v1 = if (arg1) {
            b"match"
        } else {
            b"session"
        };
        0x1::vector::append<u8>(&mut v0, v1);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::hash::sha2_256(v0)
    }

    fun sessions_mut(arg0: &mut Round) : &mut vector<Session> {
        let v0 = EntriesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<EntriesKey>(&arg0.id, v0)) {
            let v2 = EntriesKey{dummy_field: false};
            &mut 0x2::dynamic_field::borrow_mut<EntriesKey, Entries>(&mut arg0.id, v2).sessions
        } else {
            &mut arg0.sessions
        }
    }

    public fun skill_upgrade<T0>(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::Lofi<T0>, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: u8, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: &0x2::clock::Clock) {
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg3), 13906835449950634015);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::burn_price(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg3)) > 0, 13906835454245339163);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::hold<T0>(arg1, arg2, arg3, arg6);
        pin_session(arg0, arg1, arg3, v0, arg4, arg5, arg6);
    }

    public fun skill_upgraded<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::Lofi<T0>, arg6: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg9: vector<u8>, arg10: vector<u16>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::borrow<Session>(sessions(arg2), arg3).price;
        let v1 = 0x1::vector::borrow<Session>(sessions(arg2), arg3).book;
        assert!(v0 > 0, 13906836257404223515);
        if (deliver(arg2, arg0, arg1, arg3, arg4, arg6, arg7, arg8, arg9, arg10, 0x1::option::none<u8>(), arg11)) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::settle_held<T0>(arg4, arg5, v0, v1, arg12);
        } else {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::lofi::give_back<T0>(arg4, v0);
        };
    }

    public fun train(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg4: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg2);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_session(arg1, &v0, arg4);
        pin_session(arg0, arg1, arg2, 0, 255, arg3, arg4);
    }

    public fun train_paid<T0>(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::Vault<T0>, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: u8, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: &0x2::clock::Clock) {
        abort 13906835424180830239
    }

    public fun train_with(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg5: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg3);
        train(arg0, arg1, arg3, arg4, arg5);
        assert!(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2) != 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1) && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::knows(arg2, v0), 13906835368346124317);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_may_play(arg2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg5));
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg2, v0);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg2) || 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::sessions(v1) > 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::sessions(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg1, v0)), 13906835385525993501);
        let v2 = 0x1::vector::length<Session>(sessions(arg0)) - 1;
        let v3 = 0x1::vector::borrow_mut<Session>(sessions_mut(arg0), v2);
        v3.mentor = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2));
        v3.mentor_mind = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(v1);
    }

    public fun trained(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg6: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: vector<u8>, arg9: vector<u16>, arg10: 0x1::option::Option<u8>, arg11: &0x2::clock::Clock) {
        assert!(0x1::vector::borrow<Session>(sessions(arg2), arg3).price == 0, 13906836124260237339);
        assert!(0x1::option::is_none<0x2::object::ID>(&0x1::vector::borrow<Session>(sessions(arg2), arg3).mentor), 13906836128555335709);
        deliver(arg2, arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
    }

    public fun trained_paid<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::Vault<T0>, arg6: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg9: vector<u8>, arg10: vector<u16>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        abort 13906836218749779999
    }

    public fun trained_with(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg6: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg9: vector<u8>, arg10: vector<u16>, arg11: 0x1::option::Option<u8>, arg12: &0x2::clock::Clock) {
        assert!(0x1::vector::borrow<Session>(sessions(arg2), arg3).mentor == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg5)), 13906836167210041373);
        deliver(arg2, arg0, arg1, arg3, arg4, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        let v0 = Taught{
            round  : 0x2::object::id<Round>(arg2),
            number : arg3,
            pupil  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4),
            mentor : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg5),
            game   : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg6),
            counts : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::thank(arg4, arg5, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg12)),
        };
        0x2::event::emit<Taught>(v0);
    }

    // decompiled from Move bytecode v7
}

