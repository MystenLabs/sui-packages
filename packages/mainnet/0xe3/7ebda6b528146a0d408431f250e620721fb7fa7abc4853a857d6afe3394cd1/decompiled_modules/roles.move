module 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles {
    struct Role has copy, drop, store {
        name: 0x1::string::String,
        display_name: 0x1::string::String,
        description: 0x1::string::String,
        permissions: vector<0x1::string::String>,
        is_system: bool,
    }

    struct RoleAssignment has copy, drop, store {
        roles: vector<0x1::string::String>,
        updated_at: u64,
        assigned_by: address,
    }

    struct RoleRegistry has store, key {
        id: 0x2::object::UID,
        database_id: 0x1::option::Option<0x2::object::ID>,
        app_id: 0x1::option::Option<address>,
        roles: vector<Role>,
        assignments: 0x2::table::Table<address, RoleAssignment>,
        admins: vector<address>,
        owner: address,
        created_at: u64,
        updated_at: u64,
    }

    struct RoleRegistryCap has store, key {
        id: 0x2::object::UID,
        registry_id: 0x2::object::ID,
    }

    struct RoleRegistryCreated has copy, drop {
        registry_id: 0x2::object::ID,
        owner: address,
    }

    struct RoleDefined has copy, drop {
        registry_id: 0x2::object::ID,
        role_name: 0x1::string::String,
        permissions_count: u64,
    }

    struct RoleRemoved has copy, drop {
        registry_id: 0x2::object::ID,
        role_name: 0x1::string::String,
    }

    struct RolesAssigned has copy, drop {
        registry_id: 0x2::object::ID,
        target: address,
        roles: vector<0x1::string::String>,
        assigned_by: address,
    }

    struct RolesRevoked has copy, drop {
        registry_id: 0x2::object::ID,
        target: address,
        roles: vector<0x1::string::String>,
        revoked_by: address,
    }

    struct AdminAdded has copy, drop {
        registry_id: 0x2::object::ID,
        admin: address,
        added_by: address,
    }

    struct AdminRemoved has copy, drop {
        registry_id: 0x2::object::ID,
        admin: address,
        removed_by: address,
    }

    public entry fun add_admin(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        if (!0x1::vector::contains<address>(&arg1.admins, &arg3)) {
            0x1::vector::push_back<address>(&mut arg1.admins, arg3);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v0 = AdminAdded{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            admin       : arg3,
            added_by    : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<AdminAdded>(v0);
    }

    public entry fun add_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: vector<0x1::string::String>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0;
        let v1 = 0x1::vector::length<0x1::string::String>(&arg4);
        while (v0 < v1) {
            assert!(role_exists(arg1, 0x1::vector::borrow<0x1::string::String>(&arg4, v0)), 2);
            v0 = v0 + 1;
        };
        let v2 = 0x2::tx_context::sender(arg6);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        if (0x2::table::contains<address, RoleAssignment>(&arg1.assignments, arg3)) {
            let v4 = 0x2::table::borrow_mut<address, RoleAssignment>(&mut arg1.assignments, arg3);
            let v5 = 0;
            while (v5 < v1) {
                let v6 = 0x1::vector::borrow<0x1::string::String>(&arg4, v5);
                if (!0x1::vector::contains<0x1::string::String>(&v4.roles, v6)) {
                    0x1::vector::push_back<0x1::string::String>(&mut v4.roles, *v6);
                };
                v5 = v5 + 1;
            };
            v4.updated_at = v3;
            v4.assigned_by = v2;
        } else {
            let v7 = RoleAssignment{
                roles       : arg4,
                updated_at  : v3,
                assigned_by : v2,
            };
            0x2::table::add<address, RoleAssignment>(&mut arg1.assignments, arg3, v7);
        };
        arg1.updated_at = v3;
        let v8 = RolesAssigned{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            target      : arg3,
            roles       : arg4,
            assigned_by : v2,
        };
        0x2::event::emit_authenticated<RolesAssigned>(v8);
    }

    public entry fun assign_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: vector<0x1::string::String>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x1::string::String>(&arg4)) {
            assert!(role_exists(arg1, 0x1::vector::borrow<0x1::string::String>(&arg4, v0)), 2);
            v0 = v0 + 1;
        };
        let v1 = 0x2::tx_context::sender(arg6);
        let v2 = 0x2::clock::timestamp_ms(arg5);
        if (0x2::table::contains<address, RoleAssignment>(&arg1.assignments, arg3)) {
            let v3 = 0x2::table::borrow_mut<address, RoleAssignment>(&mut arg1.assignments, arg3);
            v3.roles = arg4;
            v3.updated_at = v2;
            v3.assigned_by = v1;
        } else {
            let v4 = RoleAssignment{
                roles       : arg4,
                updated_at  : v2,
                assigned_by : v1,
            };
            0x2::table::add<address, RoleAssignment>(&mut arg1.assignments, arg3, v4);
        };
        arg1.updated_at = v2;
        let v5 = RolesAssigned{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            target      : arg3,
            roles       : arg4,
            assigned_by : v1,
        };
        0x2::event::emit_authenticated<RolesAssigned>(v5);
    }

    public fun create(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) : (RoleRegistry, RoleRegistryCap) {
        let v0 = 0x2::tx_context::sender(arg1);
        let v1 = 0x2::object::new(arg1);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = 0x1::vector::empty<Role>();
        let v4 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v4, 0x1::string::utf8(b"*"));
        let v5 = Role{
            name         : 0x1::string::utf8(b"admin"),
            display_name : 0x1::string::utf8(b"Administrator"),
            description  : 0x1::string::utf8(b"Full access to all resources"),
            permissions  : v4,
            is_system    : true,
        };
        0x1::vector::push_back<Role>(&mut v3, v5);
        let v6 = 0x1::vector::empty<0x1::string::String>();
        let v7 = &mut v6;
        0x1::vector::push_back<0x1::string::String>(v7, 0x1::string::utf8(b"read:*"));
        0x1::vector::push_back<0x1::string::String>(v7, 0x1::string::utf8(b"write:*"));
        let v8 = Role{
            name         : 0x1::string::utf8(b"member"),
            display_name : 0x1::string::utf8(b"Member"),
            description  : 0x1::string::utf8(b"Standard read/write access"),
            permissions  : v6,
            is_system    : true,
        };
        0x1::vector::push_back<Role>(&mut v3, v8);
        let v9 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v9, 0x1::string::utf8(b"read:*"));
        let v10 = Role{
            name         : 0x1::string::utf8(b"viewer"),
            display_name : 0x1::string::utf8(b"Viewer"),
            description  : 0x1::string::utf8(b"Read-only access"),
            permissions  : v9,
            is_system    : true,
        };
        0x1::vector::push_back<Role>(&mut v3, v10);
        let v11 = 0x1::vector::empty<address>();
        0x1::vector::push_back<address>(&mut v11, v0);
        let v12 = RoleRegistry{
            id          : v1,
            database_id : 0x1::option::none<0x2::object::ID>(),
            app_id      : 0x1::option::none<address>(),
            roles       : v3,
            assignments : 0x2::table::new<address, RoleAssignment>(arg1),
            admins      : v11,
            owner       : v0,
            created_at  : 0x2::clock::timestamp_ms(arg0),
            updated_at  : 0x2::clock::timestamp_ms(arg0),
        };
        let v13 = RoleRegistryCap{
            id          : 0x2::object::new(arg1),
            registry_id : v2,
        };
        let v14 = RoleRegistryCreated{
            registry_id : v2,
            owner       : v0,
        };
        0x2::event::emit<RoleRegistryCreated>(v14);
        (v12, v13)
    }

    public entry fun create_for_app(arg0: address, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = create(arg1, arg2);
        let v2 = v0;
        v2.app_id = 0x1::option::some<address>(arg0);
        0x2::transfer::share_object<RoleRegistry>(v2);
        0x2::transfer::transfer<RoleRegistryCap>(v1, 0x2::tx_context::sender(arg2));
    }

    public entry fun create_for_database(arg0: 0x2::object::ID, arg1: &0x2::clock::Clock, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = create(arg1, arg2);
        let v2 = v0;
        v2.database_id = 0x1::option::some<0x2::object::ID>(arg0);
        0x2::transfer::share_object<RoleRegistry>(v2);
        0x2::transfer::transfer<RoleRegistryCap>(v1, 0x2::tx_context::sender(arg2));
    }

    public entry fun create_shared(arg0: &0x2::clock::Clock, arg1: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = create(arg0, arg1);
        0x2::transfer::share_object<RoleRegistry>(v0);
        0x2::transfer::transfer<RoleRegistryCap>(v1, 0x2::tx_context::sender(arg1));
    }

    public entry fun define_role(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<0x1::string::String>, arg7: &0x2::clock::Clock) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0;
        while (v0 < 0x1::vector::length<Role>(&arg1.roles)) {
            assert!(0x1::vector::borrow<Role>(&arg1.roles, v0).name != arg3, 3);
            v0 = v0 + 1;
        };
        let v1 = Role{
            name         : arg3,
            display_name : arg4,
            description  : arg5,
            permissions  : arg6,
            is_system    : false,
        };
        0x1::vector::push_back<Role>(&mut arg1.roles, v1);
        arg1.updated_at = 0x2::clock::timestamp_ms(arg7);
        let v2 = RoleDefined{
            registry_id       : 0x2::object::uid_to_inner(&arg1.id),
            role_name         : arg3,
            permissions_count : 0x1::vector::length<0x1::string::String>(&arg6),
        };
        0x2::event::emit_authenticated<RoleDefined>(v2);
    }

    public fun get_admins(arg0: &RoleRegistry) : &vector<address> {
        &arg0.admins
    }

    public fun get_all_roles(arg0: &RoleRegistry) : &vector<Role> {
        &arg0.roles
    }

    public fun get_app_id(arg0: &RoleRegistry) : &0x1::option::Option<address> {
        &arg0.app_id
    }

    public fun get_database_id(arg0: &RoleRegistry) : &0x1::option::Option<0x2::object::ID> {
        &arg0.database_id
    }

    public fun get_owner(arg0: &RoleRegistry) : address {
        arg0.owner
    }

    public fun get_role_permissions(arg0: &RoleRegistry, arg1: &0x1::string::String) : vector<0x1::string::String> {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Role>(&arg0.roles)) {
            let v1 = 0x1::vector::borrow<Role>(&arg0.roles, v0);
            if (&v1.name == arg1) {
                return v1.permissions
            };
            v0 = v0 + 1;
        };
        0x1::vector::empty<0x1::string::String>()
    }

    public fun get_roles(arg0: &RoleRegistry, arg1: address) : vector<0x1::string::String> {
        if (!0x2::table::contains<address, RoleAssignment>(&arg0.assignments, arg1)) {
            return 0x1::vector::empty<0x1::string::String>()
        };
        0x2::table::borrow<address, RoleAssignment>(&arg0.assignments, arg1).roles
    }

    public fun has_all_roles(arg0: &RoleRegistry, arg1: address, arg2: &vector<0x1::string::String>) : bool {
        if (!0x2::table::contains<address, RoleAssignment>(&arg0.assignments, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow<address, RoleAssignment>(&arg0.assignments, arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(arg2)) {
            if (!0x1::vector::contains<0x1::string::String>(&v0.roles, 0x1::vector::borrow<0x1::string::String>(arg2, v1))) {
                return false
            };
            v1 = v1 + 1;
        };
        true
    }

    public fun has_any_role(arg0: &RoleRegistry, arg1: address, arg2: &vector<0x1::string::String>) : bool {
        if (!0x2::table::contains<address, RoleAssignment>(&arg0.assignments, arg1)) {
            return false
        };
        let v0 = 0x2::table::borrow<address, RoleAssignment>(&arg0.assignments, arg1);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(arg2)) {
            if (0x1::vector::contains<0x1::string::String>(&v0.roles, 0x1::vector::borrow<0x1::string::String>(arg2, v1))) {
                return true
            };
            v1 = v1 + 1;
        };
        false
    }

    public fun has_role(arg0: &RoleRegistry, arg1: address, arg2: &0x1::string::String) : bool {
        if (!0x2::table::contains<address, RoleAssignment>(&arg0.assignments, arg1)) {
            return false
        };
        0x1::vector::contains<0x1::string::String>(&0x2::table::borrow<address, RoleAssignment>(&arg0.assignments, arg1).roles, arg2)
    }

    public fun is_admin(arg0: &RoleRegistry, arg1: address) : bool {
        0x1::vector::contains<address>(&arg0.admins, &arg1)
    }

    public entry fun remove_admin(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        assert!(arg3 != arg1.owner, 1);
        let v0 = 0;
        while (v0 < 0x1::vector::length<address>(&arg1.admins)) {
            if (0x1::vector::borrow<address>(&arg1.admins, v0) == &arg3) {
                0x1::vector::remove<address>(&mut arg1.admins, v0);
                break
            };
            v0 = v0 + 1;
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v1 = AdminRemoved{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            admin       : arg3,
            removed_by  : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<AdminRemoved>(v1);
    }

    public entry fun remove_role(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: 0x1::string::String, arg4: &0x2::clock::Clock) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0;
        let v1 = 0x1::option::none<u64>();
        while (v0 < 0x1::vector::length<Role>(&arg1.roles)) {
            let v2 = 0x1::vector::borrow<Role>(&arg1.roles, v0);
            if (v2.name == arg3) {
                assert!(!v2.is_system, 5);
                v1 = 0x1::option::some<u64>(v0);
                break
            };
            v0 = v0 + 1;
        };
        assert!(0x1::option::is_some<u64>(&v1), 2);
        0x1::vector::remove<Role>(&mut arg1.roles, *0x1::option::borrow<u64>(&v1));
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v3 = RoleRemoved{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            role_name   : arg3,
        };
        0x2::event::emit_authenticated<RoleRemoved>(v3);
    }

    public entry fun revoke_all_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        assert!(0x2::table::contains<address, RoleAssignment>(&arg1.assignments, arg3), 4);
        let v0 = 0x2::table::remove<address, RoleAssignment>(&mut arg1.assignments, arg3);
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v1 = RolesRevoked{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            target      : arg3,
            roles       : v0.roles,
            revoked_by  : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<RolesRevoked>(v1);
    }

    public entry fun revoke_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: vector<0x1::string::String>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        assert!(0x2::table::contains<address, RoleAssignment>(&arg1.assignments, arg3), 4);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        let v2 = 0x2::table::borrow_mut<address, RoleAssignment>(&mut arg1.assignments, arg3);
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x1::string::String>(&arg4)) {
            let v4 = 0x1::vector::borrow<0x1::string::String>(&arg4, v3);
            let v5 = 0;
            while (v5 < 0x1::vector::length<0x1::string::String>(&v2.roles)) {
                if (0x1::vector::borrow<0x1::string::String>(&v2.roles, v5) == v4) {
                    0x1::vector::remove<0x1::string::String>(&mut v2.roles, v5);
                    break
                };
                v5 = v5 + 1;
            };
            v3 = v3 + 1;
        };
        v2.updated_at = v1;
        v2.assigned_by = v0;
        arg1.updated_at = v1;
        let v6 = RolesRevoked{
            registry_id : 0x2::object::uid_to_inner(&arg1.id),
            target      : arg3,
            roles       : arg4,
            revoked_by  : v0,
        };
        0x2::event::emit_authenticated<RolesRevoked>(v6);
    }

    public fun role_exists(arg0: &RoleRegistry, arg1: &0x1::string::String) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Role>(&arg0.roles)) {
            if (&0x1::vector::borrow<Role>(&arg0.roles, v0).name == arg1) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun role_get_description(arg0: &Role) : &0x1::string::String {
        &arg0.description
    }

    public fun role_get_display_name(arg0: &Role) : &0x1::string::String {
        &arg0.display_name
    }

    public fun role_get_name(arg0: &Role) : &0x1::string::String {
        &arg0.name
    }

    public fun role_get_permissions(arg0: &Role) : &vector<0x1::string::String> {
        &arg0.permissions
    }

    public fun role_is_system(arg0: &Role) : bool {
        arg0.is_system
    }

    public(friend) fun set_database_id(arg0: &mut RoleRegistry, arg1: 0x2::object::ID) {
        arg0.database_id = 0x1::option::some<0x2::object::ID>(arg1);
    }

    public fun transfer_registry_ownership(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: address, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = arg1.owner;
        if (v0 == arg3) {
            return
        };
        let (v1, v2) = 0x1::vector::index_of<address>(&arg1.admins, &v0);
        if (v1) {
            0x1::vector::remove<address>(&mut arg1.admins, v2);
        };
        if (!0x1::vector::contains<address>(&arg1.admins, &arg3)) {
            0x1::vector::push_back<address>(&mut arg1.admins, arg3);
        };
        arg1.owner = arg3;
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v3 = 0x2::object::uid_to_inner(&arg1.id);
        let v4 = 0x2::tx_context::sender(arg5);
        let v5 = AdminRemoved{
            registry_id : v3,
            admin       : v0,
            removed_by  : v4,
        };
        0x2::event::emit_authenticated<AdminRemoved>(v5);
        let v6 = AdminAdded{
            registry_id : v3,
            admin       : arg3,
            added_by    : v4,
        };
        0x2::event::emit_authenticated<AdminAdded>(v6);
    }

    public entry fun update_role_permissions(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut RoleRegistry, arg2: &RoleRegistryCap, arg3: 0x1::string::String, arg4: vector<0x1::string::String>, arg5: &0x2::clock::Clock) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(arg2.registry_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0;
        let v1 = false;
        while (v0 < 0x1::vector::length<Role>(&arg1.roles)) {
            let v2 = 0x1::vector::borrow_mut<Role>(&mut arg1.roles, v0);
            if (v2.name == arg3) {
                v2.permissions = arg4;
                v1 = true;
                break
            };
            v0 = v0 + 1;
        };
        assert!(v1, 2);
        arg1.updated_at = 0x2::clock::timestamp_ms(arg5);
    }

    // decompiled from Move bytecode v7
}

