module 0x39adeab1e57e15bb3430c0c57cec74bb8b91d232301531b4c47521d5a2590ec2::admin {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : AdminCap {
        AdminCap{id: 0x2::object::new(arg0)}
    }

    // decompiled from Move bytecode v7
}

