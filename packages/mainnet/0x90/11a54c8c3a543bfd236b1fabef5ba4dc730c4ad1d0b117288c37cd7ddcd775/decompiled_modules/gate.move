module 0x9011a54c8c3a543bfd236b1fabef5ba4dc730c4ad1d0b117288c37cd7ddcd775::gate {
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

