module 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness {
    struct MorphingWitness has drop {
        dummy_field: bool,
    }

    public(friend) fun w() : MorphingWitness {
        MorphingWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

