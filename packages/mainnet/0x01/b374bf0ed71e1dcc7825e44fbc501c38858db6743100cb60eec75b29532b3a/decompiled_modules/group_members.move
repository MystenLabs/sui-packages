module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group_members {
    struct MemberChanged has copy, drop {
        group_id: 0x2::object::ID,
        member: address,
        roles: vector<0x1::string::String>,
        by: address,
    }

    struct MemberLeft has copy, drop {
        group_id: 0x2::object::ID,
        member: address,
        removed_by: address,
    }

    struct OpenJoinSet has copy, drop {
        group_id: 0x2::object::ID,
        open_join: bool,
        by: address,
    }

    struct GroupRenamed has copy, drop {
        group_id: 0x2::object::ID,
        name: 0x1::string::String,
        by: address,
    }

    struct AccountCapsRevoked has copy, drop {
        group_id: 0x2::object::ID,
        account: address,
        by: address,
    }

    struct DeviceLockedOut has copy, drop {
        group_id: 0x2::object::ID,
        account: address,
        device: address,
        by: address,
        key_epoch: u64,
    }

    struct KeyEpochRotated has copy, drop {
        group_id: 0x2::object::ID,
        by: address,
    }

    struct DelegationRotated has copy, drop {
        group_id: 0x2::object::ID,
        by: address,
    }

    public fun action_tag_restore() : u8 {
        38
    }

    fun assert_admin(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : address {
        assert_managed_linked(arg0, arg1, arg2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg0, arg1, arg2, v0), 1);
        v0
    }

    fun assert_managed_linked(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg0);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg0, arg1, arg2), 20);
    }

    fun assert_roles(arg0: &vector<0x1::string::String>) {
        assert!(!0x1::vector::is_empty<0x1::string::String>(arg0), 7);
        let v0 = 0;
        while (v0 < 0x1::vector::length<0x1::string::String>(arg0)) {
            let v1 = 0x1::vector::borrow<0x1::string::String>(arg0, v0);
            let v2 = 0x1::string::utf8(b"admin");
            let v3 = if (v1 == &v2) {
                true
            } else {
                let v4 = 0x1::string::utf8(b"member");
                if (v1 == &v4) {
                    true
                } else {
                    let v5 = 0x1::string::utf8(b"viewer");
                    v1 == &v5
                }
            };
            assert!(v3, 7);
            let v6 = v0 + 1;
            while (v6 < 0x1::vector::length<0x1::string::String>(arg0)) {
                assert!(0x1::vector::borrow<0x1::string::String>(arg0, v6) != v1, 7);
                v6 = v6 + 1;
            };
            v0 = v0 + 1;
        };
    }

    fun assert_writer(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_managed_linked(arg0, arg1, arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_writer(arg0, arg1, arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5)), 13);
    }

    public fun commit_restore(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: u64, arg6: 0x1::string::String, arg7: vector<u8>, arg8: 0x1::string::String, arg9: vector<u8>, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        let v0 = assert_admin(arg2, arg3, arg4, arg10, arg11, arg12);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg10, v0), 30);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::restore::commit_restore_as_owner(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), v0, arg5, arg6, arg7, arg8, arg9, 0x1::string::utf8(b"policy_member"), arg11, arg12)
    }

    public fun commit_restore_with_passkey(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg6: u64, arg7: 0x1::string::String, arg8: vector<u8>, arg9: 0x1::string::String, arg10: vector<u8>, arg11: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg12: u64, arg13: u64, arg14: vector<u8>, arg15: vector<u8>, arg16: vector<u8>, arg17: vector<u8>, arg18: &0x2::clock::Clock, arg19: &0x2::tx_context::TxContext) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_managed_linked(arg2, arg3, arg4);
        let v0 = 0x1::hash::sha2_256(arg10);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg5, arg11, 38, restore_payload(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2), arg6, &arg8, &arg7, &arg9, &v0), arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg3, arg4, v1), 1);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::restore::commit_restore_as_owner(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), v1, arg6, arg7, arg8, arg9, arg10, 0x1::string::utf8(b"policy_member"), arg18, arg19)
    }

    public fun delete_restore_point(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: 0x1::string::String, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::restore::delete_restore_point_as_owner(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), assert_admin(arg2, arg3, arg4, arg6, arg7, arg8), arg5);
    }

    public fun flush_delta(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: 0x1::string::String, arg6: u64, arg7: vector<u8>, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_writer(arg2, arg3, arg4, arg8, arg9, arg10);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::flush_delta(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), arg5, arg6, arg7, arg9, arg10);
    }

    public fun issue_session_cap(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_managed_linked(arg2, arg3, arg4);
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg5, v0, arg6), 18);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg5, v0, arg6);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg2, arg3, arg4, v1), 2);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_of(arg5, v0);
        let v3 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::seal_only_table());
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegate_session_cap_as_owner(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), v1, v0, v3, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_expires_ms(&v2) - 0x2::clock::timestamp_ms(arg6), arg6, arg7);
    }

    public fun join(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_managed_linked(arg2, arg3, arg4);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_open_join(arg2), 8);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::first_synced(arg2), 31);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg5, arg6, arg7);
        assert!(!0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_read(arg3, arg4, v0), 9);
        let v1 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v1, 0x1::string::utf8(b"member"));
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::assign_roles(arg0, arg4, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_registry_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), v0, v1, arg6, arg7);
        let v2 = MemberChanged{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            member   : v0,
            roles    : v1,
            by       : v0,
        };
        0x2::event::emit_authenticated<MemberChanged>(v2);
    }

    public fun leave(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_managed_linked(arg2, arg3, arg4);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg5, arg6, arg7);
        assert!(v0 != 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg2), 10);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_read(arg3, arg4, v0), 2);
        let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::remove_member(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(v1), arg4, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_registry_cap(v1), v0, arg6, arg7);
        let v2 = MemberLeft{
            group_id   : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            member     : v0,
            removed_by : v0,
        };
        0x2::event::emit_authenticated<MemberLeft>(v2);
    }

    public fun lock_out(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_managed_linked(arg2, arg3, arg4);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg6, arg7, arg8);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_read(arg3, arg4, v0), 2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg6, arg5), 16);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_of(arg6, arg5);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_account(&v1);
        assert!(v0 == v2 || 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg3, arg4, v0), 16);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg6, arg5, arg7), 22);
        let v3 = if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_revoked(&v1)) {
            0x1::u64::min(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_revoked_ms(&v1), 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_expires_ms(&v1))
        } else {
            0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::grant_expires_ms(&v1)
        };
        let v4 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::lost_device_key(arg5);
        let v5 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::uid_mut(arg2);
        if (0x2::dynamic_field::exists<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::LostDeviceKey>(v5, v4)) {
            let v6 = 0x2::dynamic_field::borrow_mut<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::LostDeviceKey, u64>(v5, v4);
            assert!(v3 > *v6, 32);
            *v6 = 0x2::clock::timestamp_ms(arg7);
        } else {
            0x2::dynamic_field::add<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::LostDeviceKey, u64>(v5, v4, 0x2::clock::timestamp_ms(arg7));
        };
        let v7 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2));
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::revoke_principal_caps(arg0, arg3, v7, v2, arg7);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::rotate_key_epoch(arg0, arg3, v7, arg7, arg8);
        let v8 = DeviceLockedOut{
            group_id  : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            account   : v2,
            device    : arg5,
            by        : v0,
            key_epoch : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_key_epoch(arg3),
        };
        0x2::event::emit_authenticated<DeviceLockedOut>(v8);
    }

    public fun record_restore_point(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: u8, arg8: u64, arg9: vector<u8>, arg10: u64, arg11: vector<0x1::string::String>, arg12: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::restore::record_restore_point_as_owner(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), assert_admin(arg2, arg3, arg4, arg12, arg13, arg14), arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg13);
    }

    public fun remove_member(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert!(arg5 != 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg2), 11);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_read(arg3, arg4, arg5), 2);
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::remove_member(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(v0), arg4, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_registry_cap(v0), arg5, arg7, arg8);
        let v1 = MemberLeft{
            group_id   : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            member     : arg5,
            removed_by : assert_admin(arg2, arg3, arg4, arg6, arg7, arg8),
        };
        0x2::event::emit_authenticated<MemberLeft>(v1);
    }

    public fun rename(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: 0x1::string::String, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg1);
        assert!(0x1::string::length(&arg4) <= 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::max_name(), 14);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::set_name_internal(arg1, arg4);
        let v0 = GroupRenamed{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            name     : arg4,
            by       : assert_admin(arg1, arg2, arg3, arg5, arg6, arg7),
        };
        0x2::event::emit_authenticated<GroupRenamed>(v0);
    }

    public fun restore_payload(arg0: 0x2::object::ID, arg1: u64, arg2: &vector<u8>, arg3: &0x1::string::String, arg4: &0x1::string::String, arg5: &vector<u8>) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(arg5));
        v0
    }

    public fun revoke_account_caps(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_managed_linked(arg2, arg3, arg4);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg6, arg7, arg8);
        assert!(v0 == arg5 || 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg3, arg4, v0), 17);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::revoke_principal_caps(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), arg5, arg7);
        let v1 = AccountCapsRevoked{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            account  : arg5,
            by       : v0,
        };
        0x2::event::emit_authenticated<AccountCapsRevoked>(v1);
    }

    public fun rollup_deltas(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: u64, arg6: u64, arg7: 0x1::string::String, arg8: vector<u8>, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert_writer(arg2, arg3, arg4, arg9, arg10, arg11);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::rollup_deltas(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), arg5, arg6, arg7, arg8, arg10, arg11);
    }

    public fun rotate_decrypt_delegation(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        let v0 = assert_admin(arg2, arg3, arg4, arg5, arg6, arg7);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::replace_delegation_internal(arg2, 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::create_decrypt_delegation(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), 0, arg6, arg7), v0);
        let v1 = DelegationRotated{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            by       : v0,
        };
        0x2::event::emit_authenticated<DelegationRotated>(v1);
    }

    public fun rotate_key_epoch(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::rotate_key_epoch(arg0, arg3, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2)), arg6, arg7);
        let v0 = KeyEpochRotated{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            by       : assert_admin(arg2, arg3, arg4, arg5, arg6, arg7),
        };
        0x2::event::emit_authenticated<KeyEpochRotated>(v0);
    }

    public fun set_member(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: vector<0x1::string::String>, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        assert!(arg5 != 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg2), 11);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::first_synced(arg2), 31);
        assert_roles(&arg6);
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_registry_cap(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::managed_db(arg2));
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::assign_roles(arg0, arg4, v0, arg5, arg6, arg8, arg9);
        let v1 = 0x1::string::utf8(b"admin");
        let v2 = 0x1::vector::contains<0x1::string::String>(&arg6, &v1);
        let v3 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::is_admin(arg4, arg5);
        if (v2 && !v3) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::add_admin(arg0, arg4, v0, arg5, arg8, arg9);
        } else if (!v2 && v3) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::remove_admin(arg0, arg4, v0, arg5, arg8, arg9);
        };
        let v4 = MemberChanged{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            member   : arg5,
            roles    : arg6,
            by       : assert_admin(arg2, arg3, arg4, arg7, arg8, arg9),
        };
        0x2::event::emit_authenticated<MemberChanged>(v4);
    }

    public fun set_open_join(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: bool, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::set_open_join_internal(arg1, arg4);
        let v0 = OpenJoinSet{
            group_id  : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg1),
            open_join : arg4,
            by        : assert_admin(arg1, arg2, arg3, arg5, arg6, arg7),
        };
        0x2::event::emit_authenticated<OpenJoinSet>(v0);
    }

    // decompiled from Move bytecode v7
}

