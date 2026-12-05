module 0xa8cf970d17d8eccbc366c819034d93a3301af7b30759fb925cd1c00cbb2bb2ac::identity {
    struct BrickhouseIdentity has key {
        id: 0x2::object::UID,
        controller: address,
        successor: 0x1::option::Option<address>,
    }

    public fun accept_control(arg0: &mut BrickhouseIdentity, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(arg0.successor == 0x1::option::some<address>(v0), 1);
        arg0.controller = v0;
        arg0.successor = 0x1::option::none<address>();
    }

    public fun controller(arg0: &BrickhouseIdentity) : address {
        arg0.controller
    }

    public fun create(arg0: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = BrickhouseIdentity{
            id         : 0x2::object::new(arg0),
            controller : 0x2::tx_context::sender(arg0),
            successor  : 0x1::option::none<address>(),
        };
        0x2::transfer::share_object<BrickhouseIdentity>(v0);
        0x2::object::id<BrickhouseIdentity>(&v0)
    }

    public fun set_successor(arg0: &mut BrickhouseIdentity, arg1: 0x1::option::Option<address>, arg2: &0x2::tx_context::TxContext) {
        assert!(0x2::tx_context::sender(arg2) == arg0.controller, 0);
        if (0x1::option::is_some<address>(&arg1)) {
            let v0 = *0x1::option::borrow<address>(&arg1);
            assert!(v0 != @0x0 && v0 != arg0.controller, 2);
        };
        arg0.successor = arg1;
    }

    public fun successor(arg0: &BrickhouseIdentity) : 0x1::option::Option<address> {
        arg0.successor
    }

    // decompiled from Move bytecode v7
}

