module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access {
    public fun actor(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) : address {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg0, arg1, arg2)
    }

    public fun assert_admin(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : address {
        let v0 = actor(arg3, arg4, arg5);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg0, arg1, arg2, v0), 3);
        v0
    }

    public fun assert_member(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : address {
        if (is_service(arg0, arg3, arg5, arg6)) {
            return service_sender(arg0, arg1, arg2, arg6)
        };
        let v0 = actor(arg4, arg5, arg6);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg0, arg1, arg2, v0), 1);
        v0
    }

    public fun assert_owner(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        let v0 = actor(arg1, arg2, arg3);
        assert!(v0 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::owner(arg0), 6);
        v0
    }

    public fun assert_service(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        assert!(is_service(arg0, arg1, arg2, arg3), 4);
        0x2::tx_context::sender(arg3)
    }

    public fun assert_writer(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : address {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::assert_writer(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
    }

    public fun is_group_admin(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_admin(arg0, arg1, arg2, arg3)
    }

    public fun is_group_member(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_member(arg0, arg1, arg2, arg3)
    }

    public fun is_group_writer(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_writer(arg0, arg1, arg2, arg3)
    }

    public fun is_service(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : bool {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::admits(arg0, arg1, 0x2::tx_context::sender(arg3), arg2)
    }

    fun service_sender(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x2::tx_context::TxContext) : address {
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg0, arg1, arg2), 5);
        0x2::tx_context::sender(arg3)
    }

    // decompiled from Move bytecode v7
}

