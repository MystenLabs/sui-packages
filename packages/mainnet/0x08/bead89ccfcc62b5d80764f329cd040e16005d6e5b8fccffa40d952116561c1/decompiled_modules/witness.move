module 0x8bead89ccfcc62b5d80764f329cd040e16005d6e5b8fccffa40d952116561c1::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun new() : Witness {
        Witness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

