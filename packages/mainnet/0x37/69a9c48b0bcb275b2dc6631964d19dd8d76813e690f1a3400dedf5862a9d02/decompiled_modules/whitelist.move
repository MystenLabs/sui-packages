module 0xf511a31a38668f375ba7cb90cca296e2b22761ad0cf63daee04c6dc027df98c2::whitelist {
    struct Whitelist has key {
        id: 0x2::object::UID,
        enabled: bool,
        members: 0x2::table::Table<address, bool>,
        count: u64,
    }

    public fun add(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut Whitelist, arg2: address) {
        if (0x2::table::contains<address, bool>(&arg1.members, arg2)) {
            let v0 = 0x2::table::borrow_mut<address, bool>(&mut arg1.members, arg2);
            if (!*v0) {
                *v0 = true;
                arg1.count = arg1.count + 1;
            };
        } else {
            0x2::table::add<address, bool>(&mut arg1.members, arg2, true);
            arg1.count = arg1.count + 1;
        };
    }

    public fun assert_can_buy(arg0: &Whitelist, arg1: address) {
        if (!arg0.enabled) {
            return
        };
        assert!(0x2::table::contains<address, bool>(&arg0.members, arg1) && *0x2::table::borrow<address, bool>(&arg0.members, arg1), 1);
    }

    public fun enabled(arg0: &Whitelist) : bool {
        arg0.enabled
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::table::new<address, bool>(arg0);
        0x2::table::add<address, bool>(&mut v0, 0x2::tx_context::sender(arg0), true);
        let v1 = Whitelist{
            id      : 0x2::object::new(arg0),
            enabled : true,
            members : v0,
            count   : 1,
        };
        0x2::transfer::share_object<Whitelist>(v1);
    }

    public fun is_whitelisted(arg0: &Whitelist, arg1: address) : bool {
        if (!arg0.enabled) {
            return true
        };
        0x2::table::contains<address, bool>(&arg0.members, arg1) && *0x2::table::borrow<address, bool>(&arg0.members, arg1)
    }

    public fun remove(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut Whitelist, arg2: address) {
        if (0x2::table::contains<address, bool>(&arg1.members, arg2)) {
            *0x2::table::borrow_mut<address, bool>(&mut arg1.members, arg2) = false;
        };
    }

    public fun set_enabled(arg0: &0xd5c9263714ab9c1e30ed2f1cfbf2622f77ef92ce13238327fe53e270cfd4eb5c::token::AdminCap, arg1: &mut Whitelist, arg2: bool) {
        arg1.enabled = arg2;
    }

    // decompiled from Move bytecode v7
}

