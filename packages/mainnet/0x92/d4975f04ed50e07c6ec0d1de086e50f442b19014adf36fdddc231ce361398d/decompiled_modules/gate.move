module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate {
    struct ComputeConfig has key {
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

    public(friend) fun check(arg0: &ComputeConfig) {
        assert!(3 >= arg0.version, 1);
    }

    public(friend) fun check_min(arg0: &Min) {
        assert!(3 >= arg0.value, 1);
    }

    public(friend) fun close_min(arg0: &mut Min) {
        arg0.value = 18446744073709551615;
    }

    public fun current() : u64 {
        3
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = ComputeConfig{
            id      : 0x2::object::new(arg0),
            version : 3,
        };
        0x2::transfer::share_object<ComputeConfig>(v0);
    }

    public fun is_closed(arg0: &Min) : bool {
        arg0.value == 18446744073709551615
    }

    public(friend) fun mark<T0: copy + drop + store>(arg0: &mut ComputeConfig, arg1: T0) : bool {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            return false
        };
        0x2::dynamic_field::add<T0, bool>(&mut arg0.id, arg1, true);
        true
    }

    public fun min_value(arg0: &Min) : u64 {
        arg0.value
    }

    public fun min_version(arg0: &ComputeConfig) : u64 {
        arg0.version
    }

    public(friend) fun new_min() : Min {
        Min{value: 3}
    }

    public(friend) fun raise_min(arg0: 0x2::object::ID, arg1: &mut Min, arg2: u64) {
        assert!(arg2 >= arg1.value && arg2 <= 3, 2);
        arg1.value = arg2;
        let v0 = MinVersionSet{
            object : arg0,
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut ComputeConfig, arg2: u64) {
        assert!(arg2 >= arg1.version && arg2 <= 3, 2);
        arg1.version = arg2;
        let v0 = MinVersionSet{
            object : 0x2::object::id<ComputeConfig>(arg1),
            min    : arg2,
        };
        0x2::event::emit_authenticated<MinVersionSet>(v0);
    }

    public(friend) fun uid(arg0: &ComputeConfig) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut ComputeConfig) : &mut 0x2::object::UID {
        check(arg0);
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

