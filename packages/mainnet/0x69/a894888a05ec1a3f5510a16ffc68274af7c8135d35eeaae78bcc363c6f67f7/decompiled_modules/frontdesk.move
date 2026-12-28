module 0x6843887504c50a742c489e7cafc2f465ed8dafaa1947feb796e15ae68053107b::frontdesk {
    struct FRONTDESK has drop {
        dummy_field: bool,
    }

    struct Frontdesk has drop {
        dummy_field: bool,
    }

    entry fun add_client_note(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<Frontdesk>(arg0, v0, arg2, b"client_notes", arg5, arg7, arg8);
    }

    entry fun admin_delete_client(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_admin(arg1, arg2, arg3, arg6, arg7, arg8);
        let v0 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_all<Frontdesk>(arg0, v0, arg2, b"clients", arg5, arg7, arg8);
    }

    entry fun admin_delete_service(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_admin(arg1, arg2, arg3, arg6, arg7, arg8);
        let v0 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_all<Frontdesk>(arg0, v0, arg2, b"services", arg5, arg7, arg8);
    }

    entry fun admin_save_service(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_admin(arg1, arg2, arg3, arg7, arg8, arg9);
        let (v0, v1) = same_kind(b"services", 0x1::vector::length<vector<u8>>(&arg5), arg6);
        let v2 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v2, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun admin_save_settings(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_admin(arg1, arg2, arg3, arg7, arg8, arg9);
        let (v0, v1) = same_kind(b"business_settings", 0x1::vector::length<vector<u8>>(&arg5), arg6);
        let v2 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v2, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun create_booking_request(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<Frontdesk>(arg0, v0, arg2, b"booking_requests", arg5, arg7, arg8);
    }

    entry fun decide_booking(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg8, arg9, arg10);
        let v0 = 0x1::vector::length<vector<u8>>(&arg5);
        assert!(0x1::vector::length<u8>(&arg6) == v0 && 0x1::vector::length<u8>(&arg7) == v0, 3);
        let v1 = vector[];
        let v2 = 0;
        while (v2 < v0) {
            let v3 = *0x1::vector::borrow<u8>(&arg6, v2);
            let v4 = *0x1::vector::borrow<u8>(&arg7, v2);
            let v5 = if (v3 == 2) {
                true
            } else if (v3 == 4) {
                true
            } else {
                v3 == 6
            };
            assert!(v5, 1);
            assert!(v4 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind() || v4 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), 2);
            0x1::vector::push_back<vector<u8>>(&mut v1, table_name(v3));
            v2 = v2 + 1;
        };
        let v6 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v6, arg2, v1, arg7, arg5, arg9, arg10);
    }

    fun init(arg0: FRONTDESK, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<FRONTDESK>(arg0, arg1);
    }

    entry fun record_payment(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg1, arg2, arg3), 4);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_service(arg1, arg4, arg7, arg8);
        let v0 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_all<Frontdesk>(arg0, v0, arg2, b"payments", arg5, arg7, arg8);
    }

    fun same_kind(arg0: vector<u8>, arg1: u64, arg2: u8) : (vector<vector<u8>>, vector<u8>) {
        assert!(arg2 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind() || arg2 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), 2);
        let v0 = vector[];
        let v1 = b"";
        let v2 = 0;
        while (v2 < arg1) {
            0x1::vector::push_back<vector<u8>>(&mut v0, arg0);
            0x1::vector::push_back<u8>(&mut v1, arg2);
            v2 = v2 + 1;
        };
        (v0, v1)
    }

    entry fun save_appointment(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        let (v0, v1) = same_kind(b"appointments", 0x1::vector::length<vector<u8>>(&arg5), arg6);
        let v2 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v2, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun save_charge(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg1, arg2, arg3), 4);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_service(arg1, arg4, arg8, arg9);
        let (v0, v1) = same_kind(b"charges", 0x1::vector::length<vector<u8>>(&arg5), arg6);
        let v2 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v2, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun save_client(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        let (v0, v1) = same_kind(b"clients", 0x1::vector::length<vector<u8>>(&arg5), arg6);
        let v2 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v2, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun save_invoice(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        let (v0, v1) = same_kind(b"invoices", 0x1::vector::length<vector<u8>>(&arg5), arg6);
        let v2 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v2, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun save_invoice_with_charges(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: vector<u8>, arg7: vector<u8>, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::is_linked(arg1, arg2, arg3), 4);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_service(arg1, arg4, arg9, arg10);
        let v0 = 0x1::vector::length<vector<u8>>(&arg5);
        assert!(0x1::vector::length<u8>(&arg6) == v0 && 0x1::vector::length<u8>(&arg7) == v0, 3);
        let v1 = vector[];
        let v2 = 0;
        while (v2 < v0) {
            let v3 = *0x1::vector::borrow<u8>(&arg6, v2);
            let v4 = *0x1::vector::borrow<u8>(&arg7, v2);
            assert!(v3 == 7 || v3 == 8, 1);
            assert!(v4 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind() || v4 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), 2);
            0x1::vector::push_back<vector<u8>>(&mut v1, table_name(v3));
            v2 = v2 + 1;
        };
        let v5 = Frontdesk{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<Frontdesk>(arg0, v5, arg2, v1, arg7, arg5, arg9, arg10);
    }

    fun table_name(arg0: u8) : vector<u8> {
        if (arg0 == 0) {
            b"business_settings"
        } else if (arg0 == 1) {
            b"services"
        } else if (arg0 == 2) {
            b"clients"
        } else if (arg0 == 3) {
            b"client_notes"
        } else if (arg0 == 4) {
            b"appointments"
        } else if (arg0 == 5) {
            b"booking_requests"
        } else if (arg0 == 6) {
            b"booking_decisions"
        } else if (arg0 == 7) {
            b"invoices"
        } else {
            assert!(arg0 == 8, 1);
            b"charges"
        }
    }

    // decompiled from Move bytecode v7
}

