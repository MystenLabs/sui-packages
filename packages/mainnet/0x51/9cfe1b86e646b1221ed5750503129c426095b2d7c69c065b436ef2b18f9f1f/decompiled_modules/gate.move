module 0x519cfe1b86e646b1221ed5750503129c426095b2d7c69c065b436ef2b18f9f1f::gate {
    struct MinVersionSet has copy, drop {
        object: 0x2::object::ID,
        min: u64,
    }

    struct Min has store {
        value: u64,
    }

    public fun allows(arg0: &Min) : bool {
        2 >= arg0.value
    }

    public(friend) fun check(arg0: &Min) {
        assert!(2 >= arg0.value, 1);
    }

    public fun current() : u64 {
        2
    }

    public(friend) fun new() : Min {
        Min{value: 2}
    }

    public(friend) fun raise(arg0: 0x2::object::ID, arg1: &mut Min, arg2: u64) {
        assert!(arg2 >= arg1.value && arg2 <= 2, 2);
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

