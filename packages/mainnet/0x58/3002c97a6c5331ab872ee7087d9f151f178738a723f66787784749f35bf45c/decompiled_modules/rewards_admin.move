module 0x583002c97a6c5331ab872ee7087d9f151f178738a723f66787784749f35bf45c::rewards_admin {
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

    entry fun upgrade(arg0: &0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::Version, arg1: &mut Version, arg2: &0x2::tx_context::TxContext) {
        0xb1e85d680af8ec0cecdf754ba7bb897ec81d8f556e7fdef459e35e7caf402bc2::admin::assert_authority(arg0, arg2);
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

