module 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::workspace_pass {
    struct WorkspacePass has key {
        id: 0x2::object::UID,
        group_id: 0x2::object::ID,
        project_id: 0x2::object::ID,
    }

    struct WorkspaceCreated has copy, drop {
        group_id: 0x2::object::ID,
        project_id: 0x2::object::ID,
        app_id: 0x2::object::ID,
        owner: address,
    }

    struct PassIssued has copy, drop {
        group_id: 0x2::object::ID,
        project_id: 0x2::object::ID,
        recipient: address,
        by: address,
    }

    public(friend) entry fun add_pass(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::check_current(arg1);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_id(arg2) == 0x1::option::some<0x2::object::ID>(0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::app_id(arg1)), 2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg5, arg6, arg7);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg2, arg3, arg4, v0), 3);
        send_pass(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2), 0x2::object::id<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project>(arg1), v0, v0, arg7);
    }

    public(friend) entry fun create_workspace(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg3: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project, arg4: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg5: 0x1::string::String, arg6: bool, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg2);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::check_current(arg3);
        assert!(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg4) == 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::app_id(arg3), 1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg7, arg8, arg9);
        let v1 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::create_managed_for_app_with_witness<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness::MorphingWitness>(0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness::w(), arg0, arg1, arg4, arg5, arg6, arg7, arg8, arg9);
        let v2 = 0x2::object::id<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project>(arg3);
        send_pass(v1, v2, v0, v0, arg9);
        let v3 = WorkspaceCreated{
            group_id   : v1,
            project_id : v2,
            app_id     : 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg4),
            owner      : v0,
        };
        0x2::event::emit_authenticated<WorkspaceCreated>(v3);
        v1
    }

    public(friend) entry fun discard_pass(arg0: WorkspacePass) {
        let WorkspacePass {
            id         : v0,
            group_id   : _,
            project_id : _,
        } = arg0;
        0x2::object::delete(v0);
    }

    public fun group_id(arg0: &WorkspacePass) : 0x2::object::ID {
        arg0.group_id
    }

    public(friend) entry fun issue_pass(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::check_current(arg1);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_id(arg2) == 0x1::option::some<0x2::object::ID>(0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::app_id(arg1)), 2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg6, arg7, arg8);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg2, arg3, arg4, v0), 4);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg2, arg3, arg4, arg5), 3);
        send_pass(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg2), 0x2::object::id<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project>(arg1), arg5, v0, arg8);
    }

    public fun project_id(arg0: &WorkspacePass) : 0x2::object::ID {
        arg0.project_id
    }

    fun send_pass(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: address, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = WorkspacePass{
            id         : 0x2::object::new(arg4),
            group_id   : arg0,
            project_id : arg1,
        };
        0x2::transfer::transfer<WorkspacePass>(v0, arg2);
        let v1 = PassIssued{
            group_id   : arg0,
            project_id : arg1,
            recipient  : arg2,
            by         : arg3,
        };
        0x2::event::emit_authenticated<PassIssued>(v1);
    }

    // decompiled from Move bytecode v7
}

