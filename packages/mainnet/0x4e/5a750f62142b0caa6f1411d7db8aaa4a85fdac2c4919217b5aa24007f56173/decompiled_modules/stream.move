module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::stream {
    struct TickState has key {
        id: 0x2::object::UID,
        last_ms: u64,
        version: 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::Min,
    }

    struct TickStateCreated has copy, drop, store {
        dummy_field: bool,
    }

    struct Tick has copy, drop {
        at_ms: u64,
    }

    public(friend) entry fun create_tick_state(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &mut 0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        let v0 = TickStateCreated{dummy_field: false};
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::mark<TickStateCreated>(arg1, v0), 1);
        let v1 = TickState{
            id      : 0x2::object::new(arg2),
            last_ms : 0,
            version : 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::new_min(),
        };
        0x2::transfer::share_object<TickState>(v1);
    }

    public fun last_ms(arg0: &TickState) : u64 {
        arg0.last_ms
    }

    public fun min_interval_ms() : u64 {
        60000
    }

    public fun min_version(arg0: &TickState) : u64 {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::min_value(&arg0.version)
    }

    public fun set_min_version(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut TickState, arg2: u64) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::raise_min(0x2::object::id<TickState>(arg1), &mut arg1.version, arg2);
    }

    public fun tick(arg0: &mut TickState, arg1: &0x2::clock::Clock) : bool {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.version);
        let v0 = 0x2::clock::timestamp_ms(arg1);
        if (arg0.last_ms != 0 && v0 < arg0.last_ms + 60000) {
            return false
        };
        arg0.last_ms = v0;
        let v1 = Tick{at_ms: v0};
        0x2::event::emit_authenticated<Tick>(v1);
        true
    }

    public fun tick_at_ms(arg0: &Tick) : u64 {
        arg0.at_ms
    }

    // decompiled from Move bytecode v7
}

