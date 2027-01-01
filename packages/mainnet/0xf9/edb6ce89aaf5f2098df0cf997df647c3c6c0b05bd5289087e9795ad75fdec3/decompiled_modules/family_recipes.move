module 0xf9edb6ce89aaf5f2098df0cf997df647c3c6c0b05bd5289087e9795ad75fdec3::family_recipes {
    struct FAMILY_RECIPES has drop {
        dummy_field: bool,
    }

    struct FamilyRecipes has drop {
        dummy_field: bool,
    }

    fun assert_insert_or_update(arg0: u8) {
        assert!(arg0 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind() || arg0 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), 1);
    }

    entry fun delete_meal(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = vector[];
        let v1 = b"";
        let v2 = 0x1::vector::length<vector<u8>>(&arg5);
        assert!(v2 == 1 || v2 == 2, 2);
        let v3 = &mut v0;
        let v4 = &mut v1;
        expect(v3, v4, b"meals", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_kind(), 1);
        let v5 = &mut v0;
        let v6 = &mut v1;
        expect(v5, v6, b"recipe_photos", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_kind(), v2 - 1);
        let v7 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v7, arg2, v0, v1, arg5, arg7, arg8);
    }

    entry fun delete_purchase(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_all<FamilyRecipes>(arg0, v0, arg2, b"purchases", arg5, arg7, arg8);
    }

    fun expect(arg0: &mut vector<vector<u8>>, arg1: &mut vector<u8>, arg2: vector<u8>, arg3: u8, arg4: u64) {
        let v0 = 0;
        while (v0 < arg4) {
            0x1::vector::push_back<vector<u8>>(arg0, arg2);
            0x1::vector::push_back<u8>(arg1, arg3);
            v0 = v0 + 1;
        };
    }

    fun init(arg0: FAMILY_RECIPES, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<FAMILY_RECIPES>(arg0, arg1);
    }

    entry fun plan_week(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: u8, arg8: u8, arg9: u8, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg10, arg11, arg12);
        let v0 = vector[];
        let v1 = b"";
        let v2 = &mut v0;
        let v3 = &mut v1;
        expect(v2, v3, b"meals", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind(), (arg6 as u64));
        if (arg7 != 0) {
            assert_insert_or_update(arg7);
            let v4 = &mut v0;
            let v5 = &mut v1;
            expect(v4, v5, b"plans", arg7, 1);
        };
        let v6 = &mut v0;
        let v7 = &mut v1;
        expect(v6, v7, b"planned_recipes", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind(), (arg8 as u64));
        let v8 = &mut v0;
        let v9 = &mut v1;
        expect(v8, v9, b"grocery_items", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), (arg9 as u64));
        let v10 = 0x1::vector::length<vector<u8>>(&arg5);
        let v11 = 0x1::vector::length<vector<u8>>(&v0);
        assert!(v10 >= v11, 2);
        let v12 = &mut v0;
        let v13 = &mut v1;
        expect(v12, v13, b"grocery_items", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind(), v10 - v11);
        let v14 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v14, arg2, v0, v1, arg5, arg11, arg12);
    }

    entry fun record_purchase(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        let v0 = vector[];
        let v1 = b"";
        assert_insert_or_update(arg6);
        let v2 = 0x1::vector::length<vector<u8>>(&arg5);
        assert!(v2 == 1 || v2 > 1 && arg6 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::insert_kind(), 2);
        let v3 = &mut v0;
        let v4 = &mut v1;
        expect(v3, v4, b"purchases", arg6, 1);
        if (v2 > 1) {
            let v5 = &mut v0;
            let v6 = &mut v1;
            expect(v5, v6, b"plans", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), 1);
            let v7 = &mut v0;
            let v8 = &mut v1;
            expect(v7, v8, b"grocery_items", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), v2 - 2);
        };
        let v9 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v9, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun remove_dish(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        let v0 = vector[];
        let v1 = b"";
        let v2 = &mut v0;
        let v3 = &mut v1;
        expect(v2, v3, b"planned_recipes", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_kind(), 1);
        let v4 = &mut v0;
        let v5 = &mut v1;
        expect(v4, v5, b"grocery_items", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_kind(), (arg6 as u64));
        let v6 = 0x1::vector::length<vector<u8>>(&arg5);
        let v7 = 0x1::vector::length<vector<u8>>(&v0);
        assert!(v6 >= v7, 2);
        let v8 = &mut v0;
        let v9 = &mut v1;
        expect(v8, v9, b"grocery_items", 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_kind(), v6 - v7);
        let v10 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v10, arg2, v0, v1, arg5, arg8, arg9);
    }

    entry fun save_meal(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: u8, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg8, arg9, arg10);
        let v0 = vector[];
        let v1 = b"";
        assert_insert_or_update(arg6);
        let v2 = &mut v0;
        let v3 = &mut v1;
        expect(v2, v3, b"meals", arg6, 1);
        if (arg7 != 0) {
            assert!(arg7 <= 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_kind(), 1);
            let v4 = &mut v0;
            let v5 = &mut v1;
            expect(v4, v5, b"recipe_photos", arg7, 1);
        };
        assert!(0x1::vector::length<vector<u8>>(&arg5) == 0x1::vector::length<vector<u8>>(&v0), 2);
        let v6 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v6, arg2, v0, v1, arg5, arg9, arg10);
    }

    entry fun save_prefs(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        assert!(0x1::vector::length<vector<u8>>(&arg5) == 1, 2);
        assert_insert_or_update(arg6);
        let v0 = FamilyRecipes{dummy_field: false};
        let v1 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v1, arg6);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v0, arg2, vector[b"household_prefs"], v1, arg5, arg8, arg9);
    }

    entry fun update_dish(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_all<FamilyRecipes>(arg0, v0, arg2, b"planned_recipes", arg5, arg7, arg8);
    }

    entry fun update_grocery(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: u8, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg7, arg8, arg9);
        assert!(0x1::vector::length<vector<u8>>(&arg5) == 1, 2);
        assert!(arg6 != 0 && arg6 <= 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::delete_kind(), 1);
        let v0 = FamilyRecipes{dummy_field: false};
        let v1 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v1, arg6);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::write<FamilyRecipes>(arg0, v0, arg2, vector[b"grocery_items"], v1, arg5, arg8, arg9);
    }

    entry fun vote_meal(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: vector<vector<u8>>, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::access::assert_writer(arg1, arg2, arg3, arg4, arg6, arg7, arg8);
        let v0 = FamilyRecipes{dummy_field: false};
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app_db::update_all<FamilyRecipes>(arg0, v0, arg2, b"meals", arg5, arg7, arg8);
    }

    // decompiled from Move bytecode v7
}

