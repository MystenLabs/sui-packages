module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : AdminCap {
        AdminCap{id: 0x2::object::new(arg0)}
    }

    // decompiled from Move bytecode v7
}

