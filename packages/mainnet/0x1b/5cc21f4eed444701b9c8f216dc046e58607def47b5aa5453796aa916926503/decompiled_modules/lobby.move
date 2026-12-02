module 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::lobby {
    struct Lobbies has key {
        id: 0x2::object::UID,
    }

    struct Open has copy, drop, store {
        pos0: 0x2::object::ID,
    }

    struct Protected has copy, drop, store {
        pos0: address,
    }

    struct Lobby has store {
        size: u8,
        guest: 0x1::option::Option<0x2::object::ID>,
        kicked: vector<0x2::object::ID>,
    }

    fun remove<T0: copy + drop + store>(arg0: &mut Lobbies, arg1: T0) : Lobby {
        assert!(0x2::dynamic_field::exists<T0>(&arg0.id, arg1), 2);
        0x2::dynamic_field::remove<T0, Lobby>(&mut arg0.id, arg1)
    }

    fun add<T0: copy + drop + store>(arg0: &mut Lobbies, arg1: T0, arg2: Lobby) {
        assert!(!0x2::dynamic_field::exists<T0>(&arg0.id, arg1), 1);
        0x2::dynamic_field::add<T0, Lobby>(&mut arg0.id, arg1, arg2);
    }

    public(friend) fun new(arg0: &mut 0x2::tx_context::TxContext) : Lobbies {
        Lobbies{id: 0x2::object::new(arg0)}
    }

    public(friend) fun close(arg0: &mut Lobbies, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::search_order(arg1);
        if (0x1::option::is_some<0x2::object::ID>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x2::object::ID>(v0);
            let v2 = if (v1 == 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg1)) {
                let v3 = Open{pos0: v1};
                remove<Open>(arg0, v3)
            } else {
                let v4 = Protected{pos0: 0x2::object::id_to_address(&v1)};
                remove<Protected>(arg0, v4)
            };
            let Lobby {
                size   : _,
                guest  : v6,
                kicked : _,
            } = v2;
            let v8 = v6;
            assert!(0x2::tx_context::sender(arg3) == 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::owner(arg1) || expired(arg1, arg2), 9);
            assert!(0x1::option::is_none<0x2::object::ID>(&v8), 10);
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::clear_search(arg1);
            return
        } else {
            0x1::option::destroy_none<0x2::object::ID>(v0);
            abort 2
        };
    }

    public(friend) fun destroy(arg0: Lobbies) {
        let Lobbies { id: v0 } = arg0;
        0x2::object::delete(v0);
    }

    fun expired(arg0: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg1: u64) : bool {
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::search_timed_out(arg0, arg1, 600000)
    }

    public(friend) fun join_open(arg0: &mut Lobbies, arg1: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg3: u64) {
        let v0 = Open{pos0: 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg1)};
        assert!(0x2::dynamic_field::exists<Open>(&arg0.id, v0), 2);
        assert!(!expired(arg1, arg3), 4);
        let v1 = 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg2);
        let v2 = 0x2::dynamic_field::borrow_mut<Open, Lobby>(&mut arg0.id, v0);
        assert!(0x1::option::is_none<0x2::object::ID>(&v2.guest), 5);
        assert!(!0x1::vector::contains<0x2::object::ID>(&v2.kicked, &v1), 6);
        0x1::option::fill<0x2::object::ID>(&mut v2.guest, v1);
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::start_search(arg2, v0.pos0, arg3, 0x2::object::id<Lobbies>(arg0), 0x1::option::none<address>());
    }

    public(friend) fun join_protected(arg0: &mut Lobbies, arg1: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: vector<u8>, arg3: u64) : u8 {
        let v0 = protected(0x2::address::from_bytes(0x2::hash::blake2b256(&arg2)));
        assert!(0x2::dynamic_field::exists<Protected>(&arg0.id, v0), 2);
        assert!(0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::search_order(arg1) == 0x1::option::some<0x2::object::ID>(0x2::object::id_from_address(v0.pos0)), 3);
        assert!(!expired(arg1, arg3), 4);
        let Lobby {
            size   : v1,
            guest  : _,
            kicked : _,
        } = 0x2::dynamic_field::remove<Protected, Lobby>(&mut arg0.id, v0);
        v1
    }

    public(friend) fun kick(arg0: &mut Lobbies, arg1: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg4) == 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::owner(arg1);
        let v1 = slot(arg0, 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg1), arg2);
        assert!(v0 || expired(arg1, arg3), 9);
        v1.guest = 0x1::option::none<0x2::object::ID>();
        if (v0) {
            if (0x1::vector::length<0x2::object::ID>(&v1.kicked) == 16) {
                0x1::vector::remove<0x2::object::ID>(&mut v1.kicked, 0);
            };
            0x1::vector::push_back<0x2::object::ID>(&mut v1.kicked, 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg2));
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::clear_search(arg2);
    }

    public(friend) fun leave(arg0: &mut Lobbies, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account) {
        let v0 = 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::search_order(arg1);
        if (0x1::option::is_some<0x2::object::ID>(&v0)) {
            slot(arg0, 0x1::option::destroy_some<0x2::object::ID>(v0), arg1).guest = 0x1::option::none<0x2::object::ID>();
            0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::clear_search(arg1);
            return
        } else {
            0x1::option::destroy_none<0x2::object::ID>(v0);
            abort 2
        };
    }

    public(friend) fun open(arg0: &mut Lobbies, arg1: &mut 0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: u8, arg3: 0x1::option::Option<address>, arg4: u64) {
        assert!(arg2 >= 3 && arg2 <= 4, 0);
        let v0 = Lobby{
            size   : arg2,
            guest  : 0x1::option::none<0x2::object::ID>(),
            kicked : 0x1::vector::empty<0x2::object::ID>(),
        };
        let v1 = if (0x1::option::is_some<address>(&arg3)) {
            let v2 = protected(0x1::option::destroy_some<address>(arg3));
            add<Protected>(arg0, v2, v0);
            0x2::object::id_from_address(v2.pos0)
        } else {
            let v3 = Open{pos0: 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg1)};
            add<Open>(arg0, v3, v0);
            v3.pos0
        };
        0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::start_search(arg1, v1, arg4, 0x2::object::id<Lobbies>(arg0), 0x1::option::none<address>());
    }

    fun protected(arg0: address) : Protected {
        let v0 = 0x2::address::to_bytes(arg0);
        Protected{pos0: 0x2::address::from_bytes(0x2::hash::blake2b256(&v0))}
    }

    public(friend) fun remove_all(arg0: &mut Lobbies, arg1: vector<0x2::object::ID>, arg2: vector<address>) {
        0x1::vector::reverse<0x2::object::ID>(&mut arg1);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x2::object::ID>(&arg1)) {
            let v1 = Open{pos0: 0x1::vector::pop_back<0x2::object::ID>(&mut arg1)};
            remove_if_there<Open>(arg0, v1);
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<0x2::object::ID>(arg1);
        0x1::vector::reverse<address>(&mut arg2);
        let v2 = 0;
        while (v2 < 0x1::vector::length<address>(&arg2)) {
            let v3 = Protected{pos0: 0x1::vector::pop_back<address>(&mut arg2)};
            remove_if_there<Protected>(arg0, v3);
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<address>(arg2);
    }

    fun remove_if_there<T0: copy + drop + store>(arg0: &mut Lobbies, arg1: T0) {
        if (0x2::dynamic_field::exists<T0>(&arg0.id, arg1)) {
            let Lobby {
                size   : _,
                guest  : _,
                kicked : _,
            } = 0x2::dynamic_field::remove<T0, Lobby>(&mut arg0.id, arg1);
        };
    }

    public(friend) fun share(arg0: Lobbies) {
        0x2::transfer::share_object<Lobbies>(arg0);
    }

    fun slot(arg0: &mut Lobbies, arg1: 0x2::object::ID, arg2: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account) : &mut Lobby {
        let v0 = Open{pos0: arg1};
        assert!(0x2::dynamic_field::exists<Open>(&arg0.id, v0), 2);
        let v1 = 0x2::dynamic_field::borrow_mut<Open, Lobby>(&mut arg0.id, v0);
        assert!(0x1::option::is_some<0x2::object::ID>(&v1.guest), 7);
        assert!(v1.guest == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg2)), 8);
        v1
    }

    public(friend) fun start(arg0: &mut Lobbies, arg1: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg2: &0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account, arg3: u64) : u8 {
        let v0 = Open{pos0: 0x2::object::id<0x1b5cc21f4eed444701b9c8f216dc046e58607def47b5aa5453796aa916926503::account::Account>(arg1)};
        slot(arg0, v0.pos0, arg2);
        assert!(!expired(arg1, arg3), 4);
        let Lobby {
            size   : v1,
            guest  : _,
            kicked : _,
        } = 0x2::dynamic_field::remove<Open, Lobby>(&mut arg0.id, v0);
        v1
    }

    // decompiled from Move bytecode v7
}

