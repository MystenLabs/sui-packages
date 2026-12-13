module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::lease {
    struct LeaseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Lease has copy, drop, store {
        holder: address,
        node: u64,
        term: u64,
        since_ms: u64,
        expires_ms: u64,
        handled_ms: u64,
        position: vector<u8>,
    }

    struct LeaseTaken has copy, drop {
        group_id: 0x2::object::ID,
        holder: address,
        node: u64,
        term: u64,
        expires_ms: u64,
        previous: 0x1::option::Option<address>,
        reason: u8,
        handled_ms: u64,
    }

    struct LeaseReleased has copy, drop {
        group_id: 0x2::object::ID,
        holder: address,
        term: u64,
    }

    struct LeaseReset has copy, drop {
        group_id: 0x2::object::ID,
        by: address,
        term: u64,
        handled_ms: u64,
    }

    public fun lease(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup) : Lease {
        let v0 = LeaseKey{dummy_field: false};
        *0x2::dynamic_field::borrow<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v0)
    }

    public(friend) entry fun advance(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: u64, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        assert!(is_holder(arg1, 0x2::tx_context::sender(arg4), arg3), 7);
        assert!(arg2 <= 0x2::clock::timestamp_ms(arg3), 9);
        let v0 = LeaseKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow_mut<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1), v0);
        assert!(arg2 >= v1.handled_ms, 8);
        v1.handled_ms = arg2;
    }

    public(friend) entry fun assert_holder(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) {
        assert!(is_holder(arg0, 0x2::tx_context::sender(arg2), arg1), 7);
    }

    public(friend) entry fun claim(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg2);
        let v0 = 0x2::tx_context::sender(arg4);
        let v1 = 0x2::clock::timestamp_ms(arg3);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg2, v0, arg3), 1);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg2, v0);
        let v3 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v2);
        let v4 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg2, v3);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v4) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_compute(), 2);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_service(arg1, v0, arg3), 3);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::policy_admits(arg1, arg2, v0, arg3), 4);
        assert!(!silent(arg2, v3, v1), 5);
        let v5 = 0x1::option::destroy_some<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ServiceGrant>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::service_grant(arg1, v0));
        let v6 = 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::grant_expires_ms(&v5);
        let v7 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_expires_ms(&v2);
        let v8 = if (v6 < v7) {
            v6
        } else {
            v7
        };
        let v9 = state(arg1, arg2, arg3);
        if (v9 == 1) {
            let v10 = LeaseKey{dummy_field: false};
            let v11 = Lease{
                holder     : v0,
                node       : v3,
                term       : 1,
                since_ms   : v1,
                expires_ms : v8,
                handled_ms : v1,
                position   : b"",
            };
            0x2::dynamic_field::add<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1), v10, v11);
            let v12 = LeaseTaken{
                group_id   : 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg1),
                holder     : v0,
                node       : v3,
                term       : 1,
                expires_ms : v8,
                previous   : 0x1::option::none<address>(),
                reason     : v9,
                handled_ms : v1,
            };
            0x2::event::emit<LeaseTaken>(v12);
            return
        };
        let v13 = LeaseKey{dummy_field: false};
        let v14 = 0x2::dynamic_field::borrow_mut<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1), v13);
        if (v14.holder == v0 && v1 < v14.expires_ms) {
            if (v8 / 86400000 > v14.expires_ms / 86400000) {
                let v15 = LeaseTaken{
                    group_id   : 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg1),
                    holder     : v0,
                    node       : v3,
                    term       : v14.term,
                    expires_ms : v8,
                    previous   : 0x1::option::some<address>(v0),
                    reason     : 0,
                    handled_ms : v14.handled_ms,
                };
                0x2::event::emit<LeaseTaken>(v15);
            };
            v14.expires_ms = v8;
            return
        };
        assert!(v9 != 0, 6);
        v14.holder = v0;
        v14.node = v3;
        v14.term = v14.term + 1;
        v14.since_ms = v1;
        v14.expires_ms = v8;
        let v16 = LeaseTaken{
            group_id   : 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg1),
            holder     : v0,
            node       : v3,
            term       : v14.term,
            expires_ms : v8,
            previous   : 0x1::option::some<address>(v14.holder),
            reason     : v9,
            handled_ms : v14.handled_ms,
        };
        0x2::event::emit<LeaseTaken>(v16);
    }

    fun clear(arg0: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: address, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = LeaseKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<LeaseKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v1)) {
            return
        };
        let v2 = LeaseKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg0), v2);
        if (v3.expires_ms > v0) {
            v3.expires_ms = v0;
        };
        if (v3.handled_ms < v0) {
            v3.handled_ms = v0;
        };
        v3.position = b"";
        let v4 = LeaseReset{
            group_id   : 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg0),
            by         : arg1,
            term       : v3.term,
            handled_ms : v3.handled_ms,
        };
        0x2::event::emit<LeaseReset>(v4);
    }

    public fun expires_ms(arg0: &Lease) : u64 {
        arg0.expires_ms
    }

    public fun handled_ms(arg0: &Lease) : u64 {
        arg0.handled_ms
    }

    public fun has_lease(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup) : bool {
        let v0 = LeaseKey{dummy_field: false};
        0x2::dynamic_field::exists<LeaseKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v0)
    }

    public fun holder(arg0: &Lease) : address {
        arg0.holder
    }

    public fun is_holder(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: address, arg2: &0x2::clock::Clock) : bool {
        let v0 = LeaseKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<LeaseKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v0)) {
            return false
        };
        let v1 = LeaseKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v1);
        v2.holder == arg1 && 0x2::clock::timestamp_ms(arg2) < v2.expires_ms
    }

    public fun max_position() : u64 {
        128
    }

    public fun node(arg0: &Lease) : u64 {
        arg0.node
    }

    public fun position(arg0: &Lease) : &vector<u8> {
        &arg0.position
    }

    public(friend) entry fun release(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = LeaseKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<LeaseKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg1), v1)) {
            return
        };
        let v2 = LeaseKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1), v2);
        if (v3.holder != 0x2::tx_context::sender(arg3) || v0 >= v3.expires_ms) {
            return
        };
        v3.expires_ms = v0;
        let v4 = LeaseReleased{
            group_id : 0x2::object::id<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup>(arg1),
            holder   : v3.holder,
            term     : v3.term,
        };
        0x2::event::emit<LeaseReleased>(v4);
    }

    public(friend) entry fun reset(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg2, arg3, arg4);
        assert!(v0 == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner(arg1), 11);
        clear(arg1, v0, arg3);
    }

    public(friend) entry fun reset_with_db(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg4, arg5, arg6);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_admin(arg1, arg2, arg3, v0), 11);
        clear(arg1, v0, arg5);
    }

    public(friend) entry fun set_position(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg2: vector<u8>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        assert!(is_holder(arg1, 0x2::tx_context::sender(arg4), arg3), 7);
        assert!(0x1::vector::length<u8>(&arg2) <= 128, 10);
        let v0 = LeaseKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid_mut(arg1), v0).position = arg2;
    }

    fun silent(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg1: u64, arg2: u64) : bool {
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg0, arg1);
        arg2 > 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_seen_ms(&v0) + 900000
    }

    public fun silent_ms() : u64 {
        900000
    }

    public fun since_ms(arg0: &Lease) : u64 {
        arg0.since_ms
    }

    public fun state(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock) : u8 {
        let v0 = LeaseKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<LeaseKey>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v0)) {
            return 1
        };
        let v1 = LeaseKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<LeaseKey, Lease>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::uid(arg0), v1);
        let v3 = 0x2::clock::timestamp_ms(arg2);
        if (v3 >= v2.expires_ms) {
            return 2
        };
        if (!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg1, v2.holder, arg2)) {
            return 3
        };
        if (!0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_service(arg0, v2.holder, arg2)) {
            return 4
        };
        if (!0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::policy_admits(arg0, arg1, v2.holder, arg2)) {
            return 5
        };
        if (silent(arg1, v2.node, v3)) {
            return 6
        };
        0
    }

    public fun state_expired() : u8 {
        2
    }

    public fun state_held() : u8 {
        0
    }

    public fun state_never() : u8 {
        1
    }

    public fun state_not_allowed() : u8 {
        5
    }

    public fun state_not_serving() : u8 {
        4
    }

    public fun state_silent() : u8 {
        6
    }

    public fun state_untrusted() : u8 {
        3
    }

    public fun term(arg0: &Lease) : u64 {
        arg0.term
    }

    // decompiled from Move bytecode v7
}

