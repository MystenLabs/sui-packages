module 0x3622a76efc6f1f3307ac0562424ea7bcf5de7a154d83ba74300a3743590595c6::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Witness> {
        0x1::internal::permit<Witness>()
    }

    // decompiled from Move bytecode v7
}

