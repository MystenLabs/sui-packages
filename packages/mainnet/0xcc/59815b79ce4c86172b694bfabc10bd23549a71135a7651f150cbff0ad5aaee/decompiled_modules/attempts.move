module 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::attempts {
    struct SolverKey has copy, drop, store {
        pos0: address,
    }

    struct Attempt has key {
        id: 0x2::object::UID,
        problem_id: 0x2::object::ID,
        solver: address,
        answers: vector<0x1::string::String>,
        percentage: 0x1::option::Option<u8>,
        practice: bool,
        recorded_at_ms: u64,
        recorded_by: address,
    }

    public fun answers(arg0: &Attempt) : &vector<0x1::string::String> {
        &arg0.answers
    }

    public fun has_attempt(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::Problem, arg1: address) : bool {
        let v0 = SolverKey{pos0: arg1};
        0x2::dynamic_field::exists<SolverKey>(0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::uid(arg0), v0)
    }

    public fun percentage(arg0: &Attempt) : 0x1::option::Option<u8> {
        arg0.percentage
    }

    public fun practice(arg0: &Attempt) : bool {
        arg0.practice
    }

    public fun problem_id(arg0: &Attempt) : 0x2::object::ID {
        arg0.problem_id
    }

    fun record(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::Problem, arg2: address, arg3: vector<0x1::string::String>, arg4: 0x1::option::Option<u8>, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) {
        0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::assert_version(arg0);
        assert!(!has_attempt(arg1, arg2), 13906834629609979906);
        assert!(0x2::tx_context::sender(arg6) == 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::recorder(arg0), 13906834633905078276);
        if (!arg5) {
            assert!(0x1::vector::length<0x1::string::String>(&arg3) == 0x1::vector::length<0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::Twin>(0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::twins(arg1)), 13906834642495143942);
            assert!(*0x1::option::borrow<u8>(&arg4) <= 100, 13906834646790242312);
        };
        let v0 = &arg3;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(v0)) {
            assert!(!0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::has_forbidden_character(0x1::vector::borrow<0x1::string::String>(v0, v1)), 13906834659675275274);
            v1 = v1 + 1;
        };
        let v2 = Attempt{
            id             : 0x2::object::new(arg6),
            problem_id     : 0x2::object::id<0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::Problem>(arg1),
            solver         : arg2,
            answers        : arg3,
            percentage     : arg4,
            practice       : arg5,
            recorded_at_ms : 0x2::clock::timestamp_ms(0x2::clock::borrow()),
            recorded_by    : 0x2::tx_context::sender(arg6),
        };
        let v3 = SolverKey{pos0: arg2};
        0x2::dynamic_field::add<SolverKey, 0x2::object::ID>(0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::uid_mut(arg1), v3, 0x2::object::id<Attempt>(&v2));
        0x2::transfer::transfer<Attempt>(v2, arg2);
    }

    public fun record_attempt(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::Problem, arg2: address, arg3: vector<0x1::string::String>, arg4: u8, arg5: &mut 0x2::tx_context::TxContext) {
        record(arg0, arg1, arg2, arg3, 0x1::option::some<u8>(arg4), false, arg5);
    }

    public fun record_practice_attempt(arg0: &0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config::Config, arg1: &mut 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::problems::Problem, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        record(arg0, arg1, arg2, 0x1::vector::empty<0x1::string::String>(), 0x1::option::none<u8>(), true, arg3);
    }

    public fun recorded_at_ms(arg0: &Attempt) : u64 {
        arg0.recorded_at_ms
    }

    public fun recorded_by(arg0: &Attempt) : address {
        arg0.recorded_by
    }

    public fun solver(arg0: &Attempt) : address {
        arg0.solver
    }

    // decompiled from Move bytecode v7
}

