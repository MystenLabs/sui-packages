module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group_sync {
    struct GroupSynced has copy, drop {
        group_id: 0x2::object::ID,
        app_version: u64,
        changed_tables: u64,
        remaining: u64,
    }

    struct TableSeeded has copy, drop {
        group_id: 0x2::object::ID,
        table: 0x1::string::String,
    }

    struct BundleToggled has copy, drop {
        group_id: 0x2::object::ID,
        slug: 0x1::string::String,
        enabled: bool,
        by: address,
    }

    fun apply_sync(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0x2::clock::Clock) {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::retired_owner();
        let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::removed_owner();
        let v2 = 0;
        let v3 = 0;
        let v4 = 0x1::vector::empty<0x1::string::String>();
        let v5 = 0x1::vector::empty<0x1::ascii::String>();
        let v6 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_slugs(arg2);
        let v7 = 0;
        while (v7 < 0x1::vector::length<0x1::string::String>(v6)) {
            let v8 = 0x1::vector::borrow<0x1::string::String>(v6, v7);
            let v9 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::borrow_bundle(arg2, *v8);
            let v10 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_contract(v9);
            let v11 = if (0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_bundle_disabled(arg1, v8) || 0x1::option::is_none<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::AppContract>(v10)) {
                v0
            } else {
                *0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::contract_witness(0x1::option::borrow<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::AppContract>(v10))
            };
            let v12 = v11;
            let v13 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_tables(v9);
            let v14 = 0;
            while (v14 < 0x1::vector::length<0x1::string::String>(v13)) {
                let v15 = 0x1::vector::borrow<0x1::string::String>(v13, v14);
                let v16 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::table_owner(arg3, v15);
                let v17 = &v16;
                if (0x1::option::is_some<0x1::ascii::String>(v17) && 0x1::option::borrow<0x1::ascii::String>(v17) != &v1) {
                    v2 = v2 + 1;
                };
                let v18 = &v16;
                let v19 = if (0x1::option::is_some<0x1::ascii::String>(v18)) {
                    let v20 = 0x1::option::borrow<0x1::ascii::String>(v18);
                    v20 == &v12 || v20 == &v0 && 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_seeded(arg1, v15)
                } else {
                    false
                };
                if (!v19) {
                    v3 = v3 + 1;
                    if (0x1::vector::length<0x1::string::String>(&v4) < 5) {
                        0x1::vector::push_back<0x1::string::String>(&mut v4, *v15);
                        0x1::vector::push_back<0x1::ascii::String>(&mut v5, v12);
                    };
                };
                v14 = v14 + 1;
            };
            v7 = v7 + 1;
        };
        let v21 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::table_names(arg1);
        let v22 = 0x1::vector::length<0x1::string::String>(&v21) - v2;
        let v23 = if (v22 > 0) {
            let v24 = 0x1::u64::min(v22, 5);
            retire_undeclared(arg0, arg1, arg2, arg3, v24, arg4);
            v24
        } else {
            0x1::vector::reverse<0x1::ascii::String>(&mut v5);
            assert!(0x1::vector::length<0x1::string::String>(&v4) == 0x1::vector::length<0x1::ascii::String>(&v5), 13906834797113638911);
            0x1::vector::reverse<0x1::string::String>(&mut v4);
            let v25 = 0;
            while (v25 < 0x1::vector::length<0x1::string::String>(&v4)) {
                bind_table(arg0, arg1, arg3, 0x1::vector::pop_back<0x1::string::String>(&mut v4), 0x1::vector::pop_back<0x1::ascii::String>(&mut v5), arg4);
                v25 = v25 + 1;
            };
            0x1::vector::destroy_empty<0x1::string::String>(v4);
            0x1::vector::destroy_empty<0x1::ascii::String>(v5);
            0x1::vector::length<0x1::string::String>(&v4)
        };
        let v26 = v22 + v3 - v23;
        let v27 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::version(arg2);
        if (v26 == 0) {
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::set_sync_state(arg1, v27, true);
        } else if (0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::synced_revision(arg1) == v27) {
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::set_sync_state(arg1, 0, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::first_synced(arg1));
        };
        let v28 = GroupSynced{
            group_id       : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            app_version    : v27,
            changed_tables : v23,
            remaining      : v26,
        };
        0x2::event::emit_authenticated<GroupSynced>(v28);
    }

    fun bind_table(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: 0x1::string::String, arg4: 0x1::ascii::String, arg5: &0x2::clock::Clock) {
        let v0 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::table_owner(arg2, &arg3);
        let v1 = arg4;
        let v2 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_mut(arg1);
        let v3 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_seeded_mut(v2);
        if (0x2::table::contains<0x1::string::String, bool>(v3, arg3)) {
            v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::retired_owner();
        } else if (0x1::option::is_none<0x1::ascii::String>(&v0) && 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_table_seq(arg2, &arg3) > 0) {
            0x2::table::add<0x1::string::String, bool>(v3, arg3, true);
            let v4 = TableSeeded{
                group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
                table    : arg3,
            };
            0x2::event::emit_authenticated<TableSeeded>(v4);
            v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::retired_owner();
        };
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::set_table_owner(arg0, arg2, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(v2), arg3, v1, arg5);
        if (0x1::option::is_none<0x1::ascii::String>(&v0) || v0 == 0x1::option::some<0x1::ascii::String>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::removed_owner())) {
            0x1::vector::push_back<0x1::string::String>(table_names_mut(arg1), arg3);
        };
    }

    fun retire_bundle(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &vector<0x1::string::String>, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0x2::clock::Clock) {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::retired_owner();
        let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::removed_owner();
        let v2 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg1));
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x1::string::String>(arg2)) {
            let v4 = 0x1::vector::borrow<0x1::string::String>(arg2, v3);
            let v5 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::table_owner(arg3, v4);
            let v6 = &v5;
            let v7 = if (0x1::option::is_some<0x1::ascii::String>(v6)) {
                let v8 = 0x1::option::borrow<0x1::ascii::String>(v6);
                v8 != &v0 && v8 != &v1
            } else {
                false
            };
            if (v7) {
                0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::set_table_owner(arg0, arg3, v2, *v4, v0, arg4);
            };
            v3 = v3 + 1;
        };
    }

    fun retire_undeclared(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: u64, arg5: &0x2::clock::Clock) {
        let v0 = 0x1::vector::empty<0x1::string::String>();
        let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_slugs(arg2);
        let v2 = 0;
        while (v2 < 0x1::vector::length<0x1::string::String>(v1)) {
            0x1::vector::append<0x1::string::String>(&mut v0, *0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_tables(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::borrow_bundle(arg2, *0x1::vector::borrow<0x1::string::String>(v1, v2))));
            v2 = v2 + 1;
        };
        0x1::vector::reverse<0x1::string::String>(&mut v0);
        let v3 = 0x1::vector::empty<0x1::string::String>();
        let v4 = table_names_mut(arg1);
        let v5 = 0;
        while (0x1::vector::length<0x1::string::String>(&v3) < arg4) {
            let v6 = 0x1::vector::length<0x1::string::String>(&v0);
            while (v6 > 0 && 0x1::vector::borrow<0x1::string::String>(&v0, v6 - 1) != 0x1::vector::borrow<0x1::string::String>(v4, v5)) {
                v6 = v6 - 1;
            };
            if (v6 == 0) {
                0x1::vector::push_back<0x1::string::String>(&mut v3, 0x1::vector::remove<0x1::string::String>(v4, v5));
                continue
            };
            0x1::vector::swap_remove<0x1::string::String>(&mut v0, v6 - 1);
            v5 = v5 + 1;
        };
        let v7 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg1));
        0x1::vector::reverse<0x1::string::String>(&mut v3);
        let v8 = 0;
        while (v8 < 0x1::vector::length<0x1::string::String>(&v3)) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::set_table_owner(arg0, arg3, v7, 0x1::vector::pop_back<0x1::string::String>(&mut v3), 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::removed_owner(), arg5);
            v8 = v8 + 1;
        };
        0x1::vector::destroy_empty<0x1::string::String>(v3);
    }

    public fun set_bundle_enabled(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: 0x1::string::String, arg7: bool, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg2, arg4, arg5), 4);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg8, arg9, arg10);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg4, arg5, v0), 1);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_id(arg2) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg3)), 2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::has_bundle(arg3, arg6), 5);
        if (arg7) {
            let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::disabled_bundles_mut(arg2);
            if (0x2::vec_set::contains<0x1::string::String>(v1, &arg6)) {
                0x2::vec_set::remove<0x1::string::String>(v1, &arg6);
            };
            apply_sync(arg0, arg2, arg3, arg4, arg9);
        } else {
            let v2 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::disabled_bundles_mut(arg2);
            if (!0x2::vec_set::contains<0x1::string::String>(v2, &arg6)) {
                0x2::vec_set::insert<0x1::string::String>(v2, arg6);
            };
            retire_bundle(arg0, arg2, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::bundle_tables(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::borrow_bundle(arg3, arg6)), arg4, arg9);
        };
        let v3 = BundleToggled{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            slug     : arg6,
            enabled  : arg7,
            by       : v0,
        };
        0x2::event::emit_authenticated<BundleToggled>(v3);
    }

    public fun sync(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_id(arg2) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg3)), 2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::database_id(arg2) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg4)), 3);
        apply_sync(arg0, arg2, arg3, arg4, arg5);
    }

    public fun sync_batch() : u64 {
        5
    }

    fun table_names_mut(arg0: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup) : &mut vector<0x1::string::String> {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid_mut(arg0);
        let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::table_names_key();
        if (!0x2::dynamic_field::exists<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::TableNamesKey>(v0, v1)) {
            0x2::dynamic_field::add<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::TableNamesKey, vector<0x1::string::String>>(v0, v1, 0x1::vector::empty<0x1::string::String>());
        };
        0x2::dynamic_field::borrow_mut<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::TableNamesKey, vector<0x1::string::String>>(v0, v1)
    }

    // decompiled from Move bytecode v7
}

