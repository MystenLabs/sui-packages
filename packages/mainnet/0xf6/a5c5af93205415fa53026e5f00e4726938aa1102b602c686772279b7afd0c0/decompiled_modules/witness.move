module 0xf6a5c5af93205415fa53026e5f00e4726938aa1102b602c686772279b7afd0c0::witness {
    struct WaterXPerp has drop {
        dummy_field: bool,
    }

    public(friend) fun witness() : WaterXPerp {
        WaterXPerp{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

