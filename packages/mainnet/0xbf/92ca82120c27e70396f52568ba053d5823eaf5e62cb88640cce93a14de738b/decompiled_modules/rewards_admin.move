module 0xbf92ca82120c27e70396f52568ba053d5823eaf5e62cb88640cce93a14de738b::rewards_admin {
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

    entry fun upgrade(arg0: &0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::Version, arg1: &mut Version, arg2: &0x2::tx_context::TxContext) {
        0xb0dde49e23c3cba80037bbc207242ce7d05bfadf1afbedd031f3f7ad0daf0d38::admin::assert_authority(arg0, arg2);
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

