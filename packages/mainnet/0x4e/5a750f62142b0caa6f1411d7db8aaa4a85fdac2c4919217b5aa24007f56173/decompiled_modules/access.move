module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::access {
    public fun actor(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) : address {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg0, arg1, arg2)
    }

    public fun assert_admin(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : address {
        let v0 = actor(arg3, arg4, arg5);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_admin(arg0, arg1, arg2, v0), 3);
        v0
    }

    public fun assert_member(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : address {
        if (is_service(arg0, arg3, arg5, arg6)) {
            return service_sender(arg0, arg1, arg2, arg6)
        };
        let v0 = actor(arg4, arg5, arg6);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_member(arg0, arg1, arg2, v0), 1);
        v0
    }

    public fun assert_owner(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        let v0 = actor(arg1, arg2, arg3);
        assert!(v0 == 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::owner(arg0), 6);
        v0
    }

    public fun assert_service(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        assert!(is_service(arg0, arg1, arg2, arg3), 4);
        0x2::tx_context::sender(arg3)
    }

    public fun assert_writer(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : address {
        if (is_service(arg0, arg3, arg5, arg6)) {
            return service_sender(arg0, arg1, arg2, arg6)
        };
        let v0 = actor(arg4, arg5, arg6);
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_writer(arg0, arg1, arg2, v0), 2);
        v0
    }

    public fun is_group_admin(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: address) : bool {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_admin(arg0, arg1, arg2, arg3)
    }

    public fun is_group_member(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: address) : bool {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_member(arg0, arg1, arg2, arg3)
    }

    public fun is_group_writer(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: address) : bool {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_writer(arg0, arg1, arg2, arg3)
    }

    public fun is_service(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : bool {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::admits(arg0, arg1, 0x2::tx_context::sender(arg3), arg2)
    }

    fun service_sender(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: &0x2::tx_context::TxContext) : address {
        assert!(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group::is_linked(arg0, arg1, arg2), 5);
        0x2::tx_context::sender(arg3)
    }

    // decompiled from Move bytecode v7
}

