module 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::stream {
    struct TickState has key {
        id: 0x2::object::UID,
        last_ms: u64,
        version: 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::Min,
    }

    struct TickStateCreated has copy, drop, store {
        dummy_field: bool,
    }

    struct Tick has copy, drop {
        at_ms: u64,
    }

    public(friend) entry fun create_tick_state(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::BillingConfig, arg2: &mut 0x2::tx_context::TxContext) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check(arg1);
        let v0 = TickStateCreated{dummy_field: false};
        assert!(0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::mark<TickStateCreated>(arg1, v0), 1);
        let v1 = TickState{
            id      : 0x2::object::new(arg2),
            last_ms : 0,
            version : 0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::new_min(),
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
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::min_value(&arg0.version)
    }

    public fun set_min_version(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut TickState, arg2: u64) {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::raise_min(0x2::object::id<TickState>(arg1), &mut arg1.version, arg2);
    }

    public fun tick(arg0: &mut TickState, arg1: &0x2::clock::Clock) : bool {
        0xde779ad9d79f7af2951570862dc7c642d3a5688e232cd98ba0f2972dec922b1f::gate::check_min(&arg0.version);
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

