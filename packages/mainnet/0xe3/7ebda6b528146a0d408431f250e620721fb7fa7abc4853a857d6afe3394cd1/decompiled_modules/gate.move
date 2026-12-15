module 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate {
    struct AbyssConfig has key {
        id: 0x2::object::UID,
        version: u64,
    }

    struct GateCap has store, key {
        id: 0x2::object::UID,
    }

    struct MinVersionSet has copy, drop {
        object: 0x2::object::ID,
        min: u64,
    }

    struct Min has store {
        value: u64,
    }

    public(friend) fun new() : Min {
        Min{value: 2}
    }

    public fun allows(arg0: &Min) : bool {
        2 >= arg0.value
    }

    public(friend) fun check(arg0: &AbyssConfig) {
        assert!(2 >= arg0.version, 1);
    }

    public(friend) fun check_min(arg0: &Min) {
        assert!(2 >= arg0.value, 1);
    }

    public fun current() : u64 {
        2
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AbyssConfig{
            id      : 0x2::object::new(arg0),
            version : 2,
        };
        0x2::transfer::share_object<AbyssConfig>(v0);
        let v1 = GateCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<GateCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut AbyssConfig, arg1: T0) : bool {
        check(arg0);
        if (0x2::dynamic_field::exists_<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun min_version(arg0: &AbyssConfig) : u64 {
        arg0.version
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

    public fun set_min_version(arg0: &GateCap, arg1: &mut AbyssConfig, arg2: u64) {
        assert!(arg2 >= arg1.version && arg2 <= 2, 2);
        arg1.version = arg2;
        let v0 = MinVersionSet{
            object : 0x2::object::id<AbyssConfig>(arg1),
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public fun value(arg0: &Min) : u64 {
        arg0.value
    }

    // decompiled from Move bytecode v7
}

