module 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::restore {
    struct RestorePointsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RestorePointRecord has copy, drop, store {
        id: 0x1::string::String,
        label: 0x1::string::String,
        reason: u8,
        target_seq: u64,
        target_digest: vector<u8>,
        schema_revision: u64,
        component_versions: vector<0x1::string::String>,
        created_by: address,
        created_at: u64,
    }

    struct RestoreCommitKey has copy, drop, store {
        seq: u64,
    }

    struct RestoreCommitRecord has copy, drop, store {
        commit_seq: u64,
        target_seq: u64,
        target_digest: vector<u8>,
        restore_point_id: 0x1::string::String,
        reason: 0x1::string::String,
        by: address,
        timestamp: u64,
    }

    struct RestoreStateKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RestoreState has copy, drop, store {
        latest_commit_seq: u64,
        latest_target_seq: u64,
        restore_count: u64,
    }

    struct RestorePointRecorded has copy, drop {
        database_id: 0x2::object::ID,
        id: 0x1::string::String,
        reason: u8,
        target_seq: u64,
        schema_revision: u64,
        by: address,
        created_at: u64,
    }

    struct RestorePointDeleted has copy, drop {
        database_id: 0x2::object::ID,
        id: 0x1::string::String,
        by: address,
    }

    struct DatabaseRestored has copy, drop {
        database_id: 0x2::object::ID,
        commit_seq: u64,
        target_seq: u64,
        restore_point_id: 0x1::string::String,
        by: address,
        timestamp: u64,
    }

    public fun commit_restore(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: u64, arg3: 0x1::string::String, arg4: vector<u8>, arg5: 0x1::string::String, arg6: vector<u8>, arg7: 0x1::string::String, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) : u64 {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg9);
        assert!(v0 == 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_owner(arg1), 1);
        put_restore(arg0, arg1, v0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    public fun commit_restore_as_owner(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseOwnerCap, arg3: address, arg4: u64, arg5: 0x1::string::String, arg6: vector<u8>, arg7: 0x1::string::String, arg8: vector<u8>, arg9: 0x1::string::String, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u64 {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::assert_owner_cap(arg1, arg2);
        put_restore(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11)
    }

    public fun commit_restore_with_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: u64, arg4: 0x1::string::String, arg5: vector<u8>, arg6: 0x1::string::String, arg7: vector<u8>, arg8: 0x1::string::String, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : u64 {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::registry_is_linked(arg1, arg2), 12);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_admin(arg1, arg2, v0), 1);
        put_restore(arg0, arg1, v0, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    }

    public fun delete_restore_point(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: 0x1::string::String, arg3: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(v0 == 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_owner(arg1), 1);
        remove_restore_point(arg1, v0, arg2);
    }

    public fun delete_restore_point_as_owner(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseOwnerCap, arg3: address, arg4: 0x1::string::String) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::assert_owner_cap(arg1, arg2);
        remove_restore_point(arg1, arg3, arg4);
    }

    public fun delete_restore_point_with_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::registry_is_linked(arg1, arg2), 12);
        let v0 = 0x2::tx_context::sender(arg4);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_admin(arg1, arg2, v0), 1);
        remove_restore_point(arg1, v0, arg3);
    }

    public fun enable_restore_points(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseOwnerCap, arg3: &0x2::clock::Clock) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::assert_owner_cap(arg1, arg2);
        let v0 = restore_commits_table();
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_table_seq(arg1, &v0) == 0 && !0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::is_table_owned(arg1, &v0), 23);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::bind_restore_table(arg1, arg3);
    }

    fun is_digest_at(arg0: u64, arg1: &vector<u8>) : bool {
        let v0 = if (0x1::vector::length<u8>(arg1) == 32) {
            let v1 = 0;
            let v0;
            while (v1 < 0x1::vector::length<u8>(arg1)) {
                if (!(*0x1::vector::borrow<u8>(arg1, v1) == 0)) {
                    /* label 9 */
                    v0 = false == arg0 == 0;
                    return v0
                } else {
                    /* goto 11 */
                };
            };
            v0
        } else {
            false
        };
        return v0
        /* label 11 */
        /* goto 4 */
        continue;
        /* goto 9 */
    }

    fun is_hex32(arg0: &0x1::string::String) : bool {
        let v0 = if (0x1::string::length(arg0) == 32) {
            let v1 = 0x1::string::as_bytes(arg0);
            let v2 = 0;
            let v0;
            while (v2 < 0x1::vector::length<u8>(v1)) {
                let v3 = 0x1::vector::borrow<u8>(v1, v2);
                let v4 = *v3 >= 48 && *v3 <= 57 || *v3 >= 97 && *v3 <= 102;
                if (!v4) {
                    /* label 20 */
                    v0 = false;
                    return v0
                } else {
                    /* goto 22 */
                };
            };
            v0
        } else {
            false
        };
        return v0
        /* label 22 */
        /* goto 4 */
        continue;
        /* goto 20 */
    }

    public fun max_component_version_len() : u64 {
        48
    }

    public fun max_component_versions() : u64 {
        32
    }

    public fun max_policy_id() : u64 {
        64
    }

    public fun max_restore_label() : u64 {
        96
    }

    public fun max_restore_points() : u64 {
        12
    }

    public fun max_restore_reason() : u64 {
        128
    }

    fun put_restore(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: address, arg3: u64, arg4: 0x1::string::String, arg5: vector<u8>, arg6: 0x1::string::String, arg7: vector<u8>, arg8: 0x1::string::String, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : u64 {
        let v0 = restore_commits_table();
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::is_table_owner<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::RestoreWriter>(arg1, &v0), 24);
        assert!(is_digest_at(arg3, &arg5), 22);
        assert!(0x1::string::length(&arg6) <= 128, 22);
        assert!(!0x1::vector::is_empty<u8>(&arg7), 22);
        assert!(!0x1::string::is_empty(&arg8) && 0x1::string::length(&arg8) <= 64, 22);
        if (!0x1::string::is_empty(&arg4)) {
            let v1 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid(arg1);
            let v2 = RestorePointsKey{dummy_field: false};
            assert!(0x2::dynamic_field::exists<RestorePointsKey>(v1, v2), 21);
            let v3 = RestorePointsKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow<RestorePointsKey, vector<RestorePointRecord>>(v1, v3);
            let v5 = 0;
            while (v5 < 0x1::vector::length<RestorePointRecord>(v4)) {
                if (0x1::vector::borrow<RestorePointRecord>(v4, v5).id == arg4) {
                    let v6 = 0x1::option::some<u64>(v5);
                    assert!(0x1::option::is_some<u64>(&v6), 21);
                    let v7 = 0x1::vector::borrow<RestorePointRecord>(v4, 0x1::option::destroy_some<u64>(v6));
                    assert!(v7.target_seq == arg3 && v7.target_digest == arg5, 22);
                    /* goto 32 */
                } else {
                    /* goto 38 */
                };
            };
        };
        /* label 32 */
        let v8 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::append_as<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::RestoreWriter>(arg0, arg1, 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::restore_writer(), arg7, arg8, v0, 1, 0, arg9, arg10);
        assert!(arg3 < v8, 22);
        let v9 = 0x2::clock::timestamp_ms(arg9);
        let v10 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid_mut(arg1);
        let v11 = RestoreCommitKey{seq: v8};
        let v12 = RestoreCommitRecord{
            commit_seq       : v8,
            target_seq       : arg3,
            target_digest    : arg5,
            restore_point_id : arg4,
            reason           : arg6,
            by               : arg2,
            timestamp        : v9,
        };
        0x2::dynamic_field::add<RestoreCommitKey, RestoreCommitRecord>(v10, v11, v12);
        let v13 = RestoreStateKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<RestoreStateKey>(v10, v13)) {
            let v14 = RestoreStateKey{dummy_field: false};
            let v15 = RestoreState{
                latest_commit_seq : 0,
                latest_target_seq : 0,
                restore_count     : 0,
            };
            0x2::dynamic_field::add<RestoreStateKey, RestoreState>(v10, v14, v15);
        };
        let v16 = RestoreStateKey{dummy_field: false};
        let v17 = 0x2::dynamic_field::borrow_mut<RestoreStateKey, RestoreState>(v10, v16);
        v17.latest_commit_seq = v8;
        v17.latest_target_seq = arg3;
        v17.restore_count = v17.restore_count + 1;
        let v18 = DatabaseRestored{
            database_id      : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_id(arg1),
            commit_seq       : v8,
            target_seq       : arg3,
            restore_point_id : arg4,
            by               : arg2,
            timestamp        : v9,
        };
        0x2::event::emit_authenticated<DatabaseRestored>(v18);
        v8
    }

    fun put_restore_point(arg0: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg1: address, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u8, arg5: u64, arg6: vector<u8>, arg7: u64, arg8: vector<0x1::string::String>, arg9: &0x2::clock::Clock) {
        assert!(is_hex32(&arg2), 20);
        assert!(0x1::string::length(&arg3) <= 96, 20);
        assert!(arg4 >= 1 && arg4 <= 5, 20);
        assert!(arg5 <= 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_head_seq(arg0), 20);
        assert!(is_digest_at(arg5, &arg6), 20);
        assert!(0x1::vector::length<0x1::string::String>(&arg8) <= 32, 20);
        let v0 = &arg8;
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(v0)) {
            let v2 = 0x1::vector::borrow<0x1::string::String>(v0, v1);
            assert!(!0x1::string::is_empty(v2) && 0x1::string::length(v2) <= 48, 20);
            v1 = v1 + 1;
        };
        let v3 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid_mut(arg0);
        let v4 = RestorePointsKey{dummy_field: false};
        if (!0x2::dynamic_field::exists<RestorePointsKey>(v3, v4)) {
            let v5 = RestorePointsKey{dummy_field: false};
            0x2::dynamic_field::add<RestorePointsKey, vector<RestorePointRecord>>(v3, v5, 0x1::vector::empty<RestorePointRecord>());
        };
        let v6 = RestorePointsKey{dummy_field: false};
        let v7 = 0x2::dynamic_field::borrow_mut<RestorePointsKey, vector<RestorePointRecord>>(v3, v6);
        let v8 = 0;
        let v9;
        while (v8 < 0x1::vector::length<RestorePointRecord>(v7)) {
            if (0x1::vector::borrow<RestorePointRecord>(v7, v8).id == arg2) {
                v9 = true;
                /* label 35 */
                assert!(!v9, 20);
                if (0x1::vector::length<RestorePointRecord>(v7) >= 12) {
                    0x1::vector::remove<RestorePointRecord>(v7, 0);
                };
                let v10 = 0x2::clock::timestamp_ms(arg9);
                let v11 = RestorePointRecord{
                    id                 : arg2,
                    label              : arg3,
                    reason             : arg4,
                    target_seq         : arg5,
                    target_digest      : arg6,
                    schema_revision    : arg7,
                    component_versions : arg8,
                    created_by         : arg1,
                    created_at         : v10,
                };
                0x1::vector::push_back<RestorePointRecord>(v7, v11);
                let v12 = RestorePointRecorded{
                    database_id     : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_id(arg0),
                    id              : arg2,
                    reason          : arg4,
                    target_seq      : arg5,
                    schema_revision : arg7,
                    by              : arg1,
                    created_at      : v10,
                };
                0x2::event::emit_authenticated<RestorePointRecorded>(v12);
                return
            };
            v8 = v8 + 1;
        };
        v9 = false;
        /* goto 35 */
    }

    public fun record_restore_point(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u8, arg5: u64, arg6: vector<u8>, arg7: u64, arg8: vector<0x1::string::String>, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(v0 == 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_owner(arg1), 1);
        put_restore_point(arg1, v0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    public fun record_restore_point_as_owner(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseOwnerCap, arg3: address, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: u8, arg7: u64, arg8: vector<u8>, arg9: u64, arg10: vector<0x1::string::String>, arg11: &0x2::clock::Clock) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::assert_owner_cap(arg1, arg2);
        put_restore_point(arg1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
    }

    public fun record_restore_point_with_roles(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: u8, arg6: u64, arg7: vector<u8>, arg8: u64, arg9: vector<0x1::string::String>, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::check(arg0);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::registry_is_linked(arg1, arg2), 12);
        let v0 = 0x2::tx_context::sender(arg11);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_admin(arg1, arg2, v0), 1);
        put_restore_point(arg1, v0, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
    }

    fun remove_restore_point(arg0: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg1: address, arg2: 0x1::string::String) {
        let v0 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid_mut(arg0);
        let v1 = RestorePointsKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RestorePointsKey>(v0, v1), 21);
        let v2 = RestorePointsKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<RestorePointsKey, vector<RestorePointRecord>>(v0, v2);
        let v4 = 0;
        let v5;
        while (v4 < 0x1::vector::length<RestorePointRecord>(v3)) {
            if (0x1::vector::borrow<RestorePointRecord>(v3, v4).id == arg2) {
                v5 = 0x1::option::some<u64>(v4);
                /* label 7 */
                assert!(0x1::option::is_some<u64>(&v5), 21);
                0x1::vector::remove<RestorePointRecord>(v3, 0x1::option::destroy_some<u64>(v5));
                let v6 = RestorePointDeleted{
                    database_id : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_id(arg0),
                    id          : arg2,
                    by          : arg1,
                };
                0x2::event::emit_authenticated<RestorePointDeleted>(v6);
                return
            };
            v4 = v4 + 1;
        };
        v5 = 0x1::option::none<u64>();
        /* goto 7 */
    }

    public fun restore_commit(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg1: u64) : 0x1::option::Option<RestoreCommitRecord> {
        let v0 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid(arg0);
        let v1 = RestoreCommitKey{seq: arg1};
        if (0x2::dynamic_field::exists<RestoreCommitKey>(v0, v1)) {
            0x1::option::some<RestoreCommitRecord>(*0x2::dynamic_field::borrow<RestoreCommitKey, RestoreCommitRecord>(v0, v1))
        } else {
            0x1::option::none<RestoreCommitRecord>()
        }
    }

    public fun restore_commit_by(arg0: &RestoreCommitRecord) : address {
        arg0.by
    }

    public fun restore_commit_point_id(arg0: &RestoreCommitRecord) : &0x1::string::String {
        &arg0.restore_point_id
    }

    public fun restore_commit_reason(arg0: &RestoreCommitRecord) : &0x1::string::String {
        &arg0.reason
    }

    public fun restore_commit_seq(arg0: &RestoreCommitRecord) : u64 {
        arg0.commit_seq
    }

    public fun restore_commit_target_digest(arg0: &RestoreCommitRecord) : &vector<u8> {
        &arg0.target_digest
    }

    public fun restore_commit_target_seq(arg0: &RestoreCommitRecord) : u64 {
        arg0.target_seq
    }

    public fun restore_commit_timestamp(arg0: &RestoreCommitRecord) : u64 {
        arg0.timestamp
    }

    public fun restore_commits_table() : 0x1::string::String {
        0x1::string::utf8(b"sys_restore_commits")
    }

    public fun restore_point_component_versions(arg0: &RestorePointRecord) : &vector<0x1::string::String> {
        &arg0.component_versions
    }

    public fun restore_point_created_at(arg0: &RestorePointRecord) : u64 {
        arg0.created_at
    }

    public fun restore_point_created_by(arg0: &RestorePointRecord) : address {
        arg0.created_by
    }

    public fun restore_point_id(arg0: &RestorePointRecord) : &0x1::string::String {
        &arg0.id
    }

    public fun restore_point_label(arg0: &RestorePointRecord) : &0x1::string::String {
        &arg0.label
    }

    public fun restore_point_reason(arg0: &RestorePointRecord) : u8 {
        arg0.reason
    }

    public fun restore_point_schema_revision(arg0: &RestorePointRecord) : u64 {
        arg0.schema_revision
    }

    public fun restore_point_target_digest(arg0: &RestorePointRecord) : &vector<u8> {
        &arg0.target_digest
    }

    public fun restore_point_target_seq(arg0: &RestorePointRecord) : u64 {
        arg0.target_seq
    }

    public fun restore_points(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database) : vector<RestorePointRecord> {
        let v0 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid(arg0);
        let v1 = RestorePointsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RestorePointsKey>(v0, v1)) {
            let v3 = RestorePointsKey{dummy_field: false};
            *0x2::dynamic_field::borrow<RestorePointsKey, vector<RestorePointRecord>>(v0, v3)
        } else {
            0x1::vector::empty<RestorePointRecord>()
        }
    }

    public fun restore_state(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database) : 0x1::option::Option<RestoreState> {
        let v0 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::uid(arg0);
        let v1 = RestoreStateKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RestoreStateKey>(v0, v1)) {
            let v3 = RestoreStateKey{dummy_field: false};
            0x1::option::some<RestoreState>(*0x2::dynamic_field::borrow<RestoreStateKey, RestoreState>(v0, v3))
        } else {
            0x1::option::none<RestoreState>()
        }
    }

    public fun restore_state_count(arg0: &RestoreState) : u64 {
        arg0.restore_count
    }

    public fun restore_state_latest_commit_seq(arg0: &RestoreState) : u64 {
        arg0.latest_commit_seq
    }

    public fun restore_state_latest_target_seq(arg0: &RestoreState) : u64 {
        arg0.latest_target_seq
    }

    // decompiled from Move bytecode v7
}

