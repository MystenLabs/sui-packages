module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness {
    struct ComputeWitness has drop {
        dummy_field: bool,
    }

    struct SystemWriter has drop {
        dummy_field: bool,
    }

    public fun removed_owner() : 0x1::ascii::String {
        0x1::ascii::string(b"0000000000000000000000000000000000000000000000000000000000000000::reef::Removed")
    }

    public fun retired_owner() : 0x1::ascii::String {
        0x1::ascii::string(b"0000000000000000000000000000000000000000000000000000000000000000::reef::Retired")
    }

    public(friend) fun system_writer() : SystemWriter {
        SystemWriter{dummy_field: false}
    }

    public fun system_writer_owner() : 0x1::ascii::String {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::owner_type_name<SystemWriter>()
    }

    public(friend) fun w() : ComputeWitness {
        ComputeWitness{dummy_field: false}
    }

    // decompiled from Move bytecode v7
}

