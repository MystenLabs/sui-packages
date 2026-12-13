module 0x393b5e6c00a2d926a52027fca071c54b28f1b4fb81a82267d4f1edefcf311f00::gate {
    struct BillingConfig has key {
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

    public(friend) fun check(arg0: &BillingConfig) {
        assert!(2 >= arg0.version, 1);
    }

    public(friend) fun check_min(arg0: &Min) {
        assert!(2 >= arg0.value, 1);
    }

    public fun current() : u64 {
        2
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = BillingConfig{
            id      : 0x2::object::new(arg0),
            version : 2,
        };
        0x2::transfer::share_object<BillingConfig>(v0);
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut BillingConfig, arg1: T0) : bool {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun min_value(arg0: &Min) : u64 {
        arg0.value
    }

    public fun min_version(arg0: &BillingConfig) : u64 {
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

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut BillingConfig, arg2: u64) {
        assert!(arg2 >= arg1.version && arg2 <= 2, 2);
        arg1.version = arg2;
        let v0 = MinVersionSet{
            object : 0x2::object::id<BillingConfig>(arg1),
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public(friend) fun uid(arg0: &BillingConfig) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut BillingConfig) : &mut 0x2::object::UID {
        check(arg0);
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

