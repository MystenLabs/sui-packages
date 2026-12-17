module 0xbadc9f5591fa91dc64ea2b882f9a7f8791c86eb3f9bbdcc88b184278011f7780::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun permit() : 0x1::internal::Permit<Witness> {
        0x1::internal::permit<Witness>()
    }

    // decompiled from Move bytecode v7
}

