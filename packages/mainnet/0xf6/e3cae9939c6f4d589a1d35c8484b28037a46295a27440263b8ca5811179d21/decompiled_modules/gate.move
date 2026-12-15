module 0xf6e3cae9939c6f4d589a1d35c8484b28037a46295a27440263b8ca5811179d21::gate {
    struct MinVersionSet has copy, drop {
        object: 0x2::object::ID,
        min: u64,
    }

    struct Min has store {
        value: u64,
    }

    public fun allows(arg0: &Min) : bool {
        4 >= arg0.value
    }

    public(friend) fun check(arg0: &Min) {
        assert!(4 >= arg0.value, 1);
    }

    public fun current() : u64 {
        4
    }

    public(friend) fun new() : Min {
        Min{value: 4}
    }

    public(friend) fun raise(arg0: 0x2::object::ID, arg1: &mut Min, arg2: u64) {
        assert!(arg2 >= arg1.value && arg2 <= 4, 2);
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

