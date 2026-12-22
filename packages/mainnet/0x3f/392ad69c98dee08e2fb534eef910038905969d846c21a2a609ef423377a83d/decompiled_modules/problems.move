module 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems {
    struct ProblemsTable has key {
        id: 0x2::object::UID,
        problems: 0x2::linked_table::LinkedTable<0x1::string::String, 0x2::object::ID>,
    }

    struct Problem has key {
        id: 0x2::object::UID,
        twins: vector<Twin>,
        kind: u8,
        mate_in: 0x1::option::Option<u64>,
        study_goal: 0x1::option::Option<u8>,
        composer: 0x1::string::String,
        origin: u8,
        published_in: 0x1::string::String,
        date: 0x1::string::String,
        original_solution: 0x1::string::String,
        explanation: 0x1::string::String,
        publisher: address,
        published_at_ms: u64,
    }

    struct Twin has copy, drop, store {
        fen: 0x1::string::String,
        solution: 0x1::string::String,
    }

    struct ProblemPublished has copy, drop {
        problem_id: 0x2::object::ID,
        key: 0x1::string::String,
        publisher: address,
        published_at_ms: u64,
        kind: u8,
        mate_in: 0x1::option::Option<u64>,
        study_goal: 0x1::option::Option<u8>,
        composer: 0x1::string::String,
    }

    struct ProblemDetailsChanged has copy, drop {
        problem_id: 0x2::object::ID,
        composer: 0x1::string::String,
        date: 0x1::string::String,
    }

    struct ProblemTakenDown has copy, drop {
        problem_id: 0x2::object::ID,
    }

    struct CuratedMarkerKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ProblemCurated has copy, drop {
        problem_id: 0x2::object::ID,
        key: 0x1::string::String,
        curator: address,
    }

    struct ProblemReturnedToCommunity has copy, drop {
        problem_id: 0x2::object::ID,
        key: 0x1::string::String,
        curator: address,
    }

    fun remove(arg0: &mut ProblemsTable, arg1: Problem) {
        let v0 = 0x2::object::id<Problem>(&arg1);
        let v1 = position_key(&0x1::vector::borrow<Twin>(&arg1.twins, 0).fen);
        if (is_curated(&arg1)) {
            let v2 = CuratedMarkerKey{dummy_field: false};
            0x2::dynamic_field::remove<CuratedMarkerKey, bool>(&mut arg1.id, v2);
        };
        assert!(0x2::linked_table::contains<0x1::string::String, 0x2::object::ID>(&arg0.problems, v1) && 0x2::linked_table::remove<0x1::string::String, 0x2::object::ID>(&mut arg0.problems, v1) == v0, 13906837047679909941);
        let Problem {
            id                : v3,
            twins             : _,
            kind              : _,
            mate_in           : _,
            study_goal        : _,
            composer          : _,
            origin            : _,
            published_in      : _,
            date              : _,
            original_solution : _,
            explanation       : _,
            publisher         : _,
            published_at_ms   : _,
        } = arg1;
        0x2::object::delete(v3);
        let v16 = ProblemTakenDown{problem_id: v0};
        0x2::event::emit<ProblemTakenDown>(v16);
    }

    public fun problems(arg0: &ProblemsTable) : &0x2::linked_table::LinkedTable<0x1::string::String, 0x2::object::ID> {
        &arg0.problems
    }

    fun assert_details(arg0: &0x1::string::String, arg1: u8, arg2: &0x1::string::String, arg3: &0x1::string::String, arg4: &0x1::string::String, arg5: &0x1::string::String) {
        assert!(!0x1::string::is_empty(arg0), 13906836510807818275);
        let v0 = if (arg1 == 0) {
            true
        } else if (arg1 == 1) {
            true
        } else {
            arg1 == 2
        };
        assert!(v0, 13906836523692851237);
        assert!(arg1 != 1 || !0x1::string::is_empty(arg2), 13906836532282916903);
        let v1 = if (!has_forbidden_character(arg0)) {
            if (!has_forbidden_character(arg2)) {
                if (!has_forbidden_character(arg3)) {
                    if (!has_forbidden_character(arg4)) {
                        !has_forbidden_character(arg5)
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
        assert!(v1, 13906836553758146605);
    }

    fun assert_first_twin_solution(arg0: &0x1::string::String, arg1: bool) {
        assert!(!0x1::string::is_empty(arg0), 13906836583822655529);
        if (arg1) {
            assert!(has_main_line_white_moves(arg0, 2), 13906836592412721195);
        };
    }

    fun change(arg0: &mut Problem, arg1: vector<0x1::string::String>, arg2: 0x1::string::String, arg3: u8, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String) {
        assert!(0x1::vector::length<0x1::string::String>(&arg1) == 0x1::vector::length<Twin>(&arg0.twins), 13906836347599978545);
        assert_details(&arg2, arg3, &arg4, &arg5, &arg6, &arg7);
        assert_first_twin_solution(0x1::vector::borrow<0x1::string::String>(&arg1, 0), 0x1::option::is_some<u8>(&arg0.study_goal));
        let v0 = &arg0.twins;
        let v1 = &arg1;
        let v2 = 0x1::vector::length<Twin>(v0);
        assert!(v2 == 0x1::vector::length<0x1::string::String>(v1), 13906836364776701951);
        let v3 = 0;
        while (v3 < v2) {
            let v4 = 0x1::vector::borrow<Twin>(v0, v3);
            let v5 = 0x1::vector::borrow<0x1::string::String>(v1, v3);
            assert!(!has_forbidden_character(&v4.fen) && !has_forbidden_character(v5), 13906836373369520173);
            assert!(moves_of(&v4.solution) == moves_of(v5), 13906836381959847987);
            v3 = v3 + 1;
        };
        0x1::vector::reverse<0x1::string::String>(&mut arg1);
        let v6 = &mut arg0.twins;
        let v7 = 0;
        while (v7 < 0x1::vector::length<Twin>(v6)) {
            0x1::vector::borrow_mut<Twin>(v6, v7).solution = 0x1::vector::pop_back<0x1::string::String>(&mut arg1);
            v7 = v7 + 1;
        };
        0x1::vector::destroy_empty<0x1::string::String>(arg1);
        arg0.composer = arg2;
        arg0.origin = arg3;
        arg0.published_in = arg4;
        arg0.date = arg5;
        arg0.original_solution = arg6;
        arg0.explanation = arg7;
        let v8 = ProblemDetailsChanged{
            problem_id : 0x2::object::id<Problem>(arg0),
            composer   : arg0.composer,
            date       : arg0.date,
        };
        0x2::event::emit<ProblemDetailsChanged>(v8);
    }

    public fun change_details(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut Problem, arg2: vector<0x1::string::String>, arg3: 0x1::string::String, arg4: u8, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: &0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        assert!(0x2::tx_context::sender(arg9) == arg1.publisher, 13906836111376646191);
        change(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun change_details_as_admin(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::AdminCap, arg1: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg2: &mut Problem, arg3: vector<0x1::string::String>, arg4: 0x1::string::String, arg5: u8, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg1);
        change(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    public fun composer(arg0: &Problem) : &0x1::string::String {
        &arg0.composer
    }

    public fun curate(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut Problem, arg2: &0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::is_problem_publisher(arg0, v0), 13906837112104681529);
        assert!(!is_curated(arg1), 13906837116399779899);
        let v1 = CuratedMarkerKey{dummy_field: false};
        0x2::dynamic_field::add<CuratedMarkerKey, bool>(&mut arg1.id, v1, true);
        let v2 = ProblemCurated{
            problem_id : 0x2::object::id<Problem>(arg1),
            key        : position_key(&0x1::vector::borrow<Twin>(&arg1.twins, 0).fen),
            curator    : v0,
        };
        0x2::event::emit<ProblemCurated>(v2);
    }

    public fun date(arg0: &Problem) : &0x1::string::String {
        &arg0.date
    }

    public fun explanation(arg0: &Problem) : &0x1::string::String {
        &arg0.explanation
    }

    public fun fen(arg0: &Twin) : &0x1::string::String {
        &arg0.fen
    }

    public(friend) fun has_forbidden_character(arg0: &0x1::string::String) : bool {
        let v0 = 60;
        0x1::vector::contains<u8>(0x1::string::as_bytes(arg0), &v0)
    }

    fun has_main_line_white_moves(arg0: &0x1::string::String, arg1: u64) : bool {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        let v2 = false;
        let v3 = 0;
        let v4 = 0;
        let v5 = 0;
        while (v5 < v1 && v4 < arg1) {
            let v6 = *0x1::vector::borrow<u8>(v0, v5);
            if (v2) {
                v2 = v6 != 125;
            } else if (v6 == 123) {
                v2 = true;
            } else if (v6 == 40) {
                v3 = v3 + 1;
            } else if (v6 == 41) {
                if (v3 > 0) {
                    v3 = v3 - 1;
                };
            } else {
                let v7 = if (v6 == 46) {
                    if (v3 == 0) {
                        if (v5 > 0) {
                            if (is_digit(*0x1::vector::borrow<u8>(v0, v5 - 1))) {
                                v5 + 1 == v1 || *0x1::vector::borrow<u8>(v0, v5 + 1) != 46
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
                if (v7) {
                    v4 = v4 + 1;
                };
            };
            v5 = v5 + 1;
        };
        v4 >= arg1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ProblemsTable{
            id       : 0x2::object::new(arg0),
            problems : 0x2::linked_table::new<0x1::string::String, 0x2::object::ID>(arg0),
        };
        0x2::transfer::share_object<ProblemsTable>(v0);
    }

    public fun is_curated(arg0: &Problem) : bool {
        let v0 = CuratedMarkerKey{dummy_field: false};
        0x2::dynamic_field::exists<CuratedMarkerKey>(&arg0.id, v0)
    }

    fun is_digit(arg0: u8) : bool {
        arg0 >= 48 && arg0 <= 57
    }

    fun is_move_number(arg0: &vector<u8>) : bool {
        let v0 = 0x1::vector::length<u8>(arg0);
        let v1 = 0;
        while (v1 < v0 && is_digit(*0x1::vector::borrow<u8>(arg0, v1))) {
            v1 = v1 + 1;
        };
        if (v1 == 0 || v1 == v0) {
            return false
        };
        while (v1 < v0 && *0x1::vector::borrow<u8>(arg0, v1) == 46) {
            v1 = v1 + 1;
        };
        v1 == v0
    }

    fun is_standard_placement(arg0: &vector<u8>) : bool {
        let v0 = b"pnbrqkPNBRQK";
        let v1 = 1;
        let v2 = 0;
        let v3 = false;
        let v4 = true;
        let v5 = 0;
        while (v5 < 0x1::vector::length<u8>(arg0)) {
            let v6 = *0x1::vector::borrow<u8>(arg0, v5);
            if (v6 == 47) {
                let v7 = v4 && v2 == 8;
                v4 = v7;
                v1 = v1 + 1;
                v2 = 0;
                v3 = false;
            } else if (v6 >= 49 && v6 <= 56) {
                let v8 = v4 && !v3;
                v4 = v8;
                v2 = v2 + ((v6 - 48) as u64);
                v3 = true;
            } else {
                let v9 = v4 && 0x1::vector::contains<u8>(&v0, &v6);
                v4 = v9;
                v2 = v2 + 1;
                v3 = false;
            };
            let v10 = v4 && v2 <= 8;
            v4 = v10;
            v5 = v5 + 1;
        };
        if (v4) {
            if (v1 == 8) {
                v2 == 8
            } else {
                false
            }
        } else {
            false
        }
    }

    fun is_whitespace(arg0: u8) : bool {
        if (arg0 == 32) {
            true
        } else if (arg0 == 9) {
            true
        } else if (arg0 == 10) {
            true
        } else {
            arg0 == 13
        }
    }

    public fun kind(arg0: &Problem) : u8 {
        arg0.kind
    }

    public fun mate_in(arg0: &Problem) : 0x1::option::Option<u64> {
        arg0.mate_in
    }

    fun moves_of(arg0: &0x1::string::String) : vector<u8> {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = b"";
        let v2 = b"";
        let v3 = false;
        let v4 = 0;
        while (v4 < 0x1::vector::length<u8>(v0)) {
            let v5 = *0x1::vector::borrow<u8>(v0, v4);
            if (v3) {
                v3 = v5 != 125;
            } else if (v5 == 123 || is_whitespace(v5)) {
                v3 = v5 == 123;
                let v6 = &mut v1;
                let v7 = &mut v2;
                push_move_token(v6, v7);
            } else if (v5 == 40 || v5 == 41) {
                let v8 = &mut v1;
                let v9 = &mut v2;
                push_move_token(v8, v9);
                0x1::vector::push_back<u8>(&mut v2, v5);
                let v10 = &mut v1;
                let v11 = &mut v2;
                push_move_token(v10, v11);
            } else {
                0x1::vector::push_back<u8>(&mut v2, v5);
            };
            v4 = v4 + 1;
        };
        let v12 = &mut v1;
        let v13 = &mut v2;
        push_move_token(v12, v13);
        v1
    }

    public fun new_twin(arg0: 0x1::string::String, arg1: 0x1::string::String) : Twin {
        Twin{
            fen      : arg0,
            solution : arg1,
        }
    }

    public fun origin(arg0: &Problem) : u8 {
        arg0.origin
    }

    public fun original_solution(arg0: &Problem) : &0x1::string::String {
        &arg0.original_solution
    }

    public fun position_key(arg0: &0x1::string::String) : 0x1::string::String {
        let v0 = 0x1::string::utf8(b" ");
        0x1::string::substring(arg0, 0, 0x1::string::index_of(arg0, &v0))
    }

    fun publish(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut ProblemsTable, arg2: vector<Twin>, arg3: u8, arg4: 0x1::option::Option<u64>, arg5: 0x1::option::Option<u8>, arg6: 0x1::string::String, arg7: u8, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: 0x1::string::String, arg11: 0x1::string::String, arg12: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        let v0 = 0x2::tx_context::sender(arg12);
        assert!(!0x1::vector::is_empty<Twin>(&arg2), 13906835454245208089);
        let v1 = 0x1::vector::borrow<Twin>(&arg2, 0);
        assert!(!0x1::string::is_empty(&v1.fen), 13906835462835273755);
        let v2 = position_key(&v1.fen);
        assert!(is_standard_placement(0x1::string::as_bytes(&v2)), 13906835471425339421);
        let v3 = 0x1::string::as_bytes(&v1.fen);
        let v4 = 0x1::string::length(&v2) + 1;
        assert!(0x1::vector::length<u8>(v3) > v4 && (*0x1::vector::borrow<u8>(v3, v4) == 119 || *0x1::vector::borrow<u8>(v3, v4) == 98), 13906835492900175901);
        assert!(0x1::vector::length<u8>(v3) == v4 + 1 || *0x1::vector::borrow<u8>(v3, v4 + 1) == 32, 13906835497195143197);
        assert!(!0x2::linked_table::contains<0x1::string::String, 0x2::object::ID>(&arg1.problems, v2), 13906835501491814455);
        if (0x1::option::is_some<u64>(&arg4)) {
            assert!(*0x1::option::borrow<u64>(&arg4) >= 2, 13906835510080307233);
        };
        if (0x1::option::is_some<u8>(&arg5)) {
            let v5 = *0x1::option::borrow<u8>(&arg5);
            assert!(v5 == 0 || v5 == 1, 13906835527260045343);
        };
        assert_details(&arg6, arg7, &arg8, &arg9, &arg10, &arg11);
        assert_first_twin_solution(&v1.solution, 0x1::option::is_some<u8>(&arg5));
        let v6 = &arg2;
        let v7 = 0;
        while (v7 < 0x1::vector::length<Twin>(v6)) {
            let v8 = 0x1::vector::borrow<Twin>(v6, v7);
            assert!(!has_forbidden_character(&v8.fen) && !has_forbidden_character(&v8.solution), 13906835557325733933);
            v7 = v7 + 1;
        };
        let v9 = 0x2::clock::timestamp_ms(0x2::clock::borrow());
        let v10 = Problem{
            id                : 0x2::object::new(arg12),
            twins             : arg2,
            kind              : arg3,
            mate_in           : arg4,
            study_goal        : arg5,
            composer          : arg6,
            origin            : arg7,
            published_in      : arg8,
            date              : arg9,
            original_solution : arg10,
            explanation       : arg11,
            publisher         : v0,
            published_at_ms   : v9,
        };
        let v11 = 0x2::object::id<Problem>(&v10);
        let v12 = ProblemPublished{
            problem_id      : v11,
            key             : v2,
            publisher       : v0,
            published_at_ms : v9,
            kind            : arg3,
            mate_in         : arg4,
            study_goal      : arg5,
            composer        : v10.composer,
        };
        0x2::event::emit<ProblemPublished>(v12);
        0x2::linked_table::push_back<0x1::string::String, 0x2::object::ID>(&mut arg1.problems, v2, v11);
        if (0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::is_problem_publisher(arg0, v0)) {
            let v13 = CuratedMarkerKey{dummy_field: false};
            0x2::dynamic_field::add<CuratedMarkerKey, bool>(&mut v10.id, v13, true);
        };
        0x2::transfer::share_object<Problem>(v10);
        v11
    }

    public fun publish_mate(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut ProblemsTable, arg2: vector<Twin>, arg3: u64, arg4: 0x1::string::String, arg5: u8, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        publish(arg0, arg1, arg2, 0, 0x1::option::some<u64>(arg3), 0x1::option::none<u8>(), arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    }

    public fun publish_study(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut ProblemsTable, arg2: vector<Twin>, arg3: u8, arg4: 0x1::string::String, arg5: u8, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: 0x1::string::String, arg10: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        publish(arg0, arg1, arg2, 1, 0x1::option::none<u64>(), 0x1::option::some<u8>(arg3), arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    }

    public fun published_at_ms(arg0: &Problem) : u64 {
        arg0.published_at_ms
    }

    public fun published_in(arg0: &Problem) : &0x1::string::String {
        &arg0.published_in
    }

    public fun publisher(arg0: &Problem) : address {
        arg0.publisher
    }

    fun push_move_token(arg0: &mut vector<u8>, arg1: &mut vector<u8>) {
        if (!0x1::vector::is_empty<u8>(arg1) && !is_move_number(arg1)) {
            if (!0x1::vector::is_empty<u8>(arg0)) {
                0x1::vector::push_back<u8>(arg0, 32);
            };
            0x1::vector::append<u8>(arg0, *arg1);
        };
        *arg1 = b"";
    }

    public fun return_to_community(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut Problem, arg2: &0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::is_problem_publisher(arg0, v0), 13906837180824158265);
        assert!(is_curated(arg1), 13906837185119387709);
        let v1 = CuratedMarkerKey{dummy_field: false};
        0x2::dynamic_field::remove<CuratedMarkerKey, bool>(&mut arg1.id, v1);
        let v2 = ProblemReturnedToCommunity{
            problem_id : 0x2::object::id<Problem>(arg1),
            key        : position_key(&0x1::vector::borrow<Twin>(&arg1.twins, 0).fen),
            curator    : v0,
        };
        0x2::event::emit<ProblemReturnedToCommunity>(v2);
    }

    public fun solution(arg0: &Twin) : &0x1::string::String {
        &arg0.solution
    }

    public fun study_goal(arg0: &Problem) : 0x1::option::Option<u8> {
        arg0.study_goal
    }

    public fun take_down(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut ProblemsTable, arg2: Problem, arg3: &0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        assert!(0x2::tx_context::sender(arg3) == arg2.publisher, 13906836918830497839);
        remove(arg1, arg2);
    }

    public fun take_down_as_admin(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::AdminCap, arg1: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg2: &mut ProblemsTable, arg3: Problem) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg1);
        remove(arg2, arg3);
    }

    public fun twins(arg0: &Problem) : &vector<Twin> {
        &arg0.twins
    }

    public(friend) fun uid(arg0: &Problem) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Problem) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

