module 0x3f84983a62165bd7a5bc7fdeedd7405699dcabb2aa31cbf06878347fe19a5be0::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Witness> {
        0x1::internal::permit<Witness>()
    }

    // decompiled from Move bytecode v7
}

