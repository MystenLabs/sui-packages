module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::round {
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

    public fun add_match(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg2: bool) {
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_open(arg1), 13906834878718541833);
        assert!(0x1::vector::length<Match>(&arg0.matches) < 200, 13906834883013378055);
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
        0x1::vector::push_back<Match>(&mut arg0.matches, v1);
    }

    public fun apply(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: u64, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg6: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg6);
        let v1 = 0x1::vector::borrow_mut<Match>(&mut arg0.matches, arg2);
        assert!(v1.state == 1, 13906835613158866967);
        assert!(v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg5), 13906835617452916745);
        let v2 = *0x1::vector::borrow<Seat>(&v1.seats, arg3);
        assert!(v2.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4), 13906835626043899929);
        assert!(!v2.applied, 13906835630338605077);
        0x1::vector::borrow_mut<Seat>(&mut v1.seats, arg3).applied = true;
        let v3 = 0x1::vector::borrow<Match>(&arg0.matches, arg2);
        let v4 = *0x1::vector::borrow<u64>(&v3.scores, arg3);
        let v5 = 0x1::vector::length<Seat>(&v3.seats) - 1;
        let v6 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg5);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg4, true);
        let v7 = b"";
        let v8 = vector[];
        let v9 = b"";
        let v10 = 0x1::vector::empty<0x2::object::ID>();
        let v11 = 0;
        let v12 = 0;
        let v13 = 0;
        let v14 = 0;
        while (v14 < 0x1::vector::length<Seat>(&v3.seats)) {
            if (v14 != arg3) {
                let v15 = 0x1::vector::borrow<Seat>(&v3.seats, v14);
                let v16 = *0x1::vector::borrow<u64>(&v3.scores, v14);
                let v17 = if (v4 > v16) {
                    1
                } else if (v4 < v16) {
                    2
                } else {
                    0
                };
                if (v17 == 1) {
                    v13 = v13 + 1;
                };
                if (v17 == 2) {
                    v12 = v12 + 1;
                    if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::crushing(v6, v16 - v4)) {
                        v11 = v11 + 1;
                    };
                };
                if (v15.game_level + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rival_below(v6) >= v2.game_level) {
                    0x1::vector::push_back<0x2::object::ID>(&mut v10, v15.agent);
                    0x1::vector::push_back<u8>(&mut v9, v15.level);
                    0x1::vector::push_back<bool>(&mut v8, v15.house);
                    0x1::vector::push_back<u8>(&mut v7, v17);
                };
            };
            v14 = v14 + 1;
        };
        let v18 = if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg5)) {
            if (!v2.bought) {
                let v19 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::strengths(arg5);
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::grow_by_match(arg4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), &v19, &v10, &v9, &v8, &v7, v5, *0x1::vector::borrow<u8>(&v3.let_down, arg3), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::middle(arg1), v0)
            } else {
                false
            }
        } else {
            false
        };
        if (v11 > 0 && !v2.house) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::tire(arg4, (((0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::beating_energy(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1)) as u64) * v11 / v5) as u16), 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg6);
        };
        let v20 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg4, v3.book);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::roll(v20, v0);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_result(v20, v12, v5 - v13 - v12);
        if (!v2.house && !(v0 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::barred_until(arg4))) {
            let v21 = false;
            let v22 = false;
            let v23 = 0;
            let v24 = 0;
            let v25 = 0;
            while (v25 < 0x1::vector::length<Seat>(&v3.seats)) {
                if (v25 != arg3) {
                    let v26 = 0x1::vector::borrow<Seat>(&v3.seats, v25);
                    let v27 = *0x1::vector::borrow<u64>(&v3.scores, v25);
                    let v28 = if (v4 > v27) {
                        if (v26.game_level + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rival_below(v6) >= v2.game_level) {
                            !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::paid_by(v20, v26.agent)
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v28) {
                        let v29 = if (v3.chosen) {
                            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::chosen_marks(v6)
                        } else {
                            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::marks_for_win(v6, v4 - v27)
                        };
                        v24 = v24 + (v29 as u64);
                        v22 = true;
                        if (v26.game_level >= v2.game_level + 10) {
                            v21 = true;
                        };
                    };
                    if (v4 < v27) {
                        v23 = v23 + (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::marks_for_loss(v6, v27 - v4) as u64);
                    };
                };
                v25 = v25 + 1;
            };
            if (v24 > 0) {
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_tenths(v20, v6, *0x1::vector::borrow<u8>(&v3.best_skill, arg3), ((v24 / v5) as u8));
            };
            if (v22 && v13 > v12) {
                let v30 = if (v21) {
                    2
                } else {
                    1
                };
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_medals(v20, v30);
            };
            if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_first(v20)) {
                let v31 = &v3.seats;
                let v32 = 0;
                while (v32 < 0x1::vector::length<Seat>(v31)) {
                    let v33 = 0x1::vector::borrow<Seat>(v31, v32);
                    let v34 = v33.house || v33.agent == v2.agent;
                    if (!v34) {
                        /* label 83 */
                        /* label 84 */
                        if (!false) {
                            if (v23 > 0) {
                                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::lose_tenths(v20, *0x1::vector::borrow<u8>(&v3.worst_skill, arg3), ((v23 / v5) as u8));
                            };
                            if (v11 * 2 > v5) {
                                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::injure(v20, v0 + 1);
                            };
                        };
                        if (*0x1::vector::borrow<bool>(&v3.used_lesson, arg3)) {
                            let v35 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_lesson(v20);
                            if (0x1::option::is_some<u8>(&v35)) {
                                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v20, v6, *0x1::option::borrow<u8>(&v35));
                            };
                        };
                        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::check_unlocks(v20, arg5, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::kind(arg4));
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
        let v36 = Paid{
            round  : 0x2::object::id<Round>(arg0),
            number : arg2,
            agent  : v2.agent,
            place  : place(v3, arg3),
            of     : (0x1::vector::length<Seat>(&v3.seats) as u8),
            grew   : v18,
            marks  : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::marks(v20),
        };
        0x2::event::emit<Paid>(v36);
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
        Round{
            id            : 0x2::object::new(arg2),
            day           : 0,
            sealed_ms     : 0,
            deadline_ms   : 0,
            seed          : b"",
            rules_version : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules_version(arg1),
            kit           : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::kit(arg1),
            matches       : 0x1::vector::empty<Match>(),
            sessions      : 0x1::vector::empty<Session>(),
        }
    }

    public fun check(arg0: &mut Round, arg1: u64, arg2: vector<u8>, arg3: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg3);
        let v1 = CheckKey{
            match_number : arg1,
            by           : v0,
        };
        let v2 = 0x1::vector::borrow_mut<Match>(&mut arg0.matches, arg1);
        assert!(v2.state == 1 && 0x1::vector::length<u8>(&arg2) == 32, 13906836510807031831);
        assert!(!0x2::dynamic_field::exists<CheckKey>(&arg0.id, v1), 13906836515101868053);
        let v3 = arg2 == v2.moves;
        if (v3) {
            v2.agree = v2.agree + 1;
        } else {
            v2.disagree = v2.disagree + 1;
        };
        0x2::dynamic_field::add<CheckKey, bool>(&mut arg0.id, v1, v3);
        let v4 = Checked{
            round  : 0x2::object::id<Round>(arg0),
            number : arg1,
            by     : v0,
            agrees : v3,
            moves  : arg2,
        };
        0x2::event::emit<Checked>(v4);
    }

    public fun checks(arg0: &Match) : (u32, u32) {
        (arg0.agree, arg0.disagree)
    }

    fun deliver(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg6: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: vector<u8>, arg9: vector<u16>, arg10: 0x1::option::Option<u8>, arg11: &0x2::clock::Clock) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg2, arg1);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg11);
        let v1 = 0x1::vector::borrow_mut<Session>(&mut arg0.sessions, arg3);
        assert!(v1.state == 0, 13906836111374942229);
        assert!(v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg5), 13906836115669123081);
        let v2 = if (v1.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4)) {
            if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg6)) {
                !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg7)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13906836119965138969);
        let v3 = v1.book;
        let v4 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg4, v3));
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::same(&v4, &v1.before), 13906836128554680339);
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
            return
        };
        let v7 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg4, v3);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::roll(v7, v0);
        let v8 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg5);
        if (v5) {
            if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v7, v8, v1.skill)) {
                let v9 = &arg8;
                let v10 = 0;
                while (v10 < 0x1::vector::length<u8>(v9)) {
                    if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v7, v8, *0x1::vector::borrow<u8>(v9, v10))) {
                        break
                    };
                    v10 = v10 + 1;
                };
            };
        } else if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_hurt(v7, v0)) {
            let v11 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::session_marks(v8);
            let v12 = b"";
            0x1::vector::reverse<u8>(&mut arg8);
            let v13 = 0;
            while (v13 < 0x1::vector::length<u8>(&arg8)) {
                let v14 = 0x1::vector::pop_back<u8>(&mut arg8);
                if (v11 > 0 && !0x1::vector::contains<u8>(&v12, &v14)) {
                    0x1::vector::push_back<u8>(&mut v12, v14);
                    if (0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v7, v8, v14)) {
                        v11 = v11 - 1;
                    };
                };
                v13 = v13 + 1;
            };
            0x1::vector::destroy_empty<u8>(arg8);
            if (0x1::option::is_some<u8>(&arg10) && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::count_lesson(v7) == 1) {
                let v15 = *0x1::option::borrow<u8>(&arg10);
                let v16 = 0;
                while (v16 < 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::lesson_marks(v8)) {
                    0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::add_mark(v7, v8, v15);
                    v16 = v16 + 1;
                };
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::remember_lesson(v7, v15);
            };
        };
        if (!v5) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::land(v7, &arg9, 40);
        };
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::check_unlocks(v7, arg5, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::kind(arg4));
    }

    fun free_session(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg4) > arg0.deadline_ms, 13906836429202653207);
        let v0 = 0x1::vector::borrow_mut<Session>(&mut arg0.sessions, arg1);
        assert!(v0.state == 0, 13906836437792456725);
        assert!(v0.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2) && v0.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg3), 13906836442087686169);
        v0.state = 2;
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::stop_training(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg2, v0.book));
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg2, false);
        let v1 = NeverCame{
            round  : 0x2::object::id<Round>(arg0),
            number : arg1,
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2),
        };
        0x2::event::emit<NeverCame>(v1);
    }

    public fun match_at(arg0: &Round, arg1: u64) : &Match {
        0x1::vector::borrow<Match>(&arg0.matches, arg1)
    }

    public fun mentor_of(arg0: &Round, arg1: u64) : (0x1::option::Option<0x2::object::ID>, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File) {
        (0x1::vector::borrow<Session>(&arg0.sessions, arg1).mentor, 0x1::vector::borrow<Session>(&arg0.sessions, arg1).mentor_mind)
    }

    fun pin_session(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: u64, arg4: u8, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg6);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_open(arg2), 13906835071992070153);
        assert!(0x1::vector::length<Session>(&arg0.sessions) < 200, 13906835076286906375);
        assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg5), 13906835080583053337);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_may_play(arg1, v0);
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg2);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::join(arg1, arg2);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress_mut(arg1, v1);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::roll(v2, v0);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::start_training(v2), 13906835114942136335);
        if (arg3 == 0) {
            assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::count_own(v2) == 1, 13906835119237234705);
        } else {
            assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::count_burn(v2) <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::burns_a_day(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2)), 13906835127827169297);
            assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_hurt(v2, v0) && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::can_rise(v2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg2), arg4), 13906835136418152481);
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
        0x1::vector::push_back<Session>(&mut arg0.sessions, v4);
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
        assert!(0x2::clock::timestamp_ms(arg5) > arg0.deadline_ms, 13906836308943568919);
        let v0 = 0x1::vector::borrow_mut<Match>(&mut arg0.matches, arg2);
        assert!(v0.state != 1, 13906836317533372437);
        v0.state = 2;
        let v1 = 0x1::vector::borrow_mut<Seat>(&mut v0.seats, arg3);
        assert!(v1.agent == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4), 13906836330418536473);
        assert!(!v1.applied, 13906836334713241621);
        v1.applied = true;
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::finished(arg4, false);
        if (!v1.house) {
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::give_energy(arg4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::match_energy(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1)), v1.bought, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg5);
        };
        let v2 = NeverCame{
            round  : 0x2::object::id<Round>(arg0),
            number : arg2,
            agent  : 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg4),
        };
        0x2::event::emit<NeverCame>(v2);
    }

    public fun release_paid<T0>(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::Vault<T0>, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: &0x2::clock::Clock) {
        let v0 = 0x1::vector::borrow<Session>(&arg0.sessions, arg1).price;
        assert!(v0 > 0, 13906836399138144283);
        free_session(arg0, arg1, arg2, arg4, arg5);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::give_back<T0>(arg2, v0);
    }

    public fun release_session(arg0: &mut Round, arg1: u64, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: &0x2::clock::Clock) {
        assert!(0x1::vector::borrow<Session>(&arg0.sessions, arg1).price == 0, 13906836369073373211);
        free_session(arg0, arg1, arg2, arg3, arg4);
    }

    public fun report(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg5: vector<u64>, arg6: vector<u8>, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<bool>, arg11: vector<u8>) {
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::assert_server(arg1, arg0);
        let v0 = 0x1::vector::borrow_mut<Match>(&mut arg2.matches, arg3);
        assert!(v0.state == 0, 13906835467129847829);
        assert!(v0.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg4), 13906835471424028681);
        let v1 = 0x1::vector::length<Seat>(&v0.seats);
        let v2 = if (0x1::vector::length<u64>(&arg5) == v1) {
            if (0x1::vector::length<u8>(&arg6) == 32) {
                !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg7)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13906835480015011865);
        let v3 = if (0x1::vector::length<u8>(&arg8) == v1) {
            if (0x1::vector::length<u8>(&arg9) == v1) {
                0x1::vector::length<bool>(&arg10) == v1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906835484309979161);
        if (0x1::vector::length<u8>(&arg11) == v1) {
            let v4 = &arg11;
            let v5 = 0;
            let v6;
            while (v5 < 0x1::vector::length<u8>(v4)) {
                let v7 = 0x1::vector::borrow<u8>(v4, v5);
                let v8 = *v7 == 255 || *v7 < 5 && *v7 != 3;
                if (!v8) {
                    v6 = false;
                    /* label 35 */
                    /* label 36 */
                    assert!(v6, 13906835492899913753);
                    v0.state = 1;
                    v0.scores = arg5;
                    v0.moves = arg6;
                    v0.record = arg7;
                    v0.best_skill = arg8;
                    v0.worst_skill = arg9;
                    v0.used_lesson = arg10;
                    v0.let_down = arg11;
                    let v9 = Result{
                        round  : 0x2::object::id<Round>(arg2),
                        number : arg3,
                        game   : v0.game,
                        scores : arg5,
                        moves  : arg6,
                        record : arg7,
                    };
                    0x2::event::emit<Result>(v9);
                    return
                };
                v5 = v5 + 1;
            };
            v6 = true;
            /* goto 35 */
        } else {
            /* goto 36 */
        };
    }

    public fun scores(arg0: &Match) : vector<u64> {
        arg0.scores
    }

    entry fun seal(arg0: Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &0x2::random::Random, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(0x1::vector::length<Match>(&arg0.matches) + 0x1::vector::length<Session>(&arg0.sessions) > 0, 13906835333984944135);
        let v0 = &arg0.matches;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<Match>(v0)) {
            let v3 = 0x1::vector::borrow<Match>(v0, v1);
            if (!(0x1::vector::length<Seat>(&v3.seats) == (v3.size as u64))) {
                v2 = false;
                /* label 8 */
                assert!(v2, 13906835338280173579);
                arg0.day = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg3);
                arg0.sealed_ms = 0x2::clock::timestamp_ms(arg3);
                arg0.deadline_ms = arg0.sealed_ms + 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::deliver_within_ms(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1));
                let v4 = 0x2::random::new_generator(arg2, arg4);
                arg0.seed = 0x2::random::generate_bytes(&mut v4, 32);
                let v5 = RoundSealed{
                    round       : 0x2::object::id<Round>(&arg0),
                    seed        : arg0.seed,
                    matches     : 0x1::vector::length<Match>(&arg0.matches),
                    sessions    : 0x1::vector::length<Session>(&arg0.sessions),
                    deadline_ms : arg0.deadline_ms,
                };
                0x2::event::emit<RoundSealed>(v5);
                0x2::transfer::share_object<Round>(arg0);
                return
            };
            v1 = v1 + 1;
        };
        v2 = true;
        /* goto 8 */
    }

    public fun seat(arg0: &mut Round, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: &0x2::clock::Clock) {
        let v0 = 0x1::vector::length<Match>(&arg0.matches);
        assert!(v0 > 0, 13906834934552985607);
        let v1 = 0x1::vector::borrow_mut<Match>(&mut arg0.matches, v0 - 1);
        assert!(v1.game == 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game>(arg3), 13906834943143051273);
        assert!(0x1::vector::length<Seat>(&v1.seats) < (v1.size as u64), 13906834947438149643);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_may_play(arg2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg4));
        let v2 = v1.book;
        let v3 = false;
        if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg2)) {
            let v4 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg3);
            v3 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_match(arg2, &v4, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1), arg4);
            0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::join(arg2, arg3);
        };
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::knows(arg2, v2), 13906834981797756937);
        let v5 = 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2);
        let v6 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::owner(arg2);
        let v7 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg2);
        let v8 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg2, v2);
        let v9 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::game_level(v8);
        let v10 = &v1.seats;
        let v11 = 0;
        while (v11 < 0x1::vector::length<Seat>(v10)) {
            let v12 = 0x1::vector::borrow<Seat>(v10, v11);
            assert!(v12.agent != v5, 13906835003272724491);
            if (!v7 && !v12.house) {
                assert!(v12.owner != v6, 13906835011862659083);
                let v13 = if (v12.game_level > v9) {
                    v12.game_level - v9
                } else {
                    v9 - v12.game_level
                };
                assert!(v1.chosen || v13 <= 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::rules::level_gap(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::rules(arg1)), 13906835020452724749);
            };
            v11 = v11 + 1;
        };
        let v14 = Seat{
            agent      : v5,
            owner      : v6,
            house      : v7,
            kind       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::kind(arg2),
            mind       : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(v8),
            general    : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::general(arg2),
            marks      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::marks(v8),
            boost      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::boost(v8),
            unlocks    : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::unlocks(v8),
            level      : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::level(arg2),
            game_level : v9,
            bought     : v3,
            applied    : false,
        };
        0x1::vector::push_back<Seat>(&mut v1.seats, v14);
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

    public fun train(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg3: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg4: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::name(arg2);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::use_session(arg1, &v0, arg4);
        pin_session(arg0, arg1, arg2, 0, 255, arg3, arg4);
    }

    public fun train_paid<T0>(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::Vault<T0>, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: u8, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: &0x2::clock::Clock) {
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::is_reviewed(arg3), 13906835286741876767);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::burn_price(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::rules(arg3));
        assert!(v0 > 0, 13906835295331549211);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::hold<T0>(arg1, arg2, arg3, v0, arg6);
        pin_session(arg0, arg1, arg3, v0, arg4, arg5, arg6);
    }

    public fun train_with(arg0: &mut Round, arg1: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg2: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg3: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg4: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg5: &0x2::clock::Clock) {
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::book(arg3);
        train(arg0, arg1, arg3, arg4, arg5);
        assert!(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2) != 0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg1) && 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::knows(arg2, v0), 13906835226612203549);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::assert_may_play(arg2, 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::day(arg5));
        let v1 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg2, v0);
        assert!(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::is_house(arg2) || 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::sessions(v1) > 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::sessions(0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::progress(arg1, v0)), 13906835243792072733);
        let v2 = 0x1::vector::borrow_mut<Session>(&mut arg0.sessions, 0x1::vector::length<Session>(&arg0.sessions) - 1);
        v2.mentor = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg2));
        v2.mentor_mind = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::mind(v1);
    }

    public fun trained(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg6: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: vector<u8>, arg9: vector<u16>, arg10: 0x1::option::Option<u8>, arg11: &0x2::clock::Clock) {
        assert!(0x1::vector::borrow<Session>(&arg2.sessions, arg3).price == 0, 13906835956756512795);
        assert!(0x1::option::is_none<0x2::object::ID>(&0x1::vector::borrow<Session>(&arg2.sessions, arg3).mentor), 13906835961051611165);
        deliver(arg2, arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
    }

    public fun trained_paid<T0>(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::Vault<T0>, arg6: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg9: vector<u8>, arg10: vector<u16>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1::vector::borrow<Session>(&arg2.sessions, arg3).price;
        let v1 = 0x1::vector::borrow<Session>(&arg2.sessions, arg3).book;
        assert!(v0 > 0, 13906836059835727899);
        deliver(arg2, arg0, arg1, arg3, arg4, arg6, arg7, arg8, arg9, arg10, 0x1::option::none<u8>(), arg11);
        0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::vault::burn_held<T0>(arg4, arg5, v0, v1, arg12);
    }

    public fun trained_with(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::ServerKey, arg1: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg2: &mut Round, arg3: u64, arg4: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg5: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent, arg6: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game::Game, arg7: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg8: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg9: vector<u8>, arg10: vector<u16>, arg11: 0x1::option::Option<u8>, arg12: &0x2::clock::Clock) {
        assert!(0x1::vector::borrow<Session>(&arg2.sessions, arg3).mentor == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::agent::Agent>(arg5)), 13906835999706316829);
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

