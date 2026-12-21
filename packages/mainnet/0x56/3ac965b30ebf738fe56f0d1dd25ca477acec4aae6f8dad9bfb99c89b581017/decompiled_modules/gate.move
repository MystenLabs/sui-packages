module 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate {
    struct MorphingConfig has key {
        id: 0x2::object::UID,
        version: u64,
    }

    struct MinVersionSet has copy, drop {
        object: 0x2::object::ID,
        min: u64,
    }

    struct Min has store {
        value: u64,
    }

    public(friend) fun check(arg0: &MorphingConfig) {
        assert!(2 >= arg0.version, 1);
    }

    public(friend) fun check_min(arg0: &Min) {
        assert!(2 >= arg0.value, 1);
    }

    public fun current() : u64 {
        2
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = MorphingConfig{
            id      : 0x2::object::new(arg0),
            version : 2,
        };
        0x2::transfer::share_object<MorphingConfig>(v0);
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut MorphingConfig, arg1: T0) : bool {
        check(arg0);
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun min_value(arg0: &Min) : u64 {
        arg0.value
    }

    public fun min_version(arg0: &MorphingConfig) : u64 {
        arg0.version
    }

    public(friend) fun new_min() : Min {
        Min{value: 2}
    }

    public(friend) fun raise_min(arg0: 0x2::object::ID, arg1: &mut Min, arg2: u64) {
        assert!(arg2 >= arg1.value && arg2 <= 2, 2);
        arg1.value = arg2;
        let v0 = MinVersionSet{
            object : arg0,
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut MorphingConfig, arg2: u64) {
        assert!(arg2 >= arg1.version && arg2 <= 2, 2);
        arg1.version = arg2;
        let v0 = MinVersionSet{
            object : 0x2::object::id<MorphingConfig>(arg1),
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    // decompiled from Move bytecode v7
}

