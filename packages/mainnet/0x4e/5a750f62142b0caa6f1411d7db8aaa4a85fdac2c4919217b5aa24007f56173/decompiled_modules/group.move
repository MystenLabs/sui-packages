module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::group {
    struct ComputePolicy has copy, drop, store {
        mode: u8,
        nodes: vector<u64>,
        allow_dev: bool,
        ttl_ms: u64,
    }

    struct ReefGroup has key {
        id: 0x2::object::UID,
        owner: address,
        owner_epoch: u64,
        app_id: 0x1::option::Option<0x2::object::ID>,
        pinned_version: 0x1::option::Option<u64>,
        database_id: 0x1::option::Option<0x2::object::ID>,
        role_registry_id: 0x1::option::Option<0x2::object::ID>,
        decrypt_delegation: 0x1::option::Option<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>,
        compute_policy: ComputePolicy,
        created_ms: u64,
        version: 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::Min,
    }

    struct ServiceGrantKey has copy, drop, store {
        enclave: address,
    }

    struct ServiceGrant has copy, drop, store {
        node: u64,
        granted_ms: u64,
        expires_ms: u64,
    }

    struct ExtKey<phantom T0, T1: copy + drop + store> has copy, drop, store {
        key: T1,
    }

    struct GroupCreated has copy, drop {
        group_id: 0x2::object::ID,
        owner: address,
        app_id: 0x1::option::Option<0x2::object::ID>,
        database_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct GroupOwnerTransferred has copy, drop {
        group_id: 0x2::object::ID,
        from: address,
        to: address,
        owner_epoch: u64,
    }

    struct DatabaseLinked has copy, drop {
        group_id: 0x2::object::ID,
        database_id: 0x2::object::ID,
        role_registry_id: 0x2::object::ID,
        delegation_id: u64,
        by: address,
    }

    struct DelegationReplaced has copy, drop {
        group_id: 0x2::object::ID,
        delegation_id: u64,
        by: address,
    }

    struct PinnedVersionSet has copy, drop {
        group_id: 0x2::object::ID,
        version: 0x1::option::Option<u64>,
        by: address,
    }

    struct ComputePolicySet has copy, drop {
        group_id: 0x2::object::ID,
        mode: u8,
        nodes: vector<u64>,
        allow_dev: bool,
        ttl_ms: u64,
        by: address,
    }

    struct ServiceAccessClaimed has copy, drop {
        group_id: 0x2::object::ID,
        enclave: address,
        node: u64,
        expires_ms: u64,
    }

    struct ServiceAccessRevoked has copy, drop {
        group_id: 0x2::object::ID,
        enclave: address,
        by: address,
    }

    fun new(arg0: address, arg1: 0x1::option::Option<0x2::object::ID>, arg2: 0x1::option::Option<0x2::object::ID>, arg3: 0x1::option::Option<0x2::object::ID>, arg4: 0x1::option::Option<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : ReefGroup {
        let v0 = ComputePolicy{
            mode      : 0,
            nodes     : vector[],
            allow_dev : false,
            ttl_ms    : 3600000,
        };
        ReefGroup{
            id                 : 0x2::object::new(arg6),
            owner              : arg0,
            owner_epoch        : 0,
            app_id             : arg1,
            pinned_version     : 0x1::option::none<u64>(),
            database_id        : arg2,
            role_registry_id   : arg3,
            decrypt_delegation : arg4,
            compute_policy     : v0,
            created_ms         : 0x2::clock::timestamp_ms(arg5),
            version            : 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::new_min(),
        }
    }

    public fun raise_min(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut ReefGroup, arg2: u64) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::raise_min(0x2::object::id<ReefGroup>(arg1), &mut arg1.version, arg2);
    }

    public fun action_tag_transfer_group_owner() : u8 {
        32
    }

    fun admit_claim(arg0: &ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : (address, u64, u64) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg1, v0, arg2), 11);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg1, v0);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v1);
        let v3 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg1, v2);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v3) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_compute(), 10);
        let v4 = &arg0.compute_policy;
        assert!(v4.mode != 0, 12);
        assert!(v4.mode == 2 || 0x1::vector::contains<u64>(&v4.nodes, &v2), 13);
        assert!(policy_admits(arg0, arg1, v0, arg2), 14);
        let v5 = 0x2::clock::timestamp_ms(arg2);
        let v6 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_expires_ms(&v1);
        let v7 = if (v5 + v4.ttl_ms < v6) {
            v5 + v4.ttl_ms
        } else {
            v6
        };
        assert!(v7 > v5, 11);
        (v0, v2, v7)
    }

    public fun admits(arg0: &ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : bool {
        is_service(arg0, arg2, arg3) && policy_admits(arg0, arg1, arg2, arg3)
    }

    public fun app_id(arg0: &ReefGroup) : 0x1::option::Option<0x2::object::ID> {
        arg0.app_id
    }

    public(friend) fun assert_admin(arg0: &ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : address {
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg3, arg4, arg5);
        assert!(is_admin(arg0, arg1, arg2, v0), 2);
        v0
    }

    fun assert_linkable(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap, arg3: address) {
        assert!(0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegation_get_database_id(arg2) == 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg0), 3);
        assert!(0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::registry_is_linked(arg0, arg1), 4);
        assert!(0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::can_admin(arg0, arg1, arg3), 2);
    }

    public(friend) fun assert_owner(arg0: &ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg1, arg2, arg3);
        assert!(v0 == arg0.owner, 1);
        v0
    }

    public fun claim_service_access_stateless(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.database_id), 5);
        let (v0, v1, v2) = admit_claim(arg1, arg2, arg3, arg4);
        put_grant(arg1, v0, v1, 0x2::clock::timestamp_ms(arg3), v2);
    }

    public fun claim_service_access_with_db(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &mut ReefGroup, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        assert!(arg2.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg3)), 3);
        assert!(0x1::option::is_some<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), 7);
        let (v0, v1, v2) = admit_claim(arg2, arg4, arg5, arg6);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegate_seal_cap_with_delegation(arg0, arg3, 0x1::option::borrow<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), v0, v2 - v3, arg5, arg6);
        put_grant(arg2, v0, v1, v3, v2);
    }

    public fun clear_expired_grant(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: address, arg3: &0x2::clock::Clock) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        let v0 = ServiceGrantKey{enclave: arg2};
        assert!(0x2::dynamic_field::exists<ServiceGrantKey>(&arg1.id, v0), 18);
        let v1 = 0x2::dynamic_field::remove<ServiceGrantKey, ServiceGrant>(&mut arg1.id, v0);
        assert!(0x2::clock::timestamp_ms(arg3) >= v1.expires_ms, 18);
    }

    public fun compute_any() : u8 {
        2
    }

    public fun compute_listed() : u8 {
        1
    }

    public fun compute_off() : u8 {
        0
    }

    public fun compute_policy(arg0: &ReefGroup) : ComputePolicy {
        arg0.compute_policy
    }

    public fun create(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: 0x1::option::Option<0x2::object::ID>, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg2, arg3, arg4);
        let v1 = new(v0, arg1, 0x1::option::none<0x2::object::ID>(), 0x1::option::none<0x2::object::ID>(), 0x1::option::none<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(), arg3, arg4);
        let v2 = 0x2::object::id<ReefGroup>(&v1);
        let v3 = GroupCreated{
            group_id    : v2,
            owner       : v0,
            app_id      : arg1,
            database_id : 0x1::option::none<0x2::object::ID>(),
        };
        0x2::event::emit<GroupCreated>(v3);
        0x2::transfer::share_object<ReefGroup>(v1);
        v2
    }

    public fun create_with_db(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: 0x1::option::Option<0x2::object::ID>, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap, arg5: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg5, arg6, arg7);
        assert_linkable(arg2, arg3, &arg4, v0);
        let v1 = new(v0, arg1, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2)), 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry>(arg3)), 0x1::option::some<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(arg4), arg6, arg7);
        let v2 = 0x2::object::id<ReefGroup>(&v1);
        let v3 = GroupCreated{
            group_id    : v2,
            owner       : v0,
            app_id      : arg1,
            database_id : 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2)),
        };
        0x2::event::emit<GroupCreated>(v3);
        let v4 = DatabaseLinked{
            group_id         : v2,
            database_id      : 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2),
            role_registry_id : 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry>(arg3),
            delegation_id    : 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegation_get_id(&arg4),
            by               : v0,
        };
        0x2::event::emit_authenticated<DatabaseLinked>(v4);
        0x2::transfer::share_object<ReefGroup>(v1);
        v2
    }

    public fun created_ms(arg0: &ReefGroup) : u64 {
        arg0.created_ms
    }

    public fun database_id(arg0: &ReefGroup) : 0x1::option::Option<0x2::object::ID> {
        arg0.database_id
    }

    public fun delegation_id(arg0: &ReefGroup) : 0x1::option::Option<u64> {
        if (0x1::option::is_some<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)) {
            0x1::option::some<u64>(0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegation_get_id(0x1::option::borrow<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)))
        } else {
            0x1::option::none<u64>()
        }
    }

    fun drop_grant(arg0: &mut ReefGroup, arg1: address, arg2: address) {
        let v0 = ServiceGrantKey{enclave: arg1};
        if (0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<ServiceGrantKey, ServiceGrant>(&mut arg0.id, v0);
        };
        let v1 = ServiceAccessRevoked{
            group_id : 0x2::object::id<ReefGroup>(arg0),
            enclave  : arg1,
            by       : arg2,
        };
        0x2::event::emit_authenticated<ServiceAccessRevoked>(v1);
    }

    public fun ext_add<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: T1, arg4: T2) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_extension<T0>(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        let v0 = ExtKey<T0, T1>{key: arg3};
        assert!(!0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg2.id, v0), 16);
        0x2::dynamic_field::add<ExtKey<T0, T1>, T2>(&mut arg2.id, v0, arg4);
    }

    public fun ext_borrow<T0, T1: copy + drop + store, T2: store>(arg0: &ReefGroup, arg1: T1) : &T2 {
        let v0 = ExtKey<T0, T1>{key: arg1};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0), 17);
        0x2::dynamic_field::borrow<ExtKey<T0, T1>, T2>(&arg0.id, v0)
    }

    public fun ext_borrow_mut<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: T1) : &mut T2 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_extension<T0>(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        let v0 = ExtKey<T0, T1>{key: arg3};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg2.id, v0), 17);
        0x2::dynamic_field::borrow_mut<ExtKey<T0, T1>, T2>(&mut arg2.id, v0)
    }

    public fun ext_exists<T0, T1: copy + drop + store>(arg0: &ReefGroup, arg1: T1) : bool {
        let v0 = ExtKey<T0, T1>{key: arg1};
        0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0)
    }

    public fun ext_remove<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: T1) : T2 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_extension<T0>(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        let v0 = ExtKey<T0, T1>{key: arg3};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg2.id, v0), 17);
        0x2::dynamic_field::remove<ExtKey<T0, T1>, T2>(&mut arg2.id, v0)
    }

    public fun grant_expires_ms(arg0: &ServiceGrant) : u64 {
        arg0.expires_ms
    }

    public fun grant_granted_ms(arg0: &ServiceGrant) : u64 {
        arg0.granted_ms
    }

    public fun grant_node(arg0: &ServiceGrant) : u64 {
        arg0.node
    }

    public fun has_decrypt_delegation(arg0: &ReefGroup) : bool {
        0x1::option::is_some<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)
    }

    public fun is_admin(arg0: &ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: address) : bool {
        is_linked(arg0, arg1, arg2) && 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::can_admin(arg1, arg2, arg3)
    }

    public fun is_linked(arg0: &ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry) : bool {
        if (arg0.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg1))) {
            if (arg0.role_registry_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry>(arg2))) {
                0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::registry_is_linked(arg1, arg2)
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_member(arg0: &ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: address) : bool {
        is_linked(arg0, arg1, arg2) && 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::can_read(arg1, arg2, arg3)
    }

    public fun is_service(arg0: &ReefGroup, arg1: address, arg2: &0x2::clock::Clock) : bool {
        let v0 = ServiceGrantKey{enclave: arg1};
        0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0) && 0x2::clock::timestamp_ms(arg2) < 0x2::dynamic_field::borrow<ServiceGrantKey, ServiceGrant>(&arg0.id, v0).expires_ms
    }

    public fun is_writer(arg0: &ReefGroup, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg3: address) : bool {
        is_linked(arg0, arg1, arg2) && 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::can_write(arg1, arg2, arg3)
    }

    public fun link_database(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap, arg5: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        let v0 = assert_owner(arg1, arg5, arg6, arg7);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.database_id) && 0x1::option::is_none<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg1.decrypt_delegation), 5);
        assert_linkable(arg2, arg3, &arg4, v0);
        arg1.database_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2));
        arg1.role_registry_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry>(arg3));
        0x1::option::fill<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&mut arg1.decrypt_delegation, arg4);
        let v1 = DatabaseLinked{
            group_id         : 0x2::object::id<ReefGroup>(arg1),
            database_id      : 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2),
            role_registry_id : 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry>(arg3),
            delegation_id    : 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegation_get_id(&arg4),
            by               : v0,
        };
        0x2::event::emit_authenticated<DatabaseLinked>(v1);
    }

    public fun min_version(arg0: &ReefGroup) : u64 {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::min_value(&arg0.version)
    }

    fun move_owner(arg0: &mut ReefGroup, arg1: address) {
        assert!(arg1 != @0x0 && arg1 != arg0.owner, 15);
        arg0.owner = arg1;
        arg0.owner_epoch = arg0.owner_epoch + 1;
        let v0 = GroupOwnerTransferred{
            group_id    : 0x2::object::id<ReefGroup>(arg0),
            from        : arg0.owner,
            to          : arg1,
            owner_epoch : arg0.owner_epoch,
        };
        0x2::event::emit_authenticated<GroupOwnerTransferred>(v0);
    }

    public fun owner(arg0: &ReefGroup) : address {
        arg0.owner
    }

    public fun owner_epoch(arg0: &ReefGroup) : u64 {
        arg0.owner_epoch
    }

    public fun pinned_version(arg0: &ReefGroup) : 0x1::option::Option<u64> {
        arg0.pinned_version
    }

    public fun policy_admits(arg0: &ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : bool {
        if (!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_trusted(arg1, arg2, arg3)) {
            return false
        };
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key(arg1, arg2);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::key_node(&v0);
        let v2 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg1, v1);
        if (0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v2) != 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_compute()) {
            return false
        };
        let v3 = &arg0.compute_policy;
        let v4 = v3.mode == 1 && 0x1::vector::contains<u64>(&v3.nodes, &v1);
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::is_attested(arg1, arg2) && (v4 || v3.mode == 2) || v4 && v3.allow_dev
    }

    public fun policy_allow_dev(arg0: &ComputePolicy) : bool {
        arg0.allow_dev
    }

    public fun policy_mode(arg0: &ComputePolicy) : u8 {
        arg0.mode
    }

    public fun policy_nodes(arg0: &ComputePolicy) : &vector<u64> {
        &arg0.nodes
    }

    public fun policy_ttl_ms(arg0: &ComputePolicy) : u64 {
        arg0.ttl_ms
    }

    fun put_grant(arg0: &mut ReefGroup, arg1: address, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = ServiceGrantKey{enclave: arg1};
        let v1 = ServiceGrant{
            node       : arg2,
            granted_ms : arg3,
            expires_ms : arg4,
        };
        if (0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow_mut<ServiceGrantKey, ServiceGrant>(&mut arg0.id, v0) = v1;
        } else {
            0x2::dynamic_field::add<ServiceGrantKey, ServiceGrant>(&mut arg0.id, v0, v1);
        };
        let v2 = ServiceAccessClaimed{
            group_id   : 0x2::object::id<ReefGroup>(arg0),
            enclave    : arg1,
            node       : arg2,
            expires_ms : arg4,
        };
        0x2::event::emit<ServiceAccessClaimed>(v2);
    }

    fun put_policy(arg0: &mut ReefGroup, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg2: u8, arg3: vector<u64>, arg4: bool, arg5: u64, arg6: address) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.version);
        let v0 = if (arg2 == 0) {
            true
        } else if (arg2 == 1) {
            true
        } else {
            arg2 == 2
        };
        assert!(v0, 8);
        assert!(0x1::vector::length<u64>(&arg3) <= 32, 8);
        let v1 = &arg3;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(v1)) {
            let v3 = 0x1::vector::borrow<u64>(v1, v2);
            assert!(*v3 < 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_count(arg1), 9);
            let v4 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node(arg1, *v3);
            assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::node_kind(&v4) == 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::kind_compute(), 10);
            v2 = v2 + 1;
        };
        let v5 = if (arg5 == 0) {
            3600000
        } else {
            arg5
        };
        assert!(v5 >= 60000 && v5 <= 86400000, 8);
        let v6 = ComputePolicy{
            mode      : arg2,
            nodes     : arg3,
            allow_dev : arg4,
            ttl_ms    : v5,
        };
        arg0.compute_policy = v6;
        let v7 = ComputePolicySet{
            group_id  : 0x2::object::id<ReefGroup>(arg0),
            mode      : arg2,
            nodes     : arg3,
            allow_dev : arg4,
            ttl_ms    : v5,
            by        : arg6,
        };
        0x2::event::emit_authenticated<ComputePolicySet>(v7);
    }

    public fun replace_delegation(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap, arg5: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        assert!(arg1.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2)) && is_linked(arg1, arg2, arg3), 3);
        assert!(0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegation_get_database_id(&arg4) == 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg2), 3);
        if (0x1::option::is_some<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg1.decrypt_delegation)) {
            0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::destroy_decrypt_delegation(0x1::option::extract<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&mut arg1.decrypt_delegation));
        };
        0x1::option::fill<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&mut arg1.decrypt_delegation, arg4);
        let v0 = DelegationReplaced{
            group_id      : 0x2::object::id<ReefGroup>(arg1),
            delegation_id : 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegation_get_id(&arg4),
            by            : assert_admin(arg1, arg2, arg3, arg5, arg6, arg7),
        };
        0x2::event::emit_authenticated<DelegationReplaced>(v0);
    }

    public fun revoke_service_access_stateless(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: address, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.database_id), 5);
        let v0 = assert_owner(arg1, arg3, arg4, arg5);
        drop_grant(arg1, arg2, v0);
    }

    public fun revoke_service_access_with_db(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &mut ReefGroup, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg5: address, arg6: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        let v0 = assert_admin(arg2, arg3, arg4, arg6, arg7, arg8);
        if (0x1::option::is_some<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation)) {
            0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::revoke_delegation_principal_caps(arg0, arg3, 0x1::option::borrow<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), arg5, arg7);
        };
        drop_grant(arg2, arg5, v0);
    }

    public fun role_registry_id(arg0: &ReefGroup) : 0x1::option::Option<0x2::object::ID> {
        arg0.role_registry_id
    }

    public fun service_grant(arg0: &ReefGroup, arg1: address) : 0x1::option::Option<ServiceGrant> {
        let v0 = ServiceGrantKey{enclave: arg1};
        if (0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0)) {
            0x1::option::some<ServiceGrant>(*0x2::dynamic_field::borrow<ServiceGrantKey, ServiceGrant>(&arg0.id, v0))
        } else {
            0x1::option::none<ServiceGrant>()
        }
    }

    public fun set_compute_policy(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg3: u8, arg4: vector<u64>, arg5: bool, arg6: u64, arg7: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = assert_owner(arg1, arg7, arg8, arg9);
        put_policy(arg1, arg2, arg3, arg4, arg5, arg6, v0);
    }

    public fun set_compute_policy_with_db(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg3: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::roles::RoleRegistry, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::enclave::Enclaves, arg5: u8, arg6: vector<u64>, arg7: bool, arg8: u64, arg9: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = assert_admin(arg1, arg2, arg3, arg9, arg10, arg11);
        put_policy(arg1, arg4, arg5, arg6, arg7, arg8, v0);
    }

    public fun set_pinned_version(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: 0x1::option::Option<u64>, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        arg1.pinned_version = arg2;
        let v0 = PinnedVersionSet{
            group_id : 0x2::object::id<ReefGroup>(arg1),
            version  : arg2,
            by       : assert_owner(arg1, arg3, arg4, arg5),
        };
        0x2::event::emit_authenticated<PinnedVersionSet>(v0);
    }

    public fun transfer_owner(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: address, arg3: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        assert!(0x2::tx_context::sender(arg3) == arg1.owner, 1);
        move_owner(arg1, arg2);
    }

    public fun transfer_owner_with_passkey(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: address, arg4: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::verify_action_for<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::ComputeWitness>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::w(), arg1, arg4, 32, transfer_payload(0x2::object::id<ReefGroup>(arg2), arg3), arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12) == arg2.owner, 1);
        move_owner(arg2, arg3);
    }

    public fun transfer_payload(arg0: 0x2::object::ID, arg1: address) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg1));
        v0
    }

    public(friend) fun uid(arg0: &ReefGroup) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut ReefGroup) : &mut 0x2::object::UID {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.version);
        &mut arg0.id
    }

    // decompiled from Move bytecode v7
}

