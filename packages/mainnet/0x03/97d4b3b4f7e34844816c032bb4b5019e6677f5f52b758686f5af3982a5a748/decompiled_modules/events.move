module 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::events {
    struct Event<T0: copy + drop> has copy, drop {
        event: T0,
    }

    struct SetOracleRegistryEvent has copy, drop, store {
        previous_oracle_registry_id: 0x1::option::Option<0x2::object::ID>,
        oracle_registry_id: 0x2::object::ID,
    }

    public(friend) fun emit_event<T0: copy + drop>(arg0: T0) {
        let v0 = Event<T0>{event: arg0};
        0x2::event::emit<Event<T0>>(v0);
    }

    public(friend) fun new_set_oracle_registry_event(arg0: 0x1::option::Option<0x2::object::ID>, arg1: 0x2::object::ID) : SetOracleRegistryEvent {
        SetOracleRegistryEvent{
            previous_oracle_registry_id : arg0,
            oracle_registry_id          : arg1,
        }
    }

    // decompiled from Move bytecode v7
}

