module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::space {
    struct SpaceIndex has key {
        id: 0x2::object::UID,
        spaces: 0x2::table::Table<address, 0x2::object::ID>,
        version: 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::Min,
    }

    struct Space has key {
        id: 0x2::object::UID,
        account: address,
        database_id: 0x2::object::ID,
        db_cap: 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::DatabaseOwnerCap,
        created_ms: u64,
        version: 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::Min,
    }

    struct Writer has drop {
        dummy_field: bool,
    }

    struct SpaceCreated has copy, drop {
        space_id: 0x2::object::ID,
        account: address,
        database_id: 0x2::object::ID,
    }

    struct SpaceLocked has copy, drop {
        space_id: 0x2::object::ID,
        account: address,
        key_epoch: u64,
    }

    public fun account(arg0: &Space) : address {
        arg0.account
    }

    fun assert_mine(arg0: &Space, arg1: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.version);
        assert!(arg0.database_id == 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg1), 4);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg2, arg3, arg4) == arg0.account, 3);
    }

    public fun conversations_table() : 0x1::string::String {
        0x1::string::utf8(b"sys_conversations")
    }

    public(friend) entry fun create(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &mut SpaceIndex, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg1.version);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg2, arg3, arg4);
        assert!(!0x2::table::contains<address, 0x2::object::ID>(&arg1.spaces, v0), 2);
        let (v1, v2) = 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::create(0x1::string::utf8(b"space"), 0x1::string::utf8(b"reef space"), b"", 256, arg3, arg4);
        let v3 = v2;
        let v4 = v1;
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::transfer_database_ownership(arg0, &mut v4, &v3, v0, arg3);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::set_table_owner(arg0, &mut v4, &v3, 0x1::string::utf8(b"sys_conversations"), 0x1::type_name::into_string(0x1::type_name::with_original_ids<Writer>()), arg3);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::set_table_owner(arg0, &mut v4, &v3, 0x1::string::utf8(b"~seal"), 0x1::ascii::string(b"0000000000000000000000000000000000000000000000000000000000000000::morphing::Retired"), arg3);
        let v5 = Space{
            id          : 0x2::object::new(arg4),
            account     : v0,
            database_id : 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(&v4),
            db_cap      : v3,
            created_ms  : 0x2::clock::timestamp_ms(arg3),
            version     : 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::new_min(),
        };
        let v6 = 0x2::object::id<Space>(&v5);
        0x2::table::add<address, 0x2::object::ID>(&mut arg1.spaces, v0, v6);
        let v7 = SpaceCreated{
            space_id    : v6,
            account     : v0,
            database_id : v5.database_id,
        };
        0x2::event::emit<SpaceCreated>(v7);
        0x2::transfer::public_share_object<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(v4);
        0x2::transfer::share_object<Space>(v5);
    }

    public fun created_ms(arg0: &Space) : u64 {
        arg0.created_ms
    }

    public fun database_id(arg0: &Space) : 0x2::object::ID {
        arg0.database_id
    }

    public(friend) entry fun flush_delta(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &Space, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: 0x1::string::String, arg5: u64, arg6: vector<u8>, arg7: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_mine(arg2, arg3, arg7, arg8, arg9);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::flush_delta(arg0, arg3, &arg2.db_cap, arg4, arg5, arg6, arg8, arg9);
    }

    public(friend) entry fun flush_snapshot(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &Space, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: 0x1::string::String, arg5: u64, arg6: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_mine(arg2, arg3, arg6, arg7, arg8);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::flush_snapshot(arg0, arg3, &arg2.db_cap, arg4, arg5, arg7, arg8);
    }

    public fun has_space(arg0: &SpaceIndex, arg1: address) : bool {
        0x2::table::contains<address, 0x2::object::ID>(&arg0.spaces, arg1)
    }

    public fun index_min_version(arg0: &SpaceIndex) : u64 {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::min_value(&arg0.version)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = SpaceIndex{
            id      : 0x2::object::new(arg0),
            spaces  : 0x2::table::new<address, 0x2::object::ID>(arg0),
            version : 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::new_min(),
        };
        0x2::transfer::share_object<SpaceIndex>(v0);
    }

    public(friend) entry fun issue_session_cap(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &Space, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg2.version);
        assert!(arg2.database_id == 0x2::object::id<0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database>(arg3), 4);
        let v0 = 0x2::tx_context::sender(arg6);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_live(arg4, v0, arg5), 5);
        assert!(0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::account_of(arg4, v0, arg5) == arg2.account, 3);
        let v1 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::grant_of(arg4, v0);
        let v2 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v2, 0x1::string::utf8(b"~seal"));
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::delegate_session_cap_as_owner(arg0, arg3, &arg2.db_cap, arg2.account, v0, v2, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::grant_expires_ms(&v1) - 0x2::clock::timestamp_ms(arg5), arg5, arg6);
    }

    public(friend) entry fun lock_out(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &Space, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_mine(arg2, arg3, arg4, arg5, arg6);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::revoke_principal_caps(arg0, arg3, &arg2.db_cap, arg2.account, arg5);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::rotate_key_epoch(arg0, arg3, &arg2.db_cap, arg5, arg6);
        let v0 = SpaceLocked{
            space_id  : 0x2::object::id<Space>(arg2),
            account   : arg2.account,
            key_epoch : 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::get_key_epoch(arg3),
        };
        0x2::event::emit_authenticated<SpaceLocked>(v0);
    }

    public fun max_rows() : u64 {
        64
    }

    public fun raise_index_min(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut SpaceIndex, arg2: u64) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::raise_min(0x2::object::id<SpaceIndex>(arg1), &mut arg1.version, arg2);
    }

    public fun raise_space_min(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut Space, arg2: u64) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::raise_min(0x2::object::id<Space>(arg1), &mut arg1.version, arg2);
    }

    public(friend) entry fun rollup_deltas(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &Space, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: u64, arg5: u64, arg6: 0x1::string::String, arg7: vector<u8>, arg8: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_mine(arg2, arg3, arg8, arg9, arg10);
        0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::rollup_deltas(arg0, arg3, &arg2.db_cap, arg4, arg5, arg6, arg7, arg9, arg10);
    }

    public fun space_id(arg0: &SpaceIndex, arg1: address) : 0x2::object::ID {
        *0x2::table::borrow<address, 0x2::object::ID>(&arg0.spaces, arg1)
    }

    public fun space_min_version(arg0: &Space) : u64 {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::min_value(&arg0.version)
    }

    public(friend) entry fun write(arg0: &0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::gate::AbyssConfig, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &Space, arg3: &mut 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::Database, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: vector<u8>, arg6: vector<vector<u8>>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        assert_mine(arg2, arg3, arg4, arg7, arg8);
        assert!(0x1::vector::length<u8>(&arg5) == 0x1::vector::length<vector<u8>>(&arg6), 6);
        assert!(0x1::vector::length<vector<u8>>(&arg6) <= 64, 7);
        let v0 = &arg5;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<u8>(v0)) {
            let v3 = 0x1::vector::borrow<u8>(v0, v1);
            let v4 = *v3 >= 1 && *v3 <= 3;
            if (!v4) {
                v2 = false;
                /* label 16 */
                assert!(v2, 8);
                if (0x1::vector::is_empty<vector<u8>>(&arg6)) {
                    return
                };
                let v5 = 0x1::vector::length<vector<u8>>(&arg6);
                let v6 = 0x1::vector::empty<0x1::string::String>();
                let v7 = 0;
                while (v7 < v5) {
                    0x1::vector::push_back<0x1::string::String>(&mut v6, 0x1::string::utf8(b"sys_conversations"));
                    v7 = v7 + 1;
                };
                let v8 = 0x1::vector::empty<0x1::string::String>();
                let v9 = 0;
                while (v9 < v5) {
                    0x1::vector::push_back<0x1::string::String>(&mut v8, 0x1::string::utf8(b"policy_owner"));
                    v9 = v9 + 1;
                };
                let v10 = Writer{dummy_field: false};
                let (_, _) = 0x7ec93fd4cfa21de588cab7782ec623f6e3fbd7b7857b2ce4405713e691c8eecd::database::append_batch_as<Writer>(arg0, arg3, v10, arg6, v8, v6, arg5, arg7, arg8);
                return
            };
            v1 = v1 + 1;
        };
        v2 = true;
        /* goto 16 */
    }

    // decompiled from Move bytecode v7
}

