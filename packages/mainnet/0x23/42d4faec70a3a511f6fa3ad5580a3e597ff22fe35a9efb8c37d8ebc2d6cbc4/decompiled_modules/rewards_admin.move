module 0x2342d4faec70a3a511f6fa3ad5580a3e597ff22fe35a9efb8c37d8ebc2d6cbc4::rewards_admin {
    struct Version has key {
        id: 0x2::object::UID,
        value: u64,
        u64_padding: vector<u64>,
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Version{
            id          : 0x2::object::new(arg0),
            value       : 1,
            u64_padding : vector[],
        };
        0x2::transfer::share_object<Version>(v0);
    }

    entry fun upgrade(arg0: &0x9c5f6ce4bd9315bee9da19e6ecc9e333fe85de1f4814dffcc6eda4ba7afbd928::admin::Version, arg1: &mut Version, arg2: &0x2::tx_context::TxContext) {
        0x9c5f6ce4bd9315bee9da19e6ecc9e333fe85de1f4814dffcc6eda4ba7afbd928::admin::assert_authority(arg0, arg2);
        version_check(arg1);
        arg1.value = 1;
    }

    public fun value(arg0: &Version) : u64 {
        arg0.value
    }

    public fun value_of_this_package() : u64 {
        1
    }

    public(friend) fun version_check(arg0: &Version) {
        assert!(1 >= arg0.value, 2900);
    }

    // decompiled from Move bytecode v7
}

