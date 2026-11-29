module 0x6351a5e35c3df5b2ff45955b194911b1306aa2ee738bbd37e0d918c54b3c51b::admin {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : AdminCap {
        AdminCap{id: 0x2::object::new(arg0)}
    }

    // decompiled from Move bytecode v7
}

