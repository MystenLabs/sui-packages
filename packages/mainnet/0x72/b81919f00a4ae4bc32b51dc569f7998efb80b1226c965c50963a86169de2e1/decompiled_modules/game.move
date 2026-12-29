module 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::game {
    struct Own has copy, drop, store {
        ceiling: u16,
        lead: u16,
        session_marks: u8,
        lesson_marks: u8,
        burn_marks: u8,
        burns_a_day: u8,
        burn_price: u64,
        win_marks: vector<u8>,
        margins: vector<u64>,
        chosen_marks: u8,
        rival_below: u16,
        loss_marks: u8,
        crushed_marks: u8,
        boost_price: u64,
        boost_most: u16,
        boost_each: u16,
        boost_wait_ms: u64,
        unlock_marks: vector<u16>,
        unlock_landed: vector<u16>,
        unlock_skills: vector<u8>,
    }

    struct Game has key {
        id: 0x2::object::UID,
        name: 0x1::string::String,
        version: 0x1::string::String,
        builder: address,
        seats: u8,
        code: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        stage: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File,
        skills: vector<0x1::string::String>,
        newborns: vector<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>,
        own: Own,
        state: u8,
        tested: vector<u8>,
        strengths: vector<u8>,
        review: 0x1::option::Option<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>,
        note: 0x1::string::String,
        waiting: 0x1::option::Option<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<vector<u8>>>,
    }

    struct GameAdded has copy, drop {
        game: 0x2::object::ID,
        name: 0x1::string::String,
        version: 0x1::string::String,
        builder: address,
    }

    struct GameReviewed has copy, drop {
        game: 0x2::object::ID,
        strengths: vector<u8>,
        tested: vector<u8>,
        note: 0x1::string::String,
    }

    struct ReviewChangePublished has copy, drop {
        game: 0x2::object::ID,
        strengths: vector<u8>,
        counts_from_ms: u64,
        note: 0x1::string::String,
    }

    struct GamePaused has copy, drop {
        game: 0x2::object::ID,
        paused: bool,
        reason: 0x1::string::String,
    }

    public fun add(arg0: &mut 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Network, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: u8, arg4: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg5: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg6: vector<0x1::string::String>, arg7: vector<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>, arg8: Own, arg9: &mut 0x2::tx_context::TxContext) : Game {
        assert!(good_name(&arg1), 13906834702624620549);
        let v0 = 0x1::string::length(&arg2);
        assert!(v0 >= 1 && v0 <= 20, 13906834711214555141);
        let v1 = 0x2::tx_context::sender(arg9);
        let v2 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::names(arg0);
        if (0x2::table::contains<0x1::string::String, address>(v2, arg1)) {
            assert!(*0x2::table::borrow<0x1::string::String, address>(v2, arg1) == v1, 13906834724099588103);
        } else {
            0x2::table::add<0x1::string::String, address>(v2, arg1, v1);
        };
        0x1::string::append(&mut arg1, 0x1::string::utf8(b"@"));
        0x1::string::append(&mut arg1, arg2);
        assert!(!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::is_listed(arg0, arg1), 13906834741279457287);
        let v3 = if (arg3 >= 2) {
            if (arg3 <= 8) {
                if (!0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg4)) {
                    !0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::is_none(&arg5)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13906834745574555657);
        assert!(0x1::vector::length<0x1::string::String>(&arg6) >= 1 && 0x1::vector::length<0x1::string::String>(&arg6) <= 12, 13906834749869522953);
        assert!(0x1::vector::length<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg7) >= 1 && 0x1::vector::length<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg7) <= 64, 13906834754164490249);
        let v4 = 0x1::vector::length<u16>(&arg8.unlock_marks);
        if (v4 > 0) {
            assert!(0x1::vector::length<u8>(&arg8.unlock_skills) == 0x1::vector::length<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg7) * v4 * 2, 13906834762754424841);
        };
        let v5 = &arg8.unlock_skills;
        let v6 = 0;
        let v7;
        while (v6 < 0x1::vector::length<u8>(v5)) {
            if (!((*0x1::vector::borrow<u8>(v5, v6) as u64) < 0x1::vector::length<0x1::string::String>(&arg6))) {
                v7 = false;
                /* label 46 */
                assert!(v7, 13906834771344359433);
                let v8 = Game{
                    id        : 0x2::object::new(arg9),
                    name      : arg1,
                    version   : arg2,
                    builder   : v1,
                    seats     : arg3,
                    code      : arg4,
                    stage     : arg5,
                    skills    : arg6,
                    newborns  : arg7,
                    own       : arg8,
                    state     : 0,
                    tested    : x"0000000000",
                    strengths : x"0000000000",
                    review    : 0x1::option::none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(),
                    note      : 0x1::string::utf8(b""),
                    waiting   : 0x1::option::none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<vector<u8>>>(),
                };
                let v9 = 0x2::object::id<Game>(&v8);
                0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::list(arg0, arg1, v9);
                let v10 = GameAdded{
                    game    : v9,
                    name    : arg1,
                    version : arg2,
                    builder : v1,
                };
                0x2::event::emit<GameAdded>(v10);
                return v8
            };
            v6 = v6 + 1;
        };
        v7 = true;
        /* goto 46 */
    }

    public fun adopt_strengths(arg0: &mut Game, arg1: &0x2::clock::Clock) {
        assert!(0x1::option::is_some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<vector<u8>>>(&arg0.waiting), 13906834964618543123);
        arg0.strengths = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::open_waiting<vector<u8>>(0x1::option::extract<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<vector<u8>>>(&mut arg0.waiting), arg1);
        let v0 = GameReviewed{
            game      : 0x2::object::id<Game>(arg0),
            strengths : arg0.strengths,
            tested    : arg0.tested,
            note      : arg0.note,
        };
        0x2::event::emit<GameReviewed>(v0);
    }

    public fun book(arg0: &Game) : 0x1::string::String {
        if (0x1::option::is_some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg0.review)) {
            return arg0.name
        };
        let v0 = arg0.name;
        0x1::string::append(&mut v0, 0x1::string::utf8(b"@"));
        0x1::string::append(&mut v0, arg0.version);
        v0
    }

    public(friend) fun boost_each(arg0: &Own) : u16 {
        arg0.boost_each
    }

    public(friend) fun boost_most(arg0: &Own) : u16 {
        arg0.boost_most
    }

    public(friend) fun boost_price(arg0: &Own) : u64 {
        arg0.boost_price
    }

    public(friend) fun boost_wait_ms(arg0: &Own) : u64 {
        arg0.boost_wait_ms
    }

    public fun builder(arg0: &Game) : address {
        arg0.builder
    }

    public(friend) fun burn_price(arg0: &Own) : u64 {
        arg0.burn_price
    }

    public(friend) fun burns_a_day(arg0: &Own) : u8 {
        arg0.burns_a_day
    }

    public(friend) fun ceiling(arg0: &Own) : u16 {
        arg0.ceiling
    }

    fun check_strengths(arg0: &vector<u8>, arg1: &vector<u8>) {
        assert!(0x1::vector::length<u8>(arg0) == 5 && 0x1::vector::length<u8>(arg1) == 5, 13906834844359065613);
        let v0 = 0;
        while (v0 < 5) {
            assert!(*0x1::vector::borrow<u8>(arg0, v0) <= 5 && *0x1::vector::borrow<u8>(arg1, v0) <= *0x1::vector::borrow<u8>(arg0, v0), 13906834848654032909);
            v0 = v0 + 1;
        };
    }

    public(friend) fun chosen_marks(arg0: &Own) : u8 {
        arg0.chosen_marks
    }

    public fun code(arg0: &Game) : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File {
        arg0.code
    }

    public(friend) fun crushing(arg0: &Own, arg1: u64) : bool {
        arg1 >= *0x1::vector::borrow<u64>(&arg0.margins, 1)
    }

    public(friend) fun earned(arg0: &Game, arg1: u8, arg2: &vector<u16>, arg3: &vector<u16>) : u32 {
        let v0 = &arg0.own;
        let v1 = 0x1::vector::length<u16>(&v0.unlock_marks);
        let v2 = (arg1 as u64) % 0x1::vector::length<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg0.newborns) * v1 * 2;
        let v3 = 0;
        let v4 = 0;
        while (v4 < v1) {
            let v5 = *0x1::vector::borrow<u16>(&v0.unlock_marks, v4);
            let v6 = if (*0x1::vector::borrow<u16>(arg2, (*0x1::vector::borrow<u8>(&v0.unlock_skills, v2 + v4 * 2) as u64)) >= v5) {
                if (*0x1::vector::borrow<u16>(arg2, (*0x1::vector::borrow<u8>(&v0.unlock_skills, v2 + v4 * 2 + 1) as u64)) >= v5) {
                    *0x1::vector::borrow<u16>(arg3, v4) >= *0x1::vector::borrow<u16>(&v0.unlock_landed, v4)
                } else {
                    false
                }
            } else {
                false
            };
            if (v6) {
                v3 = v3 | 1 << (v4 as u8);
            };
            v4 = v4 + 1;
        };
        v3
    }

    fun good_name(arg0: &0x1::string::String) : bool {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        let v2 = if (v1 >= 3) {
            if (v1 <= 40) {
                let v3 = 0;
                let v2;
                while (v3 < 0x1::vector::length<u8>(v0)) {
                    let v4 = 0x1::vector::borrow<u8>(v0, v3);
                    let v5 = if (*v4 >= 97 && *v4 <= 122) {
                        true
                    } else if (*v4 >= 48 && *v4 <= 57) {
                        true
                    } else {
                        *v4 == 45
                    };
                    if (!v5) {
                        /* label 25 */
                        v2 = false;
                        return v2
                    } else {
                        /* goto 27 */
                    };
                };
                v2
            } else {
                false
            }
        } else {
            false
        };
        return v2
        /* label 27 */
        /* goto 7 */
        continue;
        /* goto 25 */
    }

    public fun is_open(arg0: &Game) : bool {
        arg0.state != 2
    }

    public fun is_reviewed(arg0: &Game) : bool {
        arg0.state == 1
    }

    public(friend) fun lead(arg0: &Own) : u16 {
        arg0.lead
    }

    public(friend) fun lesson_marks(arg0: &Own) : u8 {
        arg0.lesson_marks
    }

    public fun list(arg0: Game) {
        0x2::transfer::share_object<Game>(arg0);
    }

    public(friend) fun marks_for_loss(arg0: &Own, arg1: u64) : u8 {
        if (crushing(arg0, arg1)) {
            arg0.crushed_marks
        } else {
            arg0.loss_marks
        }
    }

    public(friend) fun marks_for_win(arg0: &Own, arg1: u64) : u8 {
        if (arg1 >= *0x1::vector::borrow<u64>(&arg0.margins, 1)) {
            *0x1::vector::borrow<u8>(&arg0.win_marks, 2)
        } else if (arg1 >= *0x1::vector::borrow<u64>(&arg0.margins, 0)) {
            *0x1::vector::borrow<u8>(&arg0.win_marks, 1)
        } else {
            *0x1::vector::borrow<u8>(&arg0.win_marks, 0)
        }
    }

    public fun name(arg0: &Game) : 0x1::string::String {
        arg0.name
    }

    public fun newborn(arg0: &Game, arg1: u8) : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File {
        *0x1::vector::borrow<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg0.newborns, (arg1 as u64) % 0x1::vector::length<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg0.newborns))
    }

    public fun own(arg0: u16, arg1: u16, arg2: u8, arg3: u8, arg4: u8, arg5: u8, arg6: u64, arg7: vector<u8>, arg8: vector<u64>, arg9: u8, arg10: u16, arg11: u8, arg12: u8, arg13: u64, arg14: u16, arg15: u16, arg16: u64, arg17: vector<u16>, arg18: vector<u16>, arg19: vector<u8>) : Own {
        let v0 = if (arg0 >= 1) {
            if (arg0 <= 100) {
                arg1 >= 1
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13906834599545798667);
        let v1 = if (arg2 <= 10) {
            if (arg3 <= 3) {
                if (arg4 <= 3) {
                    arg5 <= 5
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13906834603840765963);
        let v2 = if (0x1::vector::length<u8>(&arg7) == 3) {
            if (0x1::vector::length<u64>(&arg8) == 2) {
                *0x1::vector::borrow<u64>(&arg8, 0) <= *0x1::vector::borrow<u64>(&arg8, 1)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13906834608135733259);
        let v3 = &arg7;
        let v4 = 0;
        let v5;
        while (v4 < 0x1::vector::length<u8>(v3)) {
            if (!(*0x1::vector::borrow<u8>(v3, v4) <= 30)) {
                v5 = false;
                /* label 26 */
                let v6 = if (v5) {
                    if (arg9 <= 30) {
                        if (arg11 <= 30) {
                            arg12 <= 50
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                };
                assert!(v6, 13906834612430700555);
                let v7 = if (arg15 <= arg14) {
                    if (arg14 <= 1000) {
                        arg16 <= 2592000000
                    } else {
                        false
                    }
                } else {
                    false
                };
                assert!(v7, 13906834616725667851);
                assert!(arg0 + arg15 <= 100, 13906834625315602443);
                assert!(arg5 == 0 || arg6 == 1000000000 && arg4 == 1, 13906834633905537035);
                assert!(arg14 == 0 || arg13 > 0, 13906834638200504331);
                assert!(0x1::vector::length<u16>(&arg17) == 0x1::vector::length<u16>(&arg18) && 0x1::vector::length<u16>(&arg17) <= 32, 13906834642495471627);
                return Own{
                    ceiling       : arg0,
                    lead          : arg1,
                    session_marks : arg2,
                    lesson_marks  : arg3,
                    burn_marks    : arg4,
                    burns_a_day   : arg5,
                    burn_price    : arg6,
                    win_marks     : arg7,
                    margins       : arg8,
                    chosen_marks  : arg9,
                    rival_below   : arg10,
                    loss_marks    : arg11,
                    crushed_marks : arg12,
                    boost_price   : arg13,
                    boost_most    : arg14,
                    boost_each    : arg15,
                    boost_wait_ms : arg16,
                    unlock_marks  : arg17,
                    unlock_landed : arg18,
                    unlock_skills : arg19,
                }
            };
            v4 = v4 + 1;
        };
        v5 = true;
        /* goto 26 */
    }

    public fun pause(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Game, arg2: bool, arg3: 0x1::string::String) {
        assert!(0x1::string::length(&arg3) >= 10, 13906834994683052047);
        let v0 = if (arg2) {
            2
        } else if (0x1::option::is_some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg1.review)) {
            1
        } else {
            0
        };
        arg1.state = v0;
        arg1.note = arg3;
        let v1 = GamePaused{
            game   : 0x2::object::id<Game>(arg1),
            paused : arg2,
            reason : arg3,
        };
        0x2::event::emit<GamePaused>(v1);
    }

    public fun propose_strengths(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Game, arg2: vector<u8>, arg3: 0x1::string::String, arg4: &0x2::clock::Clock) {
        assert!(0x1::string::length(&arg3) >= 10, 13906834925963575311);
        check_strengths(&arg1.tested, &arg2);
        let v0 = 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::waiting<vector<u8>>(arg2, arg4);
        let v1 = ReviewChangePublished{
            game           : 0x2::object::id<Game>(arg1),
            strengths      : arg2,
            counts_from_ms : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::counts_from<vector<u8>>(&v0),
            note           : arg3,
        };
        0x2::event::emit<ReviewChangePublished>(v1);
        arg1.note = arg3;
        arg1.waiting = 0x1::option::some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::Waiting<vector<u8>>>(v0);
    }

    public fun review(arg0: &0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::network::TeamKey, arg1: &mut Game, arg2: vector<u8>, arg3: vector<u8>, arg4: 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File, arg5: 0x1::string::String) {
        assert!(0x1::option::is_none<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(&arg1.review), 13906834870129131537);
        assert!(0x1::string::length(&arg5) >= 10, 13906834874423967759);
        check_strengths(&arg2, &arg3);
        arg1.tested = arg2;
        arg1.strengths = arg3;
        arg1.review = 0x1::option::some<0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File>(arg4);
        arg1.note = arg5;
        if (arg1.state == 0) {
            arg1.state = 1;
        };
        let v0 = GameReviewed{
            game      : 0x2::object::id<Game>(arg1),
            strengths : arg3,
            tested    : arg2,
            note      : arg5,
        };
        0x2::event::emit<GameReviewed>(v0);
    }

    public(friend) fun rival_below(arg0: &Own) : u16 {
        arg0.rival_below
    }

    public fun rules(arg0: &Game) : &Own {
        &arg0.own
    }

    public fun seats(arg0: &Game) : u8 {
        arg0.seats
    }

    public(friend) fun session_marks(arg0: &Own) : u8 {
        arg0.session_marks
    }

    public fun skill_count(arg0: &Game) : u64 {
        0x1::vector::length<0x1::string::String>(&arg0.skills)
    }

    public fun stage(arg0: &Game) : 0x72b81919f00a4ae4bc32b51dc569f7998efb80b1226c965c50963a86169de2e1::file::File {
        arg0.stage
    }

    public fun strengths(arg0: &Game) : vector<u8> {
        arg0.strengths
    }

    public(friend) fun tiers(arg0: &Own) : u64 {
        0x1::vector::length<u16>(&arg0.unlock_marks)
    }

    public fun version(arg0: &Game) : 0x1::string::String {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

