module 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::stream {
    struct TickState has key {
        id: 0x2::object::UID,
        last_ms: u64,
        version: 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::Min,
    }

    struct TickStateCreated has copy, drop, store {
        dummy_field: bool,
    }

    struct Tick has copy, drop {
        at_ms: u64,
    }

    public(friend) entry fun create_tick_state(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x2::tx_context::TxContext) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_current(arg1);
        let v0 = TickStateCreated{dummy_field: false};
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::mark<TickStateCreated>(arg1, v0), 1);
        let v1 = TickState{
            id      : 0x2::object::new(arg2),
            last_ms : 0,
            version : 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::new(),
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
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::value(&arg0.version)
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut TickState, arg2: u64) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::raise(0x2::object::id<TickState>(arg1), &mut arg1.version, arg2);
    }

    public fun tick(arg0: &mut TickState, arg1: &0x2::clock::Clock) : bool {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::gate::check(&arg0.version);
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

