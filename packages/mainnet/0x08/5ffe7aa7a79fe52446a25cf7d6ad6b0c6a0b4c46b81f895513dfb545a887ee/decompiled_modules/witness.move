module 0x85ffe7aa7a79fe52446a25cf7d6ad6b0c6a0b4c46b81f895513dfb545a887ee::witness {
    struct Witness has drop {
        dummy_field: bool,
    }

    public(friend) fun new() : Witness {
        Witness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

