module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group_system {
    struct AgentStarterSet has copy, drop {
        group_id: 0x2::object::ID,
        slug: 0x1::string::String,
        on: bool,
        daily_runs: u64,
        by: address,
    }

    struct AgentStartCounted has copy, drop {
        group_id: 0x2::object::ID,
        slug: 0x1::string::String,
        day: u64,
        runs: u64,
        enclave: address,
    }

    struct RowsShared has copy, drop {
        group_id: 0x2::object::ID,
        by: address,
        rows: u64,
    }

    struct RowsTakenDown has copy, drop {
        group_id: 0x2::object::ID,
        by: address,
        rows: u64,
    }

    fun assert_rows(arg0: &vector<u8>, arg1: &vector<vector<u8>>) : u64 {
        let v0 = 0x1::vector::length<vector<u8>>(arg1);
        assert!(0x1::vector::length<u8>(arg0) == v0, 5);
        assert!(v0 <= 64, 6);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            let v2 = 0x1::vector::borrow<u8>(arg0, v1);
            assert!(*v2 >= 1 && *v2 <= 3, 11);
            v1 = v1 + 1;
        };
        v0
    }

    public fun audit_table() : 0x1::string::String {
        0x1::string::utf8(b"sys_agent_audit")
    }

    public fun conversations_table() : 0x1::string::String {
        0x1::string::utf8(b"sys_agent_conversations")
    }

    fun count_start(arg0: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: 0x1::string::String, arg2: address, arg3: &0x2::clock::Clock) {
        assert!(!0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_bundle_disabled(arg0, &arg1), 1);
        let v0 = daily_runs(arg0, &arg1);
        assert!(0x1::option::is_some<u64>(&v0), 1);
        let v1 = day_of(0x2::clock::timestamp_ms(arg3));
        let v2 = starts_on(arg0, &arg1, v1) + 1;
        assert!(v2 <= 0x1::option::destroy_some<u64>(v0), 2);
        let v3 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::start_counts_mut(arg0);
        if (0x2::vec_map::contains<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v3, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v3, &arg1);
        };
        0x2::vec_map::insert<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v3, arg1, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::new_day_count(v1, v2));
        let v6 = AgentStartCounted{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg0),
            slug     : arg1,
            day      : v1,
            runs     : v2,
            enclave  : arg2,
        };
        0x2::event::emit_authenticated<AgentStartCounted>(v6);
    }

    public fun daily_runs(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x1::string::String) : 0x1::option::Option<u64> {
        0x2::vec_map::try_get<0x1::string::String, u64>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_starters(arg0), arg1)
    }

    public fun day_of(arg0: u64) : u64 {
        arg0 / 86400000
    }

    public fun max_records() : u64 {
        64
    }

    public fun set_agent_starter(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: 0x1::string::String, arg6: bool, arg7: u64, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg2, arg3, arg4), 12);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg8, arg9, arg10);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg3, arg4, v0), 3);
        if (arg6) {
            assert!(0x1::string::length(&arg5) >= 2 && 0x1::string::length(&arg5) <= 32, 9);
            assert!(arg7 > 0, 8);
            let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_starters_mut(arg2);
            if (0x2::vec_map::contains<0x1::string::String, u64>(v1, &arg5)) {
                *0x2::vec_map::get_mut<0x1::string::String, u64>(v1, &arg5) = arg7;
            } else {
                assert!(0x2::vec_map::length<0x1::string::String, u64>(v1) < 32, 7);
                0x2::vec_map::insert<0x1::string::String, u64>(v1, arg5, arg7);
            };
        } else {
            let v2 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_starters_mut(arg2);
            if (0x2::vec_map::contains<0x1::string::String, u64>(v2, &arg5)) {
                let (_, _) = 0x2::vec_map::remove<0x1::string::String, u64>(v2, &arg5);
            };
            let v5 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::start_counts_mut(arg2);
            if (0x2::vec_map::contains<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v5, &arg5)) {
                let (_, _) = 0x2::vec_map::remove<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v5, &arg5);
            };
        };
        let v8 = if (arg6) {
            arg7
        } else {
            0
        };
        let v9 = AgentStarterSet{
            group_id   : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            slug       : arg5,
            on         : arg6,
            daily_runs : v8,
            by         : v0,
        };
        0x2::event::emit_authenticated<AgentStarterSet>(v9);
    }

    public fun share_rows(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: vector<u8>, arg6: vector<vector<u8>>, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg2, arg3, arg4), 12);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg7, arg8, arg9);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_writer(arg2, arg3, arg4, v0), 10);
        let v1 = assert_rows(&arg5, &arg6);
        if (v1 == 0) {
            return
        };
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::write_system(arg0, arg2, arg3, 0x1::string::utf8(b"sys_agent_conversations"), arg5, arg6, arg8, arg9);
        let v2 = RowsShared{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            by       : v0,
            rows     : v1,
        };
        0x2::event::emit_authenticated<RowsShared>(v2);
    }

    public fun starts_on(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x1::string::String, arg2: u64) : u64 {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::start_counts(arg0);
        if (!0x2::vec_map::contains<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v0, arg1)) {
            return 0
        };
        let v1 = 0x2::vec_map::get<0x1::string::String, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::DayCount>(v0, arg1);
        if (0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::day_count_day(v1) == arg2) {
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::day_count_runs(v1)
        } else {
            0
        }
    }

    public fun take_down_rows(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: vector<u8>, arg6: vector<vector<u8>>, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg2, arg3, arg4), 12);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg7, arg8, arg9);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg3, arg4, v0), 3);
        let v1 = assert_rows(&arg5, &arg6);
        if (v1 == 0) {
            return
        };
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::write_system(arg0, arg2, arg3, 0x1::string::utf8(b"sys_agent_takedowns"), arg5, arg6, arg8, arg9);
        let v2 = RowsTakenDown{
            group_id : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2),
            by       : v0,
            rows     : v1,
        };
        0x2::event::emit_authenticated<RowsTakenDown>(v2);
    }

    public fun takedowns_table() : 0x1::string::String {
        0x1::string::utf8(b"sys_agent_takedowns")
    }

    public fun write_audit(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<u8>, arg6: vector<vector<u8>>, arg7: 0x1::option::Option<0x1::string::String>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::check_current(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_managed(arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::database_id(arg2) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg3)), 12);
        let v0 = 0x2::tx_context::sender(arg9);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg2, arg4, v0, arg8), 4);
        if (0x1::option::is_some<0x1::string::String>(&arg7)) {
            count_start(arg2, 0x1::option::destroy_some<0x1::string::String>(arg7), v0, arg8);
        };
        if (assert_rows(&arg5, &arg6) > 0) {
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::write_system(arg0, arg2, arg3, 0x1::string::utf8(b"sys_agent_audit"), arg5, arg6, arg8, arg9);
        };
    }

    // decompiled from Move bytecode v7
}

