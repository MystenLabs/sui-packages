module 0x2e4812cc86c9b56a8db20c5f94f324c547203c19179dc28c1e63081722fd6aec::counter {
    struct Counter has store, key {
        id: 0x2::object::UID,
        value: u64,
    }

    public fun bump(arg0: &mut Counter) {
        arg0.value = arg0.value + 1;
    }

    public fun bump_twice(arg0: &mut Counter) {
        arg0.value = arg0.value + 2;
    }

    public fun create(arg0: &mut 0x2::tx_context::TxContext) : Counter {
        Counter{
            id    : 0x2::object::new(arg0),
            value : 0,
        }
    }

    public fun value(arg0: &Counter) : u64 {
        arg0.value
    }

    // decompiled from Move bytecode v7
}

