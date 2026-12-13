module 0x1f78ebd2cd7e50785a7aa3e3a5b00a1888a06b5b4c1d8c0daa8a3e55f72f714e::gate {
    struct MinVersionSet has copy, drop {
        object: 0x2::object::ID,
        min: u64,
    }

    struct Min has store {
        value: u64,
    }

    public fun allows(arg0: &Min) : bool {
        3 >= arg0.value
    }

    public(friend) fun check(arg0: &Min) {
        assert!(3 >= arg0.value, 1);
    }

    public fun current() : u64 {
        3
    }

    public(friend) fun new() : Min {
        Min{value: 3}
    }

    public(friend) fun raise(arg0: 0x2::object::ID, arg1: &mut Min, arg2: u64) {
        assert!(arg2 >= arg1.value && arg2 <= 3, 2);
        arg1.value = arg2;
        let v0 = MinVersionSet{
            object : arg0,
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public fun value(arg0: &Min) : u64 {
        arg0.value
    }

    // decompiled from Move bytecode v7
}

