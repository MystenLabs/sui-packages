module 0xa8e642eab01619308ea2d53e5becb3b0788da960ed0e431c37b86b61668de9f0::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun new() : Witness {
        Witness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

