module 0xb49c14ef41d3d350a66b7b9f7dcd2c9e179c5b3fdcb62db926f48d20ff9914d2::version {
    struct Version has store, key {
        id: 0x2::object::UID,
        value: u64,
    }

    struct VersionCap has store, key {
        id: 0x2::object::UID,
    }

    public fun assert_current_version(arg0: &Version) {
        abort 0
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun is_current_version(arg0: &Version) : bool {
        abort 0
    }

    public fun upgrade(arg0: &mut Version, arg1: &VersionCap) {
        abort 0
    }

    public fun value(arg0: &Version) : u64 {
        abort 0
    }

    // decompiled from Move bytecode v7
}

