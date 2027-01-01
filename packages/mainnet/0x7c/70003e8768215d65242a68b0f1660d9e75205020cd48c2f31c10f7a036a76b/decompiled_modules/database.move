module 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::database {
    struct EncryptedOperation has copy, drop, store {
        seq: u64,
        table_seq: u64,
        data: vector<u8>,
        policy_id: 0x1::string::String,
        table_name: 0x1::string::String,
        operation_type: u8,
        timestamp: u64,
        author: address,
    }

    struct DeltaBlob has copy, drop, store {
        blob_id: 0x1::string::String,
        start_seq: u64,
        end_seq: u64,
        ops_count: u64,
        checksum: vector<u8>,
        created_at: u64,
        author: address,
    }

    struct SealPolicy has copy, drop, store {
        policy_id: 0x1::string::String,
        roles: vector<0x1::string::String>,
        addresses: vector<address>,
        row_filter: 0x1::option::Option<0x1::string::String>,
    }

    struct DatabaseOwnerChanged has copy, drop {
        database_id: 0x2::object::ID,
        previous: address,
        owner: address,
    }

    struct DatabaseCreated has copy, drop {
        database_id: 0x2::object::ID,
        owner: address,
        name: 0x1::string::String,
        schema_version: u64,
    }

    struct DatabaseForked has copy, drop {
        parent_id: 0x2::object::ID,
        new_database_id: 0x2::object::ID,
        owner: address,
        schema_version: u64,
    }

    struct OperationAppended has copy, drop {
        database_id: 0x2::object::ID,
        seq: u64,
        table_seq: u64,
        table_name: 0x1::string::String,
        operation_type: u8,
        author: address,
        cache_size: u64,
    }

    struct BatchOperationsAppended has copy, drop {
        database_id: 0x2::object::ID,
        start_seq: u64,
        end_seq: u64,
        ops_count: u64,
        author: address,
        cache_size: u64,
    }

    struct DeltaFlushed has copy, drop {
        database_id: 0x2::object::ID,
        delta_blob_id: 0x1::string::String,
        start_seq: u64,
        end_seq: u64,
        ops_flushed: u64,
        remaining_cache_size: u64,
        flushed_by: address,
    }

    struct DeltaDigestKey has copy, drop, store {
        end_seq: u64,
    }

    struct DeltaSeal has copy, drop, store {
        start: vector<u8>,
        end: vector<u8>,
    }

    struct DigestHeadKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DeltaSealed has copy, drop {
        database_id: 0x2::object::ID,
        start_seq: u64,
        end_seq: u64,
        start: vector<u8>,
        end: vector<u8>,
    }

    struct DeltasRolledUp has copy, drop {
        database_id: 0x2::object::ID,
        start_seq: u64,
        end_seq: u64,
        deltas: u64,
        delta_blob_id: 0x1::string::String,
        rolled_up_by: address,
    }

    struct CapOnlyCompactionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CapOnlyCompactionSet has copy, drop {
        database_id: 0x2::object::ID,
    }

    struct CacheFlushed has copy, drop {
        database_id: 0x2::object::ID,
        new_blob_id: 0x1::string::String,
        compacted_up_to_seq: u64,
        operations_flushed: u64,
        flushed_by: address,
    }

    struct PolicyUpdated has copy, drop {
        database_id: 0x2::object::ID,
        policy_id: 0x1::string::String,
        table_name: 0x1::string::String,
    }

    struct SchemaUpdated has copy, drop {
        database_id: 0x2::object::ID,
        old_version: u64,
        new_version: u64,
        new_hash: vector<u8>,
    }

    struct SessionCapDelegated has copy, drop {
        database_id: 0x2::object::ID,
        write_cap_id: 0x2::object::ID,
        principal: address,
        session_address: address,
        expires_at: u64,
    }

    struct KeyEpochRotated has copy, drop {
        database_id: 0x2::object::ID,
        new_epoch: u64,
        rotated_by: address,
    }

    struct PrincipalCapsRevoked has copy, drop {
        database_id: 0x2::object::ID,
        principal: address,
        revoked_below_serial: u64,
    }

    struct DecryptDelegationCreated has copy, drop {
        database_id: 0x2::object::ID,
        delegation_cap_id: 0x2::object::ID,
        delegation_id: u64,
        expires_at: u64,
        created_by: address,
    }

    struct DecryptDelegationRevoked has copy, drop {
        database_id: 0x2::object::ID,
        delegation_id: u64,
        revoked_by: address,
    }

    struct DelegationPrincipalCapsRevoked has copy, drop {
        database_id: 0x2::object::ID,
        delegation_id: u64,
        principal: address,
        revoked_below_serial: u64,
    }

    struct MemberRemoved has copy, drop {
        database_id: 0x2::object::ID,
        member: address,
        new_key_epoch: u64,
        removed_by: address,
    }

    struct TableOwnerSet has copy, drop {
        database_id: 0x2::object::ID,
        table_name: 0x1::string::String,
        owner: 0x1::ascii::String,
    }

    struct TableOwnerKey has copy, drop, store {
        table_name: 0x1::string::String,
    }

    struct RestoreWriter has drop {
        dummy_field: bool,
    }

    struct CapHolderKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DelegationSeqKey has copy, drop, store {
        dummy_field: bool,
    }

    struct DelegationRevokedKey has copy, drop, store {
        delegation_id: u64,
    }

    struct DelegationPrincipalRevokeKey has copy, drop, store {
        delegation_id: u64,
        principal: address,
    }

    struct CapDelegationKey has copy, drop, store {
        dummy_field: bool,
    }

    struct Database has store, key {
        id: 0x2::object::UID,
        owner: address,
        app_id: 0x1::option::Option<address>,
        forked_from: 0x1::option::Option<0x2::object::ID>,
        schema_version: u64,
        schema_hash: vector<u8>,
        head_seq: u64,
        snapshot_seq: u64,
        base_snapshot_seq: u64,
        table_seqs: 0x2::table::Table<0x1::string::String, u64>,
        cache: vector<EncryptedOperation>,
        cache_size: u64,
        max_cache_size: u64,
        delta_blobs: vector<DeltaBlob>,
        walrus_blob_id: 0x1::string::String,
        role_registry_id: 0x1::option::Option<0x2::object::ID>,
        seal_policies: 0x2::table::Table<0x1::string::String, SealPolicy>,
        default_policy_id: 0x1::option::Option<0x1::string::String>,
        key_epoch: u64,
        next_cap_serial: u64,
        cap_revocations: 0x2::table::Table<address, u64>,
        migration_status: u8,
        pending_migration_id: 0x1::option::Option<0x2::object::ID>,
        name: 0x1::string::String,
        description: 0x1::string::String,
        created_at: u64,
        updated_at: u64,
    }

    struct DatabaseOwnerCap has store, key {
        id: 0x2::object::UID,
        database_id: 0x2::object::ID,
    }

    struct DatabaseWriteCap has store, key {
        id: 0x2::object::UID,
        database_id: 0x2::object::ID,
        principal: address,
        allowed_tables: vector<0x1::string::String>,
        expires_at: u64,
        serial: u64,
    }

    struct DatabaseDecryptDelegationCap has store, key {
        id: 0x2::object::UID,
        database_id: 0x2::object::ID,
        delegation_id: u64,
        expires_at: u64,
    }

    public fun append_as<T0: drop>(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: T0, arg3: vector<u8>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: u8, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) : u64 {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(is_table_owner<T0>(arg1, &arg5), 16);
        assert_valid_op_type(arg6);
        if (arg7 > 0) {
            assert!(get_table_seq(arg1, &arg5) == arg7, 7);
        };
        let v0 = 0x2::tx_context::sender(arg9);
        let (v1, v2) = append_unchecked(arg1, arg3, arg4, arg5, arg6, 0x2::clock::timestamp_ms(arg8), v0);
        let v3 = OperationAppended{
            database_id    : 0x2::object::uid_to_inner(&arg1.id),
            seq            : v1,
            table_seq      : v2,
            table_name     : arg5,
            operation_type : arg6,
            author         : v0,
            cache_size     : arg1.cache_size,
        };
        0x2::event::emit<OperationAppended>(v3);
        v1
    }

    public fun append_batch_as<T0: drop>(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: T0, arg3: vector<vector<u8>>, arg4: vector<0x1::string::String>, arg5: vector<0x1::string::String>, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) : (u64, u64) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x1::vector::length<vector<u8>>(&arg3);
        assert!(v0 > 0, 10);
        let v1 = if (v0 == 0x1::vector::length<0x1::string::String>(&arg4)) {
            if (v0 == 0x1::vector::length<0x1::string::String>(&arg5)) {
                v0 == 0x1::vector::length<u8>(&arg6)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 9);
        assert!(arg1.cache_size + v0 <= arg1.max_cache_size, 2);
        0x1::vector::reverse<vector<u8>>(&mut arg3);
        0x1::vector::reverse<0x1::string::String>(&mut arg4);
        0x1::vector::reverse<0x1::string::String>(&mut arg5);
        0x1::vector::reverse<u8>(&mut arg6);
        let v2 = 0x2::tx_context::sender(arg8);
        let v3 = 0x2::object::uid_to_inner(&arg1.id);
        let v4 = arg1.head_seq + 1;
        let v5 = 0;
        while (v5 < v0) {
            let v6 = 0x1::vector::pop_back<0x1::string::String>(&mut arg5);
            let v7 = 0x1::vector::pop_back<u8>(&mut arg6);
            assert!(is_table_owner<T0>(arg1, &v6), 16);
            assert_valid_op_type(v7);
            let (v8, v9) = append_unchecked(arg1, 0x1::vector::pop_back<vector<u8>>(&mut arg3), 0x1::vector::pop_back<0x1::string::String>(&mut arg4), v6, v7, 0x2::clock::timestamp_ms(arg7), v2);
            let v10 = OperationAppended{
                database_id    : v3,
                seq            : v8,
                table_seq      : v9,
                table_name     : v6,
                operation_type : v7,
                author         : v2,
                cache_size     : arg1.cache_size,
            };
            0x2::event::emit<OperationAppended>(v10);
            v5 = v5 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(arg3);
        0x1::vector::destroy_empty<0x1::string::String>(arg4);
        0x1::vector::destroy_empty<0x1::string::String>(arg5);
        0x1::vector::destroy_empty<u8>(arg6);
        let v11 = BatchOperationsAppended{
            database_id : v3,
            start_seq   : v4,
            end_seq     : arg1.head_seq,
            ops_count   : v0,
            author      : v2,
            cache_size  : arg1.cache_size,
        };
        0x2::event::emit<BatchOperationsAppended>(v11);
        (v4, arg1.head_seq)
    }

    public entry fun append_operation(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: vector<u8>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: u8, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(v0 == arg1.owner, 5);
        append_operation_by_author(arg1, arg2, arg3, arg4, arg5, v0, arg6);
    }

    fun append_operation_by_author(arg0: &mut Database, arg1: vector<u8>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u8, arg5: address, arg6: &0x2::clock::Clock) {
        let (v0, v1) = append_single_internal(arg0, arg1, arg2, arg3, arg4, 0x2::clock::timestamp_ms(arg6), arg5);
        let v2 = OperationAppended{
            database_id    : 0x2::object::uid_to_inner(&arg0.id),
            seq            : v0,
            table_seq      : v1,
            table_name     : arg3,
            operation_type : arg4,
            author         : arg5,
            cache_size     : arg0.cache_size,
        };
        0x2::event::emit<OperationAppended>(v2);
    }

    public entry fun append_operation_occ(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: vector<u8>, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: u8, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert_occ(arg1, &arg4, arg6, arg7);
        append_operation(arg0, arg1, arg2, arg3, arg4, arg5, arg8, arg9);
    }

    public entry fun append_operation_occ_with_cap(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseWriteCap, arg3: vector<u8>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: u8, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = CapDelegationKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<CapDelegationKey>(&arg2.id, v0), 5);
        verify_write_cap_internal(arg1, arg2, arg9);
        verify_write_cap_table(arg2, &arg5);
        assert_occ(arg1, &arg5, arg7, arg8);
        append_operation_by_author(arg1, arg3, arg4, arg5, arg6, arg2.principal, arg9);
    }

    public entry fun append_operation_occ_with_roles(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: vector<u8>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: u8, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg10);
        assert!(is_writer(arg1, arg2, v0), 5);
        assert_occ(arg1, &arg5, arg7, arg8);
        append_operation_by_author(arg1, arg3, arg4, arg5, arg6, v0, arg9);
    }

    public entry fun append_operation_with_cap(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseWriteCap, arg3: vector<u8>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: u8, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = CapDelegationKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<CapDelegationKey>(&arg2.id, v0), 5);
        verify_write_cap_internal(arg1, arg2, arg7);
        verify_write_cap_table(arg2, &arg5);
        append_operation_by_author(arg1, arg3, arg4, arg5, arg6, arg2.principal, arg7);
    }

    public entry fun append_operation_with_roles(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: vector<u8>, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: u8, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg8);
        assert!(is_writer(arg1, arg2, v0), 5);
        append_operation_by_author(arg1, arg3, arg4, arg5, arg6, v0, arg7);
    }

    public entry fun append_operations_batch(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: vector<vector<u8>>, arg3: vector<0x1::string::String>, arg4: vector<0x1::string::String>, arg5: vector<u8>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg8);
        assert!(v0 == arg1.owner, 5);
        append_operations_batch_by_author(arg1, arg2, arg3, arg4, arg5, arg6, v0, arg7);
    }

    fun append_operations_batch_by_author(arg0: &mut Database, arg1: vector<vector<u8>>, arg2: vector<0x1::string::String>, arg3: vector<0x1::string::String>, arg4: vector<u8>, arg5: u64, arg6: address, arg7: &0x2::clock::Clock) {
        let v0 = 0x1::vector::length<vector<u8>>(&arg1);
        assert!(v0 > 0, 10);
        let v1 = if (v0 == 0x1::vector::length<0x1::string::String>(&arg2)) {
            if (v0 == 0x1::vector::length<0x1::string::String>(&arg3)) {
                v0 == 0x1::vector::length<u8>(&arg4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 9);
        if (arg5 > 0) {
            assert!(arg0.head_seq == arg5, 7);
        };
        assert!(arg0.migration_status == 0, 3);
        assert!(arg0.cache_size + v0 <= arg0.max_cache_size, 2);
        0x1::vector::reverse<vector<u8>>(&mut arg1);
        0x1::vector::reverse<0x1::string::String>(&mut arg2);
        0x1::vector::reverse<0x1::string::String>(&mut arg3);
        0x1::vector::reverse<u8>(&mut arg4);
        let v2 = arg0.head_seq + 1;
        let v3 = 0;
        while (v3 < v0) {
            let (_, _) = append_single_internal(arg0, 0x1::vector::pop_back<vector<u8>>(&mut arg1), 0x1::vector::pop_back<0x1::string::String>(&mut arg2), 0x1::vector::pop_back<0x1::string::String>(&mut arg3), 0x1::vector::pop_back<u8>(&mut arg4), 0x2::clock::timestamp_ms(arg7), arg6);
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(arg1);
        0x1::vector::destroy_empty<0x1::string::String>(arg2);
        0x1::vector::destroy_empty<0x1::string::String>(arg3);
        0x1::vector::destroy_empty<u8>(arg4);
        let v6 = BatchOperationsAppended{
            database_id : 0x2::object::uid_to_inner(&arg0.id),
            start_seq   : v2,
            end_seq     : arg0.head_seq,
            ops_count   : v0,
            author      : arg6,
            cache_size  : arg0.cache_size,
        };
        0x2::event::emit<BatchOperationsAppended>(v6);
    }

    public entry fun append_operations_batch_with_cap(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseWriteCap, arg3: vector<vector<u8>>, arg4: vector<0x1::string::String>, arg5: vector<0x1::string::String>, arg6: vector<u8>, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = CapDelegationKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<CapDelegationKey>(&arg2.id, v0), 5);
        verify_write_cap_internal(arg1, arg2, arg8);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(&arg5)) {
            verify_write_cap_table(arg2, 0x1::vector::borrow<0x1::string::String>(&arg5, v1));
            v1 = v1 + 1;
        };
        append_operations_batch_by_author(arg1, arg3, arg4, arg5, arg6, arg7, arg2.principal, arg8);
    }

    public entry fun append_operations_batch_with_roles(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: vector<vector<u8>>, arg4: vector<0x1::string::String>, arg5: vector<0x1::string::String>, arg6: vector<u8>, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg9);
        assert!(is_writer(arg1, arg2, v0), 5);
        append_operations_batch_by_author(arg1, arg3, arg4, arg5, arg6, arg7, v0, arg8);
    }

    fun append_single_internal(arg0: &mut Database, arg1: vector<u8>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u8, arg5: u64, arg6: address) : (u64, u64) {
        assert!(!is_table_owned(arg0, &arg3), 15);
        append_unchecked(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
    }

    fun append_unchecked(arg0: &mut Database, arg1: vector<u8>, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: u8, arg5: u64, arg6: address) : (u64, u64) {
        assert!(arg0.migration_status == 0, 3);
        assert!(arg0.cache_size < arg0.max_cache_size, 2);
        let v0 = seal_package_bytes();
        assert_sealed_payload(arg0, &arg1, &v0);
        arg0.head_seq = arg0.head_seq + 1;
        let v1 = arg0.head_seq;
        let v2 = next_table_seq(arg0, arg3);
        let v3 = EncryptedOperation{
            seq            : v1,
            table_seq      : v2,
            data           : arg1,
            policy_id      : arg2,
            table_name     : arg3,
            operation_type : arg4,
            timestamp      : arg5,
            author         : arg6,
        };
        0x1::vector::push_back<EncryptedOperation>(&mut arg0.cache, v3);
        arg0.cache_size = arg0.cache_size + 1;
        arg0.updated_at = arg5;
        (v1, v2)
    }

    fun assert_cap_holder(arg0: &DatabaseWriteCap, arg1: address) {
        let v0 = CapHolderKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapHolderKey>(&arg0.id, v0)) {
            let v1 = CapHolderKey{dummy_field: false};
            assert!(*0x2::dynamic_field::borrow<CapHolderKey, address>(&arg0.id, v1) == arg1, 5);
        };
    }

    fun assert_occ(arg0: &Database, arg1: &0x1::string::String, arg2: u64, arg3: u64) {
        if (arg2 > 0) {
            assert!(arg0.head_seq == arg2, 7);
        };
        if (arg3 > 0) {
            assert!(get_table_seq(arg0, arg1) == arg3, 7);
        };
    }

    public(friend) fun assert_owner_cap(arg0: &Database, arg1: &DatabaseOwnerCap) {
        assert!(arg1.database_id == 0x2::object::uid_to_inner(&arg0.id), 1);
    }

    fun assert_registry_linked(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry) {
        assert!(0x1::option::is_some<0x2::object::ID>(&arg0.role_registry_id), 12);
        assert!(*0x1::option::borrow<0x2::object::ID>(&arg0.role_registry_id) == 0x2::object::id<0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry>(arg1), 12);
    }

    fun assert_sealed_payload(arg0: &Database, arg1: &vector<u8>, arg2: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg1);
        assert!(v0 > 33 + 1 + 40, 14);
        assert!(*0x1::vector::borrow<u8>(arg1, 0) == 0, 14);
        let v1 = 0;
        while (v1 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg1, 1 + v1) == *0x1::vector::borrow<u8>(arg2, v1), 14);
            v1 = v1 + 1;
        };
        let v2 = (*0x1::vector::borrow<u8>(arg1, 33) as u64);
        assert!(v2 >= 40 && v2 < 128, 14);
        assert!(v0 > 33 + 1 + v2, 14);
        assert!(read_identity(arg0, arg1, 33 + 1, 14) == arg0.key_epoch, 13);
    }

    fun assert_valid_blob_id(arg0: &0x1::string::String) {
        let v0 = 0x1::string::length(arg0);
        assert!(v0 >= 1 && v0 <= 128, 25);
    }

    fun assert_valid_op_type(arg0: u8) {
        let v0 = if (arg0 == 1) {
            true
        } else if (arg0 == 2) {
            true
        } else {
            arg0 == 3
        };
        assert!(v0, 17);
    }

    public(friend) fun bind_restore_table(arg0: &mut Database, arg1: &0x2::clock::Clock) {
        let v0 = 0x1::string::utf8(b"sys_restore_commits");
        let v1 = owner_type_name<RestoreWriter>();
        let v2 = TableOwnerKey{table_name: v0};
        0x2::dynamic_field::add<TableOwnerKey, 0x1::ascii::String>(&mut arg0.id, v2, v1);
        arg0.updated_at = 0x2::clock::timestamp_ms(arg1);
        let v3 = TableOwnerSet{
            database_id : 0x2::object::uid_to_inner(&arg0.id),
            table_name  : v0,
            owner       : v1,
        };
        0x2::event::emit_authenticated<TableOwnerSet>(v3);
    }

    public fun can_admin(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg2: address) : bool {
        if (arg2 == arg0.owner) {
            return true
        };
        if (!registry_is_linked(arg0, arg1)) {
            return false
        };
        if (0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::is_admin(arg1, arg2)) {
            true
        } else {
            let v1 = 0x1::string::utf8(b"admin");
            0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::has_role(arg1, arg2, &v1)
        }
    }

    public fun can_read(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg2: address) : bool {
        if (arg2 == arg0.owner) {
            return true
        };
        if (!registry_is_linked(arg0, arg1)) {
            return false
        };
        if (0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::is_admin(arg1, arg2)) {
            true
        } else {
            let v1 = 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::get_roles(arg1, arg2);
            !0x1::vector::is_empty<0x1::string::String>(&v1)
        }
    }

    public fun can_write(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg2: address) : bool {
        if (arg2 == arg0.owner) {
            return true
        };
        if (!registry_is_linked(arg0, arg1)) {
            return false
        };
        if (0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::is_admin(arg1, arg2)) {
            true
        } else {
            let v1 = 0x1::string::utf8(b"member");
            if (0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::has_role(arg1, arg2, &v1)) {
                true
            } else {
                let v2 = 0x1::string::utf8(b"admin");
                0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::has_role(arg1, arg2, &v2)
            }
        }
    }

    public fun cap_get_database_id(arg0: &DatabaseOwnerCap) : 0x2::object::ID {
        arg0.database_id
    }

    fun check_seal_identity(arg0: &vector<u8>, arg1: &Database) {
        assert!(0x1::vector::length<u8>(arg0) >= 40, 11);
        assert!(read_identity(arg1, arg0, 0, 11) <= arg1.key_epoch, 11);
    }

    public fun clear_table_owner(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = b"sys_restore_commits";
        assert!(0x1::string::as_bytes(&arg3) != &v0, 24);
        let v1 = TableOwnerKey{table_name: arg3};
        if (0x2::dynamic_field::exists_<TableOwnerKey>(&arg1.id, v1)) {
            0x2::dynamic_field::remove<TableOwnerKey, 0x1::ascii::String>(&mut arg1.id, v1);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v2 = TableOwnerSet{
            database_id : 0x2::object::uid_to_inner(&arg1.id),
            table_name  : arg3,
            owner       : 0x1::ascii::string(b""),
        };
        0x2::event::emit_authenticated<TableOwnerSet>(v2);
    }

    public fun create(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (Database, DatabaseOwnerCap) {
        let v0 = 0x2::tx_context::sender(arg5);
        let v1 = 0x2::object::new(arg5);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = Database{
            id                   : v1,
            owner                : v0,
            app_id               : 0x1::option::none<address>(),
            forked_from          : 0x1::option::none<0x2::object::ID>(),
            schema_version       : 0,
            schema_hash          : arg2,
            head_seq             : 0,
            snapshot_seq         : 0,
            base_snapshot_seq    : 0,
            table_seqs           : 0x2::table::new<0x1::string::String, u64>(arg5),
            cache                : 0x1::vector::empty<EncryptedOperation>(),
            cache_size           : 0,
            max_cache_size       : arg3,
            delta_blobs          : 0x1::vector::empty<DeltaBlob>(),
            walrus_blob_id       : 0x1::string::utf8(b""),
            role_registry_id     : 0x1::option::none<0x2::object::ID>(),
            seal_policies        : 0x2::table::new<0x1::string::String, SealPolicy>(arg5),
            default_policy_id    : 0x1::option::none<0x1::string::String>(),
            key_epoch            : 0,
            next_cap_serial      : 0,
            cap_revocations      : 0x2::table::new<address, u64>(arg5),
            migration_status     : 0,
            pending_migration_id : 0x1::option::none<0x2::object::ID>(),
            name                 : arg0,
            description          : arg1,
            created_at           : 0x2::clock::timestamp_ms(arg4),
            updated_at           : 0x2::clock::timestamp_ms(arg4),
        };
        let v4 = TableOwnerKey{table_name: 0x1::string::utf8(b"sys_restore_commits")};
        0x2::dynamic_field::add<TableOwnerKey, 0x1::ascii::String>(&mut v3.id, v4, owner_type_name<RestoreWriter>());
        let v5 = DatabaseOwnerCap{
            id          : 0x2::object::new(arg5),
            database_id : v2,
        };
        let v6 = DatabaseCreated{
            database_id    : v2,
            owner          : v0,
            name           : v3.name,
            schema_version : 0,
        };
        0x2::event::emit<DatabaseCreated>(v6);
        (v3, v5)
    }

    public entry fun create_database_fork(arg0: &Database, arg1: &DatabaseOwnerCap, arg2: 0x1::string::String, arg3: u64, arg4: vector<u8>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.database_id == 0x2::object::uid_to_inner(&arg0.id), 1);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = 0x2::object::new(arg6);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = 0x2::object::uid_to_inner(&arg0.id);
        let v4 = 0x2::clock::timestamp_ms(arg5);
        let v5 = Database{
            id                   : v1,
            owner                : v0,
            app_id               : arg0.app_id,
            forked_from          : 0x1::option::some<0x2::object::ID>(v3),
            schema_version       : arg3,
            schema_hash          : arg4,
            head_seq             : arg0.head_seq,
            snapshot_seq         : arg0.head_seq,
            base_snapshot_seq    : arg0.head_seq,
            table_seqs           : 0x2::table::new<0x1::string::String, u64>(arg6),
            cache                : 0x1::vector::empty<EncryptedOperation>(),
            cache_size           : 0,
            max_cache_size       : arg0.max_cache_size,
            delta_blobs          : 0x1::vector::empty<DeltaBlob>(),
            walrus_blob_id       : arg2,
            role_registry_id     : arg0.role_registry_id,
            seal_policies        : 0x2::table::new<0x1::string::String, SealPolicy>(arg6),
            default_policy_id    : arg0.default_policy_id,
            key_epoch            : 0,
            next_cap_serial      : 0,
            cap_revocations      : 0x2::table::new<address, u64>(arg6),
            migration_status     : 0,
            pending_migration_id : 0x1::option::none<0x2::object::ID>(),
            name                 : arg0.name,
            description          : arg0.description,
            created_at           : v4,
            updated_at           : v4,
        };
        let v6 = TableOwnerKey{table_name: 0x1::string::utf8(b"sys_restore_commits")};
        0x2::dynamic_field::add<TableOwnerKey, 0x1::ascii::String>(&mut v5.id, v6, owner_type_name<RestoreWriter>());
        let v7 = DatabaseOwnerCap{
            id          : 0x2::object::new(arg6),
            database_id : v2,
        };
        let v8 = DatabaseForked{
            parent_id       : v3,
            new_database_id : v2,
            owner           : v0,
            schema_version  : arg3,
        };
        0x2::event::emit<DatabaseForked>(v8);
        let v9 = DatabaseCreated{
            database_id    : v2,
            owner          : v0,
            name           : v5.name,
            schema_version : arg3,
        };
        0x2::event::emit<DatabaseCreated>(v9);
        0x2::transfer::share_object<Database>(v5);
        0x2::transfer::transfer<DatabaseOwnerCap>(v7, v0);
    }

    public fun create_decrypt_delegation(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : DatabaseDecryptDelegationCap {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        assert!(arg2.database_id == v0, 1);
        let v1 = 0x2::clock::timestamp_ms(arg4);
        if (arg3 > 0) {
            assert!(arg3 > v1, 19);
        };
        let v2 = DelegationSeqKey{dummy_field: false};
        let v3 = if (0x2::dynamic_field::exists<DelegationSeqKey>(&arg1.id, v2)) {
            let v4 = DelegationSeqKey{dummy_field: false};
            let v5 = 0x2::dynamic_field::borrow_mut<DelegationSeqKey, u64>(&mut arg1.id, v4);
            *v5 = *v5 + 1;
            *v5
        } else {
            let v6 = DelegationSeqKey{dummy_field: false};
            0x2::dynamic_field::add<DelegationSeqKey, u64>(&mut arg1.id, v6, 1);
            1
        };
        let v7 = 0x2::object::new(arg5);
        arg1.updated_at = v1;
        let v8 = DecryptDelegationCreated{
            database_id       : v0,
            delegation_cap_id : 0x2::object::uid_to_inner(&v7),
            delegation_id     : v3,
            expires_at        : arg3,
            created_by        : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit<DecryptDelegationCreated>(v8);
        DatabaseDecryptDelegationCap{
            id            : v7,
            database_id   : v0,
            delegation_id : v3,
            expires_at    : arg3,
        }
    }

    public entry fun create_for_app(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: vector<u8>, arg3: u64, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = create(arg0, arg1, arg2, arg3, arg5, arg6);
        let v2 = v0;
        v2.app_id = 0x1::option::some<address>(arg4);
        0x2::transfer::share_object<Database>(v2);
        0x2::transfer::transfer<DatabaseOwnerCap>(v1, 0x2::tx_context::sender(arg6));
    }

    public entry fun create_shared(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = create(arg0, arg1, arg2, arg3, arg4, arg5);
        0x2::transfer::share_object<Database>(v0);
        0x2::transfer::transfer<DatabaseOwnerCap>(v1, 0x2::tx_context::sender(arg5));
    }

    public entry fun create_shared_with_registry(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = create(arg0, arg1, arg2, arg3, arg4, arg5);
        let v2 = v0;
        let (v3, v4) = 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::create(arg4, arg5);
        let v5 = v3;
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::set_database_id(&mut v5, 0x2::object::uid_to_inner(&v2.id));
        v2.role_registry_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry>(&v5));
        0x2::transfer::share_object<Database>(v2);
        0x2::transfer::public_share_object<0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry>(v5);
        0x2::transfer::transfer<DatabaseOwnerCap>(v1, 0x2::tx_context::sender(arg5));
        0x2::transfer::public_transfer<0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistryCap>(v4, 0x2::tx_context::sender(arg5));
    }

    public fun create_with_registry(arg0: 0x1::string::String, arg1: 0x1::string::String, arg2: vector<u8>, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (Database, DatabaseOwnerCap, 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistryCap) {
        let (v0, v1) = create(arg0, arg1, arg2, arg3, arg4, arg5);
        let v2 = v0;
        let (v3, v4) = 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::create(arg4, arg5);
        let v5 = v3;
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::set_database_id(&mut v5, 0x2::object::uid_to_inner(&v2.id));
        v2.role_registry_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry>(&v5));
        (v2, v1, v5, v4)
    }

    public fun create_with_registry_for(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: address, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (Database, DatabaseOwnerCap, 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistryCap) {
        let (v0, v1, v2, v3) = create_with_registry(arg2, arg3, arg4, arg5, arg6, arg7);
        let v4 = v3;
        let v5 = v2;
        let v6 = v1;
        let v7 = v0;
        let v8 = &mut v7;
        transfer_database_ownership(arg0, v8, &v6, arg1, arg6);
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::transfer_registry_ownership(arg0, &mut v5, &v4, arg1, arg6, arg7);
        (v7, v6, v5, v4)
    }

    public fun create_write_cap(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: vector<0x1::string::String>, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : DatabaseWriteCap {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        DatabaseWriteCap{
            id             : 0x2::object::new(arg5),
            database_id    : v0,
            principal      : 0x2::tx_context::sender(arg5),
            allowed_tables : arg3,
            expires_at     : arg4,
            serial         : next_serial(arg1),
        }
    }

    public entry fun delegate_seal_cap_with_delegation(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseDecryptDelegationCap, arg3: address, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        assert!(arg2.database_id == v0, 5);
        assert!(arg3 != @0x0, 5);
        assert!(!is_delegation_revoked(arg1, arg2.delegation_id), 5);
        assert!(arg4 > 0, 19);
        let v1 = 0x2::clock::timestamp_ms(arg5);
        if (arg2.expires_at > 0) {
            assert!(v1 < arg2.expires_at, 5);
        };
        let v2 = if (arg4 > 86400000) {
            86400000
        } else {
            arg4
        };
        let v3 = v2;
        if (arg2.expires_at > 0) {
            let v4 = arg2.expires_at - v1;
            if (v2 > v4) {
                v3 = v4;
            };
        };
        let v5 = v1 + v3;
        let v6 = 0x2::object::new(arg6);
        let v7 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v7, 0x1::string::utf8(b"~seal"));
        let v8 = DatabaseWriteCap{
            id             : v6,
            database_id    : v0,
            principal      : arg3,
            allowed_tables : v7,
            expires_at     : v5,
            serial         : next_serial(arg1),
        };
        let v9 = CapHolderKey{dummy_field: false};
        0x2::dynamic_field::add<CapHolderKey, address>(&mut v8.id, v9, arg3);
        let v10 = CapDelegationKey{dummy_field: false};
        0x2::dynamic_field::add<CapDelegationKey, u64>(&mut v8.id, v10, arg2.delegation_id);
        let v11 = SessionCapDelegated{
            database_id     : v0,
            write_cap_id    : 0x2::object::uid_to_inner(&v6),
            principal       : arg3,
            session_address : arg3,
            expires_at      : v5,
        };
        0x2::event::emit<SessionCapDelegated>(v11);
        0x2::transfer::transfer<DatabaseWriteCap>(v8, arg3);
    }

    public entry fun delegate_session_cap(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: address, arg3: vector<0x1::string::String>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg6);
        assert!(v0 == arg1.owner, 5);
        mint_and_transfer_session_cap(arg1, v0, arg2, arg3, arg4, arg5, arg6);
    }

    public fun delegate_session_cap_as_owner(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: address, arg4: address, arg5: vector<0x1::string::String>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        mint_and_transfer_session_cap(arg1, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public entry fun delegate_session_cap_with_roles(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: address, arg4: vector<0x1::string::String>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(is_writer(arg1, arg2, v0), 5);
        mint_and_transfer_session_cap(arg1, v0, arg3, arg4, arg5, arg6, arg7);
    }

    public fun delegation_get_database_id(arg0: &DatabaseDecryptDelegationCap) : 0x2::object::ID {
        arg0.database_id
    }

    public fun delegation_get_expires_at(arg0: &DatabaseDecryptDelegationCap) : u64 {
        arg0.expires_at
    }

    public fun delegation_get_id(arg0: &DatabaseDecryptDelegationCap) : u64 {
        arg0.delegation_id
    }

    public fun delta_digest(arg0: &Database, arg1: u64) : 0x1::option::Option<DeltaSeal> {
        let v0 = DeltaDigestKey{end_seq: arg1};
        if (0x2::dynamic_field::exists_with_type<DeltaDigestKey, DeltaSeal>(&arg0.id, v0)) {
            0x1::option::some<DeltaSeal>(*0x2::dynamic_field::borrow<DeltaDigestKey, DeltaSeal>(&arg0.id, v0))
        } else {
            0x1::option::none<DeltaSeal>()
        }
    }

    public fun delta_get_blob_id(arg0: &DeltaBlob) : &0x1::string::String {
        &arg0.blob_id
    }

    public fun delta_get_checksum(arg0: &DeltaBlob) : &vector<u8> {
        &arg0.checksum
    }

    public fun delta_get_end_seq(arg0: &DeltaBlob) : u64 {
        arg0.end_seq
    }

    public fun delta_get_ops_count(arg0: &DeltaBlob) : u64 {
        arg0.ops_count
    }

    public fun delta_get_start_seq(arg0: &DeltaBlob) : u64 {
        arg0.start_seq
    }

    public entry fun destroy_decrypt_delegation(arg0: DatabaseDecryptDelegationCap) {
        let DatabaseDecryptDelegationCap {
            id            : v0,
            database_id   : _,
            delegation_id : _,
            expires_at    : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    fun digest_head(arg0: &Database) : vector<u8> {
        let v0 = DigestHeadKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<DigestHeadKey, vector<u8>>(&arg0.id, v0)) {
            let v2 = DigestHeadKey{dummy_field: false};
            *0x2::dynamic_field::borrow<DigestHeadKey, vector<u8>>(&arg0.id, v2)
        } else {
            x"0000000000000000000000000000000000000000000000000000000000000000"
        }
    }

    fun evict_and_digest(arg0: &mut Database, arg1: u64, arg2: vector<u8>) : (u64, u64, u64, vector<u8>) {
        let v0 = 0x1::vector::empty<EncryptedOperation>();
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        let v4 = arg2;
        let v5 = arg0.cache;
        arg0.cache = 0x1::vector::empty<EncryptedOperation>();
        0x1::vector::reverse<EncryptedOperation>(&mut v5);
        let v6 = 0;
        while (v6 < 0x1::vector::length<EncryptedOperation>(&v5)) {
            let v7 = 0x1::vector::pop_back<EncryptedOperation>(&mut v5);
            if (v7.seq > arg1) {
                0x1::vector::push_back<EncryptedOperation>(&mut v0, v7);
            } else {
                if (v1 == 0 || v7.timestamp < v3) {
                    v3 = v7.timestamp;
                };
                v2 = v2 + 0x1::vector::length<u8>(&v7.data);
                let v8 = v4;
                0x1::vector::append<u8>(&mut v8, 0x1::bcs::to_bytes<EncryptedOperation>(&v7));
                v4 = 0x2::hash::blake2b256(&v8);
                v1 = v1 + 1;
            };
            v6 = v6 + 1;
        };
        0x1::vector::destroy_empty<EncryptedOperation>(v5);
        arg0.cache_size = 0x1::vector::length<EncryptedOperation>(&v0);
        arg0.cache = v0;
        (v1, v2, v3, v4)
    }

    public entry fun flush_complete(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = arg1.head_seq;
        flush_snapshot(arg0, arg1, arg2, arg3, v0, arg4, arg5);
    }

    public entry fun flush_delta(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: u64, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let (_, _, _, _) = flush_delta_internal(arg1, arg3, arg4, arg5, 0x2::tx_context::sender(arg7), arg6);
    }

    fun flush_delta_internal(arg0: &mut Database, arg1: 0x1::string::String, arg2: u64, arg3: vector<u8>, arg4: address, arg5: &0x2::clock::Clock) : (u64, u64, u64, vector<u8>) {
        assert_valid_blob_id(&arg1);
        assert!(arg2 > arg0.snapshot_seq && arg2 <= arg0.head_seq, 8);
        let v0 = arg0.snapshot_seq + 1;
        let v1 = digest_head(arg0);
        let (v2, v3, v4, v5) = evict_and_digest(arg0, arg2, v1);
        assert!(v2 > 0, 8);
        let v6 = 0x2::clock::timestamp_ms(arg5);
        let v7 = DeltaBlob{
            blob_id    : arg1,
            start_seq  : v0,
            end_seq    : arg2,
            ops_count  : v2,
            checksum   : arg3,
            created_at : v6,
            author     : arg4,
        };
        0x1::vector::push_back<DeltaBlob>(&mut arg0.delta_blobs, v7);
        arg0.snapshot_seq = arg2;
        arg0.updated_at = v6;
        let v8 = DeltaDigestKey{end_seq: arg2};
        let v9 = DeltaSeal{
            start : v1,
            end   : v5,
        };
        0x2::dynamic_field::add<DeltaDigestKey, DeltaSeal>(&mut arg0.id, v8, v9);
        let v10 = DigestHeadKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<DigestHeadKey, vector<u8>>(&arg0.id, v10)) {
            let v11 = DigestHeadKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<DigestHeadKey, vector<u8>>(&mut arg0.id, v11) = v5;
        } else {
            let v12 = DigestHeadKey{dummy_field: false};
            0x2::dynamic_field::add<DigestHeadKey, vector<u8>>(&mut arg0.id, v12, v5);
        };
        let v13 = DeltaFlushed{
            database_id          : 0x2::object::uid_to_inner(&arg0.id),
            delta_blob_id        : arg1,
            start_seq            : v0,
            end_seq              : arg2,
            ops_flushed          : v2,
            remaining_cache_size : arg0.cache_size,
            flushed_by           : arg4,
        };
        0x2::event::emit<DeltaFlushed>(v13);
        let v14 = DeltaSealed{
            database_id : 0x2::object::uid_to_inner(&arg0.id),
            start_seq   : v0,
            end_seq     : arg2,
            start       : v1,
            end         : v5,
        };
        0x2::event::emit<DeltaSealed>(v14);
        (v2, v3, v4, v5)
    }

    public fun flush_delta_v2(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) : (u64, u64, u64) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        flush_delta_v2_internal(arg1, arg3, arg4, arg5, arg6, arg7, 0x2::tx_context::sender(arg9), arg8)
    }

    fun flush_delta_v2_internal(arg0: &mut Database, arg1: 0x1::string::String, arg2: u64, arg3: u64, arg4: vector<u8>, arg5: vector<u8>, arg6: address, arg7: &0x2::clock::Clock) : (u64, u64, u64) {
        assert!(arg2 == arg0.snapshot_seq + 1, 26);
        assert!(0x1::vector::length<u8>(&arg4) == 32, 27);
        let (v0, v1, v2, v3) = flush_delta_internal(arg0, arg1, arg3, arg5, arg6, arg7);
        assert!(v3 == arg4, 27);
        (v0, v1, v2)
    }

    public entry fun flush_delta_with_cap(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseWriteCap, arg3: 0x1::string::String, arg4: u64, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        abort 28
    }

    public entry fun flush_delta_with_roles(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: 0x1::string::String, arg4: u64, arg5: vector<u8>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        abort 28
    }

    public fun flush_delta_with_roles_v2(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: 0x1::string::String, arg4: u64, arg5: u64, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) : (u64, u64, u64) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(!is_cap_only_compaction(arg1), 29);
        assert_registry_linked(arg1, arg2);
        let v0 = 0x2::tx_context::sender(arg9);
        assert!(can_admin(arg1, arg2, v0), 5);
        flush_delta_v2_internal(arg1, arg3, arg4, arg5, arg6, arg7, v0, arg8)
    }

    public entry fun flush_snapshot(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        assert!(arg4 >= arg1.base_snapshot_seq && arg4 <= arg1.head_seq, 8);
        let v0 = retain_cache_after_seq(arg1, arg4);
        retain_deltas_after_seq(arg1, arg4);
        arg1.walrus_blob_id = arg3;
        arg1.base_snapshot_seq = arg4;
        if (arg4 > arg1.snapshot_seq) {
            arg1.snapshot_seq = arg4;
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg5);
        let v1 = CacheFlushed{
            database_id         : 0x2::object::uid_to_inner(&arg1.id),
            new_blob_id         : arg3,
            compacted_up_to_seq : arg4,
            operations_flushed  : v0,
            flushed_by          : 0x2::tx_context::sender(arg6),
        };
        0x2::event::emit<CacheFlushed>(v1);
    }

    public fun get_app_id(arg0: &Database) : &0x1::option::Option<address> {
        &arg0.app_id
    }

    public fun get_base_snapshot_seq(arg0: &Database) : u64 {
        arg0.base_snapshot_seq
    }

    public fun get_blob_id(arg0: &Database) : &0x1::string::String {
        &arg0.walrus_blob_id
    }

    public fun get_cache(arg0: &Database) : &vector<EncryptedOperation> {
        &arg0.cache
    }

    public fun get_cache_size(arg0: &Database) : u64 {
        arg0.cache_size
    }

    public fun get_cap_revocation_floor(arg0: &Database, arg1: address) : u64 {
        if (0x2::table::contains<address, u64>(&arg0.cap_revocations, arg1)) {
            *0x2::table::borrow<address, u64>(&arg0.cap_revocations, arg1)
        } else {
            0
        }
    }

    public fun get_created_at(arg0: &Database) : u64 {
        arg0.created_at
    }

    public fun get_default_policy_id(arg0: &Database) : &0x1::option::Option<0x1::string::String> {
        &arg0.default_policy_id
    }

    public fun get_delegation_principal_revocation_floor(arg0: &Database, arg1: u64, arg2: address) : u64 {
        let v0 = DelegationPrincipalRevokeKey{
            delegation_id : arg1,
            principal     : arg2,
        };
        if (0x2::dynamic_field::exists<DelegationPrincipalRevokeKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<DelegationPrincipalRevokeKey, u64>(&arg0.id, v0)
        } else {
            0
        }
    }

    public fun get_delegation_seq(arg0: &Database) : u64 {
        let v0 = DelegationSeqKey{dummy_field: false};
        if (0x2::dynamic_field::exists<DelegationSeqKey>(&arg0.id, v0)) {
            let v2 = DelegationSeqKey{dummy_field: false};
            *0x2::dynamic_field::borrow<DelegationSeqKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun get_delta_blobs(arg0: &Database) : &vector<DeltaBlob> {
        &arg0.delta_blobs
    }

    public fun get_description(arg0: &Database) : &0x1::string::String {
        &arg0.description
    }

    public fun get_forked_from(arg0: &Database) : &0x1::option::Option<0x2::object::ID> {
        &arg0.forked_from
    }

    public fun get_head_seq(arg0: &Database) : u64 {
        arg0.head_seq
    }

    public fun get_id(arg0: &Database) : 0x2::object::ID {
        0x2::object::uid_to_inner(&arg0.id)
    }

    public fun get_key_epoch(arg0: &Database) : u64 {
        arg0.key_epoch
    }

    public fun get_max_cache_size(arg0: &Database) : u64 {
        arg0.max_cache_size
    }

    public fun get_migration_status(arg0: &Database) : u8 {
        arg0.migration_status
    }

    public fun get_name(arg0: &Database) : &0x1::string::String {
        &arg0.name
    }

    public fun get_next_cap_serial(arg0: &Database) : u64 {
        arg0.next_cap_serial
    }

    public fun get_owner(arg0: &Database) : address {
        arg0.owner
    }

    public fun get_pending_migration_id(arg0: &Database) : &0x1::option::Option<0x2::object::ID> {
        &arg0.pending_migration_id
    }

    public fun get_policy(arg0: &Database, arg1: &0x1::string::String) : &SealPolicy {
        assert!(0x2::table::contains<0x1::string::String, SealPolicy>(&arg0.seal_policies, *arg1), 6);
        0x2::table::borrow<0x1::string::String, SealPolicy>(&arg0.seal_policies, *arg1)
    }

    public fun get_role_registry_id(arg0: &Database) : &0x1::option::Option<0x2::object::ID> {
        &arg0.role_registry_id
    }

    public fun get_schema_hash(arg0: &Database) : &vector<u8> {
        &arg0.schema_hash
    }

    public fun get_schema_version(arg0: &Database) : u64 {
        arg0.schema_version
    }

    public fun get_snapshot_seq(arg0: &Database) : u64 {
        arg0.snapshot_seq
    }

    public fun get_table_seq(arg0: &Database, arg1: &0x1::string::String) : u64 {
        if (0x2::table::contains<0x1::string::String, u64>(&arg0.table_seqs, *arg1)) {
            *0x2::table::borrow<0x1::string::String, u64>(&arg0.table_seqs, *arg1)
        } else {
            0
        }
    }

    public fun get_updated_at(arg0: &Database) : u64 {
        arg0.updated_at
    }

    public entry fun grant_write_access(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: address, arg4: vector<0x1::string::String>, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        let v1 = DatabaseWriteCap{
            id             : 0x2::object::new(arg6),
            database_id    : v0,
            principal      : arg3,
            allowed_tables : arg4,
            expires_at     : arg5,
            serial         : next_serial(arg1),
        };
        let v2 = CapHolderKey{dummy_field: false};
        0x2::dynamic_field::add<CapHolderKey, address>(&mut v1.id, v2, arg3);
        0x2::transfer::transfer<DatabaseWriteCap>(v1, arg3);
    }

    public fun has_policy(arg0: &Database, arg1: &0x1::string::String) : bool {
        0x2::table::contains<0x1::string::String, SealPolicy>(&arg0.seal_policies, *arg1)
    }

    public fun is_cache_full(arg0: &Database) : bool {
        arg0.cache_size >= arg0.max_cache_size
    }

    public fun is_cap_only_compaction(arg0: &Database) : bool {
        let v0 = CapOnlyCompactionKey{dummy_field: false};
        0x2::dynamic_field::exists_with_type<CapOnlyCompactionKey, bool>(&arg0.id, v0)
    }

    public fun is_delegation_revoked(arg0: &Database, arg1: u64) : bool {
        let v0 = DelegationRevokedKey{delegation_id: arg1};
        0x2::dynamic_field::exists<DelegationRevokedKey>(&arg0.id, v0)
    }

    fun is_reader(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg2: address) : bool {
        if (arg2 == arg0.owner) {
            return true
        };
        assert_registry_linked(arg0, arg1);
        if (0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::is_admin(arg1, arg2)) {
            true
        } else {
            let v1 = 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::get_roles(arg1, arg2);
            !0x1::vector::is_empty<0x1::string::String>(&v1)
        }
    }

    public fun is_table_owned(arg0: &Database, arg1: &0x1::string::String) : bool {
        let v0 = TableOwnerKey{table_name: *arg1};
        0x2::dynamic_field::exists_<TableOwnerKey>(&arg0.id, v0)
    }

    public fun is_table_owner<T0>(arg0: &Database, arg1: &0x1::string::String) : bool {
        let v0 = TableOwnerKey{table_name: *arg1};
        0x2::dynamic_field::exists_<TableOwnerKey>(&arg0.id, v0) && *0x2::dynamic_field::borrow<TableOwnerKey, 0x1::ascii::String>(&arg0.id, v0) == owner_type_name<T0>()
    }

    fun is_writer(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg2: address) : bool {
        if (arg2 == arg0.owner) {
            return true
        };
        assert_registry_linked(arg0, arg1);
        let v0 = 0x1::string::utf8(b"member");
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::is_admin(arg1, arg2) || 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::has_role(arg1, arg2, &v0)
    }

    public fun max_blob_id_len() : u64 {
        128
    }

    public fun max_delegation_cap_ttl_ms() : u64 {
        86400000
    }

    public fun migration_in_progress() : u8 {
        2
    }

    public fun migration_none() : u8 {
        0
    }

    public fun migration_pending() : u8 {
        1
    }

    fun mint_and_transfer_session_cap(arg0: &mut Database, arg1: address, arg2: address, arg3: vector<0x1::string::String>, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg4 > 0) {
            0x2::clock::timestamp_ms(arg5) + arg4
        } else {
            0
        };
        let v1 = 0x2::object::new(arg6);
        let v2 = 0x2::object::uid_to_inner(&arg0.id);
        let v3 = DatabaseWriteCap{
            id             : v1,
            database_id    : v2,
            principal      : arg1,
            allowed_tables : arg3,
            expires_at     : v0,
            serial         : next_serial(arg0),
        };
        let v4 = CapHolderKey{dummy_field: false};
        0x2::dynamic_field::add<CapHolderKey, address>(&mut v3.id, v4, arg2);
        let v5 = SessionCapDelegated{
            database_id     : v2,
            write_cap_id    : 0x2::object::uid_to_inner(&v1),
            principal       : arg1,
            session_address : arg2,
            expires_at      : v0,
        };
        0x2::event::emit<SessionCapDelegated>(v5);
        0x2::transfer::transfer<DatabaseWriteCap>(v3, arg2);
    }

    fun next_serial(arg0: &mut Database) : u64 {
        let v0 = arg0.next_cap_serial;
        arg0.next_cap_serial = v0 + 1;
        v0
    }

    fun next_table_seq(arg0: &mut Database, arg1: 0x1::string::String) : u64 {
        if (0x2::table::contains<0x1::string::String, u64>(&arg0.table_seqs, arg1)) {
            let v1 = 0x2::table::borrow_mut<0x1::string::String, u64>(&mut arg0.table_seqs, arg1);
            *v1 = *v1 + 1;
            *v1
        } else {
            0x2::table::add<0x1::string::String, u64>(&mut arg0.table_seqs, arg1, 1);
            1
        }
    }

    public fun op_delete() : u8 {
        3
    }

    public fun op_get_author(arg0: &EncryptedOperation) : address {
        arg0.author
    }

    public fun op_get_data(arg0: &EncryptedOperation) : &vector<u8> {
        &arg0.data
    }

    public fun op_get_operation_type(arg0: &EncryptedOperation) : u8 {
        arg0.operation_type
    }

    public fun op_get_policy_id(arg0: &EncryptedOperation) : &0x1::string::String {
        &arg0.policy_id
    }

    public fun op_get_seq(arg0: &EncryptedOperation) : u64 {
        arg0.seq
    }

    public fun op_get_table_name(arg0: &EncryptedOperation) : &0x1::string::String {
        &arg0.table_name
    }

    public fun op_get_table_seq(arg0: &EncryptedOperation) : u64 {
        arg0.table_seq
    }

    public fun op_get_timestamp(arg0: &EncryptedOperation) : u64 {
        arg0.timestamp
    }

    public fun op_insert() : u8 {
        1
    }

    public fun op_update() : u8 {
        2
    }

    public fun owner_type_name<T0>() : 0x1::ascii::String {
        0x1::type_name::into_string(0x1::type_name::with_original_ids<T0>())
    }

    public fun policy_get_addresses(arg0: &SealPolicy) : &vector<address> {
        &arg0.addresses
    }

    public fun policy_get_id(arg0: &SealPolicy) : &0x1::string::String {
        &arg0.policy_id
    }

    public fun policy_get_roles(arg0: &SealPolicy) : &vector<0x1::string::String> {
        &arg0.roles
    }

    public fun policy_get_row_filter(arg0: &SealPolicy) : &0x1::option::Option<0x1::string::String> {
        &arg0.row_filter
    }

    fun read_identity(arg0: &Database, arg1: &vector<u8>, arg2: u64, arg3: u64) : u64 {
        let v0 = 0x2::object::uid_to_bytes(&arg0.id);
        let v1 = 0;
        while (v1 < 32) {
            assert!(*0x1::vector::borrow<u8>(arg1, arg2 + v1) == *0x1::vector::borrow<u8>(&v0, v1), arg3);
            v1 = v1 + 1;
        };
        let v2 = 0;
        let v3 = 0;
        while (v3 < 8) {
            v2 = v2 | (*0x1::vector::borrow<u8>(arg1, arg2 + 32 + (v3 as u64)) as u64) << 8 * v3;
            v3 = v3 + 1;
        };
        v2
    }

    public fun registry_is_linked(arg0: &Database, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry) : bool {
        0x1::option::is_some<0x2::object::ID>(&arg0.role_registry_id) && *0x1::option::borrow<0x2::object::ID>(&arg0.role_registry_id) == 0x2::object::id<0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry>(arg1)
    }

    public entry fun remove_member(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: &mut 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg4: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistryCap, arg5: address, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        assert_registry_linked(arg1, arg3);
        assert!(arg5 != arg1.owner, 5);
        let v0 = 0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::get_roles(arg3, arg5);
        if (!0x1::vector::is_empty<0x1::string::String>(&v0)) {
            0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::revoke_all_roles(arg0, arg3, arg4, arg5, arg6, arg7);
        };
        if (0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::is_admin(arg3, arg5)) {
            0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::remove_admin(arg0, arg3, arg4, arg5, arg6, arg7);
        };
        revoke_principal_caps_internal(arg1, arg5, arg6);
        rotate_key_epoch_internal(arg1, 0x2::tx_context::sender(arg7), arg6);
        let v1 = MemberRemoved{
            database_id   : 0x2::object::uid_to_inner(&arg1.id),
            member        : arg5,
            new_key_epoch : arg1.key_epoch,
            removed_by    : 0x2::tx_context::sender(arg7),
        };
        0x2::event::emit_authenticated<MemberRemoved>(v1);
    }

    public(friend) fun restore_writer() : RestoreWriter {
        RestoreWriter{dummy_field: false}
    }

    fun retain_cache_after_seq(arg0: &mut Database, arg1: u64) : u64 {
        let v0 = 0x1::vector::empty<EncryptedOperation>();
        let v1 = 0;
        let v2 = arg0.cache;
        arg0.cache = 0x1::vector::empty<EncryptedOperation>();
        0x1::vector::reverse<EncryptedOperation>(&mut v2);
        let v3 = 0;
        while (v3 < 0x1::vector::length<EncryptedOperation>(&v2)) {
            let v4 = 0x1::vector::pop_back<EncryptedOperation>(&mut v2);
            if (v4.seq > arg1) {
                0x1::vector::push_back<EncryptedOperation>(&mut v0, v4);
            } else {
                v1 = v1 + 1;
            };
            v3 = v3 + 1;
        };
        0x1::vector::destroy_empty<EncryptedOperation>(v2);
        arg0.cache_size = 0x1::vector::length<EncryptedOperation>(&v0);
        arg0.cache = v0;
        v1
    }

    fun retain_deltas_after_seq(arg0: &mut Database, arg1: u64) {
        let v0 = 0x1::vector::empty<DeltaBlob>();
        let v1 = arg0.delta_blobs;
        arg0.delta_blobs = 0x1::vector::empty<DeltaBlob>();
        0x1::vector::reverse<DeltaBlob>(&mut v1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<DeltaBlob>(&v1)) {
            let v3 = 0x1::vector::pop_back<DeltaBlob>(&mut v1);
            if (v3.end_seq > arg1) {
                0x1::vector::push_back<DeltaBlob>(&mut v0, v3);
            } else {
                let v4 = DeltaDigestKey{end_seq: v3.end_seq};
                0x2::dynamic_field::remove_if_exists<DeltaDigestKey, DeltaSeal>(&mut arg0.id, v4);
            };
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<DeltaBlob>(v1);
        arg0.delta_blobs = v0;
    }

    public entry fun revoke_decrypt_delegation(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        assert!(arg2.database_id == v0, 1);
        assert!(arg3 > 0 && arg3 <= get_delegation_seq(arg1), 5);
        let v1 = DelegationRevokedKey{delegation_id: arg3};
        if (!0x2::dynamic_field::exists<DelegationRevokedKey>(&arg1.id, v1)) {
            0x2::dynamic_field::add<DelegationRevokedKey, bool>(&mut arg1.id, v1, true);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v2 = DecryptDelegationRevoked{
            database_id   : v0,
            delegation_id : arg3,
            revoked_by    : 0x2::tx_context::sender(arg5),
        };
        0x2::event::emit_authenticated<DecryptDelegationRevoked>(v2);
    }

    public entry fun revoke_delegation_principal_caps(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseDecryptDelegationCap, arg3: address, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        assert!(arg2.database_id == v0, 5);
        let v1 = arg1.next_cap_serial;
        let v2 = DelegationPrincipalRevokeKey{
            delegation_id : arg2.delegation_id,
            principal     : arg3,
        };
        if (0x2::dynamic_field::exists<DelegationPrincipalRevokeKey>(&arg1.id, v2)) {
            *0x2::dynamic_field::borrow_mut<DelegationPrincipalRevokeKey, u64>(&mut arg1.id, v2) = v1;
        } else {
            0x2::dynamic_field::add<DelegationPrincipalRevokeKey, u64>(&mut arg1.id, v2, v1);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v3 = DelegationPrincipalCapsRevoked{
            database_id          : v0,
            delegation_id        : arg2.delegation_id,
            principal            : arg3,
            revoked_below_serial : v1,
        };
        0x2::event::emit_authenticated<DelegationPrincipalCapsRevoked>(v3);
    }

    public entry fun revoke_principal_caps(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: address, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        revoke_principal_caps_internal(arg1, arg3, arg4);
    }

    fun revoke_principal_caps_internal(arg0: &mut Database, arg1: address, arg2: &0x2::clock::Clock) {
        let v0 = arg0.next_cap_serial;
        if (0x2::table::contains<address, u64>(&arg0.cap_revocations, arg1)) {
            *0x2::table::borrow_mut<address, u64>(&mut arg0.cap_revocations, arg1) = v0;
        } else {
            0x2::table::add<address, u64>(&mut arg0.cap_revocations, arg1, v0);
        };
        arg0.updated_at = 0x2::clock::timestamp_ms(arg2);
        let v1 = PrincipalCapsRevoked{
            database_id          : 0x2::object::uid_to_inner(&arg0.id),
            principal            : arg1,
            revoked_below_serial : v0,
        };
        0x2::event::emit_authenticated<PrincipalCapsRevoked>(v1);
    }

    public entry fun revoke_write_cap(arg0: DatabaseWriteCap) {
        let DatabaseWriteCap {
            id             : v0,
            database_id    : _,
            principal      : _,
            allowed_tables : _,
            expires_at     : _,
            serial         : _,
        } = arg0;
        let v6 = v0;
        let v7 = CapHolderKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapHolderKey>(&v6, v7)) {
            let v8 = CapHolderKey{dummy_field: false};
            0x2::dynamic_field::remove<CapHolderKey, address>(&mut v6, v8);
        };
        let v9 = CapDelegationKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapDelegationKey>(&v6, v9)) {
            let v10 = CapDelegationKey{dummy_field: false};
            0x2::dynamic_field::remove<CapDelegationKey, u64>(&mut v6, v10);
        };
        0x2::object::delete(v6);
    }

    public entry fun rollup_deltas(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: u64, arg4: u64, arg5: 0x1::string::String, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        rollup_deltas_internal(arg1, arg3, arg4, arg5, arg6, 0x2::tx_context::sender(arg8), arg7);
    }

    fun rollup_deltas_internal(arg0: &mut Database, arg1: u64, arg2: u64, arg3: 0x1::string::String, arg4: vector<u8>, arg5: address, arg6: &0x2::clock::Clock) {
        assert_valid_blob_id(&arg3);
        assert!(arg1 > 0 && arg1 < arg2, 18);
        let v0 = arg0.delta_blobs;
        let v1 = 0x1::vector::empty<DeltaBlob>();
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        let v5 = 0x1::vector::empty<u8>();
        let v6 = 0x1::vector::empty<u8>();
        let v7 = false;
        let v8 = 0x2::clock::timestamp_ms(arg6);
        let v9 = 0;
        while (v9 < 0x1::vector::length<DeltaBlob>(&v0)) {
            let v10 = *0x1::vector::borrow<DeltaBlob>(&v0, v9);
            if (v10.end_seq < arg1 || v10.start_seq > arg2) {
                0x1::vector::push_back<DeltaBlob>(&mut v1, v10);
            } else {
                assert!(v10.end_seq <= arg2, 18);
                let v11 = DeltaDigestKey{end_seq: v10.end_seq};
                assert!(0x2::dynamic_field::exists_with_type<DeltaDigestKey, DeltaSeal>(&arg0.id, v11), 18);
                let v12 = 0x2::dynamic_field::remove<DeltaDigestKey, DeltaSeal>(&mut arg0.id, v11);
                if (v3 == 0) {
                    assert!(v10.start_seq == arg1, 18);
                    v5 = v12.start;
                } else {
                    assert!(v10.start_seq == v4 + 1, 18);
                    assert!(v12.start == v6, 18);
                };
                v6 = v12.end;
                v4 = v10.end_seq;
                let v13 = v2 + v10.ops_count;
                v2 = v13;
                v3 = v3 + 1;
                if (v10.end_seq == arg2) {
                    let v14 = DeltaBlob{
                        blob_id    : arg3,
                        start_seq  : arg1,
                        end_seq    : arg2,
                        ops_count  : v13,
                        checksum   : arg4,
                        created_at : v8,
                        author     : arg5,
                    };
                    0x1::vector::push_back<DeltaBlob>(&mut v1, v14);
                    v7 = true;
                };
            };
            v9 = v9 + 1;
        };
        assert!(v7 && v3 >= 2, 18);
        arg0.delta_blobs = v1;
        arg0.updated_at = v8;
        let v15 = DeltaDigestKey{end_seq: arg2};
        let v16 = DeltaSeal{
            start : v5,
            end   : v6,
        };
        0x2::dynamic_field::add<DeltaDigestKey, DeltaSeal>(&mut arg0.id, v15, v16);
        let v17 = DeltasRolledUp{
            database_id   : 0x2::object::uid_to_inner(&arg0.id),
            start_seq     : arg1,
            end_seq       : arg2,
            deltas        : v3,
            delta_blob_id : arg3,
            rolled_up_by  : arg5,
        };
        0x2::event::emit<DeltasRolledUp>(v17);
    }

    public entry fun rollup_deltas_with_roles(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg3: u64, arg4: u64, arg5: 0x1::string::String, arg6: vector<u8>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(!is_cap_only_compaction(arg1), 29);
        assert_registry_linked(arg1, arg2);
        let v0 = 0x2::tx_context::sender(arg8);
        assert!(can_admin(arg1, arg2, v0), 5);
        rollup_deltas_internal(arg1, arg3, arg4, arg5, arg6, v0, arg7);
    }

    public entry fun rotate_key_epoch(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        rotate_key_epoch_internal(arg1, 0x2::tx_context::sender(arg4), arg3);
    }

    fun rotate_key_epoch_internal(arg0: &mut Database, arg1: address, arg2: &0x2::clock::Clock) {
        arg0.key_epoch = arg0.key_epoch + 1;
        arg0.updated_at = 0x2::clock::timestamp_ms(arg2);
        let v0 = KeyEpochRotated{
            database_id : 0x2::object::uid_to_inner(&arg0.id),
            new_epoch   : arg0.key_epoch,
            rotated_by  : arg1,
        };
        0x2::event::emit_authenticated<KeyEpochRotated>(v0);
    }

    entry fun seal_approve(arg0: vector<u8>, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg2: &Database, arg3: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg1);
        check_seal_identity(&arg0, arg2);
        assert!(0x2::tx_context::sender(arg3) == arg2.owner, 5);
    }

    entry fun seal_approve_with_roles(arg0: vector<u8>, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg2: &Database, arg3: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::roles::RoleRegistry, arg4: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg1);
        check_seal_identity(&arg0, arg2);
        assert!(is_reader(arg2, arg3, 0x2::tx_context::sender(arg4)), 5);
    }

    entry fun seal_approve_with_write_cap(arg0: vector<u8>, arg1: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg2: &Database, arg3: &DatabaseWriteCap, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg1);
        check_seal_identity(&arg0, arg2);
        verify_write_cap_internal(arg2, arg3, arg4);
        assert_cap_holder(arg3, 0x2::tx_context::sender(arg5));
    }

    public fun seal_end(arg0: &DeltaSeal) : &vector<u8> {
        &arg0.end
    }

    fun seal_package_bytes() : vector<u8> {
        0x2::address::to_bytes(0x1::type_name::original_id<Database>())
    }

    public fun seal_start(arg0: &DeltaSeal) : &vector<u8> {
        &arg0.start
    }

    public fun set_cap_only_compaction(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        assert!(arg2.database_id == v0, 1);
        let v1 = CapOnlyCompactionKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<CapOnlyCompactionKey, bool>(&arg1.id, v1)) {
            return
        };
        let v2 = CapOnlyCompactionKey{dummy_field: false};
        0x2::dynamic_field::add<CapOnlyCompactionKey, bool>(&mut arg1.id, v2, true);
        let v3 = CapOnlyCompactionSet{database_id: v0};
        0x2::event::emit_authenticated<CapOnlyCompactionSet>(v3);
    }

    public entry fun set_default_policy(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        arg1.default_policy_id = 0x1::option::some<0x1::string::String>(arg3);
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
    }

    public entry fun set_policy(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<0x1::string::String>, arg6: vector<address>, arg7: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = SealPolicy{
            policy_id  : arg4,
            roles      : arg5,
            addresses  : arg6,
            row_filter : 0x1::option::none<0x1::string::String>(),
        };
        if (0x2::table::contains<0x1::string::String, SealPolicy>(&arg1.seal_policies, arg3)) {
            *0x2::table::borrow_mut<0x1::string::String, SealPolicy>(&mut arg1.seal_policies, arg3) = v0;
        } else {
            0x2::table::add<0x1::string::String, SealPolicy>(&mut arg1.seal_policies, arg3, v0);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg7);
        let v1 = PolicyUpdated{
            database_id : 0x2::object::uid_to_inner(&arg1.id),
            policy_id   : arg4,
            table_name  : arg3,
        };
        0x2::event::emit_authenticated<PolicyUpdated>(v1);
    }

    public entry fun set_role_registry(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        arg1.role_registry_id = 0x1::option::some<0x2::object::ID>(arg3);
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
    }

    public entry fun set_row_policy(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<0x1::string::String>, arg6: vector<address>, arg7: 0x1::string::String, arg8: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = SealPolicy{
            policy_id  : arg4,
            roles      : arg5,
            addresses  : arg6,
            row_filter : 0x1::option::some<0x1::string::String>(arg7),
        };
        if (0x2::table::contains<0x1::string::String, SealPolicy>(&arg1.seal_policies, arg3)) {
            *0x2::table::borrow_mut<0x1::string::String, SealPolicy>(&mut arg1.seal_policies, arg3) = v0;
        } else {
            0x2::table::add<0x1::string::String, SealPolicy>(&mut arg1.seal_policies, arg3, v0);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg8);
        let v1 = PolicyUpdated{
            database_id : 0x2::object::uid_to_inner(&arg1.id),
            policy_id   : arg4,
            table_name  : arg3,
        };
        0x2::event::emit_authenticated<PolicyUpdated>(v1);
    }

    public fun set_table_owner(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: 0x1::string::String, arg4: 0x1::ascii::String, arg5: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = b"sys_restore_commits";
        assert!(0x1::string::as_bytes(&arg3) != &v0, 24);
        let v1 = TableOwnerKey{table_name: arg3};
        if (0x2::dynamic_field::exists_<TableOwnerKey>(&arg1.id, v1)) {
            *0x2::dynamic_field::borrow_mut<TableOwnerKey, 0x1::ascii::String>(&mut arg1.id, v1) = arg4;
        } else {
            0x2::dynamic_field::add<TableOwnerKey, 0x1::ascii::String>(&mut arg1.id, v1, arg4);
        };
        arg1.updated_at = 0x2::clock::timestamp_ms(arg5);
        let v2 = TableOwnerSet{
            database_id : 0x2::object::uid_to_inner(&arg1.id),
            table_name  : arg3,
            owner       : arg4,
        };
        0x2::event::emit_authenticated<TableOwnerSet>(v2);
    }

    public fun table_owner(arg0: &Database, arg1: &0x1::string::String) : 0x1::option::Option<0x1::ascii::String> {
        let v0 = TableOwnerKey{table_name: *arg1};
        if (0x2::dynamic_field::exists_<TableOwnerKey>(&arg0.id, v0)) {
            0x1::option::some<0x1::ascii::String>(*0x2::dynamic_field::borrow<TableOwnerKey, 0x1::ascii::String>(&arg0.id, v0))
        } else {
            0x1::option::none<0x1::ascii::String>()
        }
    }

    public fun transfer_database_ownership(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: address, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        arg1.owner = arg3;
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v0 = DatabaseOwnerChanged{
            database_id : 0x2::object::uid_to_inner(&arg1.id),
            previous    : arg1.owner,
            owner       : arg3,
        };
        0x2::event::emit_authenticated<DatabaseOwnerChanged>(v0);
    }

    public(friend) fun uid(arg0: &Database) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut Database) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public entry fun update_schema(arg0: &0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::AbyssConfig, arg1: &mut Database, arg2: &DatabaseOwnerCap, arg3: vector<u8>, arg4: &0x2::clock::Clock) {
        0x7c70003e8768215d65242a68b0f1660d9e75205020cd48c2f31c10f7a036a76b::gate::check(arg0);
        assert!(arg2.database_id == 0x2::object::uid_to_inner(&arg1.id), 1);
        let v0 = arg1.schema_version;
        arg1.schema_version = v0 + 1;
        arg1.schema_hash = arg3;
        arg1.updated_at = 0x2::clock::timestamp_ms(arg4);
        let v1 = SchemaUpdated{
            database_id : 0x2::object::uid_to_inner(&arg1.id),
            old_version : v0,
            new_version : arg1.schema_version,
            new_hash    : arg3,
        };
        0x2::event::emit<SchemaUpdated>(v1);
    }

    fun verify_write_cap_internal(arg0: &Database, arg1: &DatabaseWriteCap, arg2: &0x2::clock::Clock) {
        assert!(arg1.database_id == 0x2::object::uid_to_inner(&arg0.id), 5);
        if (arg1.expires_at > 0) {
            assert!(0x2::clock::timestamp_ms(arg2) < arg1.expires_at, 5);
        };
        if (0x2::table::contains<address, u64>(&arg0.cap_revocations, arg1.principal)) {
            assert!(arg1.serial >= *0x2::table::borrow<address, u64>(&arg0.cap_revocations, arg1.principal), 5);
        };
        let v0 = CapDelegationKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapDelegationKey>(&arg1.id, v0)) {
            let v1 = CapDelegationKey{dummy_field: false};
            let v2 = *0x2::dynamic_field::borrow<CapDelegationKey, u64>(&arg1.id, v1);
            assert!(!is_delegation_revoked(arg0, v2), 5);
            let v3 = DelegationPrincipalRevokeKey{
                delegation_id : v2,
                principal     : arg1.principal,
            };
            if (0x2::dynamic_field::exists<DelegationPrincipalRevokeKey>(&arg0.id, v3)) {
                assert!(arg1.serial >= *0x2::dynamic_field::borrow<DelegationPrincipalRevokeKey, u64>(&arg0.id, v3), 5);
            };
        };
    }

    fun verify_write_cap_table(arg0: &DatabaseWriteCap, arg1: &0x1::string::String) {
        let v0 = &arg0.allowed_tables;
        if (!0x1::vector::is_empty<0x1::string::String>(v0)) {
            assert!(0x1::vector::contains<0x1::string::String>(v0, arg1), 5);
        };
    }

    public fun write_cap_get_allowed_tables(arg0: &DatabaseWriteCap) : &vector<0x1::string::String> {
        &arg0.allowed_tables
    }

    public fun write_cap_get_database_id(arg0: &DatabaseWriteCap) : 0x2::object::ID {
        arg0.database_id
    }

    public fun write_cap_get_delegation_id(arg0: &DatabaseWriteCap) : 0x1::option::Option<u64> {
        let v0 = CapDelegationKey{dummy_field: false};
        if (0x2::dynamic_field::exists<CapDelegationKey>(&arg0.id, v0)) {
            let v2 = CapDelegationKey{dummy_field: false};
            0x1::option::some<u64>(*0x2::dynamic_field::borrow<CapDelegationKey, u64>(&arg0.id, v2))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun write_cap_get_expires_at(arg0: &DatabaseWriteCap) : u64 {
        arg0.expires_at
    }

    public fun write_cap_get_principal(arg0: &DatabaseWriteCap) : address {
        arg0.principal
    }

    public fun write_cap_get_serial(arg0: &DatabaseWriteCap) : u64 {
        arg0.serial
    }

    // decompiled from Move bytecode v7
}

