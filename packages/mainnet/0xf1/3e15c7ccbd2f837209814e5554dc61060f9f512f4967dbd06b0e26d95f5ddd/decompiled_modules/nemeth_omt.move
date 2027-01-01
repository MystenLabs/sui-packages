module 0xf13e15c7ccbd2f837209814e5554dc61060f9f512f4967dbd06b0e26d95f5ddd::nemeth_omt {
    struct NEMETH_OMT has drop {
        dummy_field: bool,
    }

    struct NemethOmt has drop {
        dummy_field: bool,
    }

    entry fun create_lead(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = NemethOmt{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<NemethOmt>(arg0, v0, arg2, b"leads", arg5, arg7, arg8);
    }

    fun init(arg0: NEMETH_OMT, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<NEMETH_OMT>(arg0, arg1);
    }

    entry fun insert_triage(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = NemethOmt{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<NemethOmt>(arg0, v0, arg2, b"lead_triage", arg5, arg7, arg8);
    }

    entry fun update_triage(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = NemethOmt{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_all<NemethOmt>(arg0, v0, arg2, b"lead_triage", arg5, arg7, arg8);
    }

    // decompiled from Move bytecode v7
}

