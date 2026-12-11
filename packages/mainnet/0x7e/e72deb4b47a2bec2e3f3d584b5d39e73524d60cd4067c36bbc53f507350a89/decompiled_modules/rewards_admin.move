module 0x7ee72deb4b47a2bec2e3f3d584b5d39e73524d60cd4067c36bbc53f507350a89::rewards_admin {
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

    entry fun upgrade(arg0: &0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::Version, arg1: &mut Version, arg2: &0x2::tx_context::TxContext) {
        0x8c46da539019cbe7992079e8069a367dacc573865a4d92b7c8963e95c45e5a96::admin::assert_authority(arg0, arg2);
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

