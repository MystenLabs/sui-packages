module 0x9954ebbadb24475085c045b53e908c92ec781b4a224b7ee0e0c1c1cd72b3e51f::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Witness> {
        0x1::internal::permit<Witness>()
    }

    // decompiled from Move bytecode v7
}

