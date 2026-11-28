module 0x99cab7c47b6e62f7ec3db27b9b7d90eb4a844de22789eb0c627f9076d9c603ed::state {
    struct State has key {
        id: 0x2::object::UID,
        slot: u8,
        armed: bool,
    }

    struct StateCap has key {
        id: 0x2::object::UID,
        slot: u8,
    }

    struct StateAdmin has key {
        id: 0x2::object::UID,
        next_slot: u8,
    }

    entry fun add_slot(arg0: &mut StateAdmin, arg1: &mut 0x2::tx_context::TxContext) {
        let v0 = arg0.next_slot;
        arg0.next_slot = v0 + 1;
        let v1 = State{
            id    : 0x2::object::new(arg1),
            slot  : v0,
            armed : false,
        };
        0x2::transfer::share_object<State>(v1);
        let v2 = StateCap{
            id   : 0x2::object::new(arg1),
            slot : v0,
        };
        0x2::transfer::transfer<StateCap>(v2, 0x2::tx_context::sender(arg1));
    }

    public fun arm(arg0: &mut State, arg1: &StateCap) {
        assert!(arg0.slot == arg1.slot, 1);
        arg0.armed = true;
    }

    public fun disarm(arg0: &mut State, arg1: &StateCap) {
        assert!(arg0.slot == arg1.slot, 1);
        arg0.armed = false;
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0;
        while (v0 < 8) {
            let v1 = State{
                id    : 0x2::object::new(arg0),
                slot  : v0,
                armed : false,
            };
            0x2::transfer::share_object<State>(v1);
            let v2 = StateCap{
                id   : 0x2::object::new(arg0),
                slot : v0,
            };
            0x2::transfer::transfer<StateCap>(v2, 0x2::tx_context::sender(arg0));
            v0 = v0 + 1;
        };
        let v3 = StateAdmin{
            id        : 0x2::object::new(arg0),
            next_slot : 8,
        };
        0x2::transfer::transfer<StateAdmin>(v3, 0x2::tx_context::sender(arg0));
    }

    public fun is_armed(arg0: &State) : bool {
        arg0.armed
    }

    public fun live(arg0: &State) : bool {
        arg0.armed
    }

    public fun slot(arg0: &State) : u8 {
        arg0.slot
    }

    // decompiled from Move bytecode v7
}

