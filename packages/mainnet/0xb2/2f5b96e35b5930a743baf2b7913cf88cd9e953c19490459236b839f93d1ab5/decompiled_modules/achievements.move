module 0xb22f5b96e35b5930a743baf2b7913cf88cd9e953c19490459236b839f93d1ab5::achievements {
    struct AchievementsWitness has drop {
        dummy_field: bool,
    }

    struct AchievementRegistry has key {
        id: 0x2::object::UID,
        version: u64,
    }

    struct AchievementTypeKey has copy, drop, store {
        type_id: 0x1::string::String,
    }

    struct AchievementCriterion has copy, drop, store {
        counter: 0x1::string::String,
        op: 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Operator,
        threshold: u64,
    }

    struct AchievementTypeMeta has copy, drop, store {
        name: 0x1::string::String,
        description: 0x1::string::String,
        image_url: 0x2::url::Url,
        criterion: 0x1::option::Option<AchievementCriterion>,
        active: bool,
        created_at: u64,
    }

    struct Achievement has store, key {
        id: 0x2::object::UID,
        type_id: 0x1::string::String,
        earned_at: u64,
        evidence: vector<u8>,
        recipient_id: 0x2::object::ID,
    }

    struct AchievementTypeRegistered has copy, drop {
        type_id: 0x1::string::String,
        name: 0x1::string::String,
        has_criterion: bool,
        registered_by: address,
    }

    struct AchievementMinted has copy, drop {
        achievement_id: 0x2::object::ID,
        type_id: 0x1::string::String,
        recipient_account: 0x2::object::ID,
        earned_at: u64,
        oracle_pubkey: vector<u8>,
    }

    struct AchievementBurned has copy, drop {
        achievement_id: 0x2::object::ID,
        type_id: 0x1::string::String,
        recipient_account: 0x2::object::ID,
        burned_by: address,
        reason: 0x1::string::String,
    }

    struct AchievementTypeImageUpdated has copy, drop {
        type_id: 0x1::string::String,
        updated_by: address,
    }

    public fun assert_version(arg0: &AchievementRegistry) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::version::assert_version_matches(arg0.version);
    }

    public fun admin_burn_achievement(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &mut 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account, arg3: 0x2::transfer::Receiving<Achievement>, arg4: 0x1::string::String, arg5: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg1, arg5);
        let v0 = AchievementsWitness{dummy_field: false};
        let v1 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::receive_into_account_external<AchievementsWitness, Achievement>(arg0, v0, arg2, arg3);
        assert!(v1.recipient_id == 0x2::object::id<0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::account::Account>(arg2), 11);
        burn_received(arg0, v1, arg4, arg5);
    }

    public fun admin_burn_achievement_value(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: Achievement, arg3: 0x1::string::String, arg4: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_version(arg1);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg1, arg4);
        burn_received(arg0, arg2, arg3, arg4);
    }

    fun burn_received(arg0: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg1: Achievement, arg2: 0x1::string::String, arg3: &0x2::tx_context::TxContext) {
        let Achievement {
            id           : v0,
            type_id      : v1,
            earned_at    : _,
            evidence     : _,
            recipient_id : v4,
        } = arg1;
        let v5 = v0;
        let v6 = AchievementsWitness{dummy_field: false};
        let v7 = AchievementBurned{
            achievement_id    : 0x2::object::uid_to_inner(&v5),
            type_id           : v1,
            recipient_account : v4,
            burned_by         : 0x2::tx_context::sender(arg3),
            reason            : arg2,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<AchievementsWitness, AchievementBurned>(arg0, v6, v7);
        0x2::object::delete(v5);
    }

    public fun delete_type(arg0: &mut AchievementRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: 0x1::string::String, arg3: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_operations(arg1, arg3);
        let v0 = AchievementTypeKey{type_id: arg2};
        assert!(0x2::dynamic_field::exists<AchievementTypeKey>(&arg0.id, v0), 0);
        0x2::dynamic_field::remove<AchievementTypeKey, AchievementTypeMeta>(&mut arg0.id, v0);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AchievementRegistry{
            id      : 0x2::object::new(arg0),
            version : 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::current_version(),
        };
        0x2::transfer::share_object<AchievementRegistry>(v0);
    }

    public fun migrate_achievement_registry(arg0: &mut AchievementRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: &0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_super_admin(arg1, arg2);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::version::migrate(&mut arg0.version, 0x2::object::id<AchievementRegistry>(arg0));
    }

    public fun mint_achievement(arg0: &AchievementRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: 0x2::object::ID, arg4: 0x1::string::String, arg5: 0x1::option::Option<u64>, arg6: vector<u8>, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_operations(arg2, arg11);
        assert_version(arg0);
        assert!(0x1::vector::length<u8>(&arg8) == 64, 6);
        assert!(0x1::vector::length<u8>(&arg9) == 33, 7);
        assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::is_oracle_authorized(arg1, arg9), 10);
        let v0 = 0x2::clock::timestamp_ms(arg10);
        assert!(arg7 <= v0, 9);
        assert!(v0 - arg7 <= 600000, 8);
        let v1 = b"";
        0x1::vector::append<u8>(&mut v1, x"5a4e4b3a4143483a4d494e543a563100");
        0x1::vector::push_back<u8>(&mut v1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::config::network_id());
        0x1::vector::append<u8>(&mut v1, 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::original_package_id_bytes());
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x2::object::ID>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::string::String>(&arg4));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::option::Option<u64>>(&arg5));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u64>(&arg7));
        assert!(0x2::ecdsa_k1::secp256k1_verify(&arg8, &arg9, &v1, 1), 5);
        let v2 = AchievementTypeKey{type_id: arg4};
        assert!(0x2::dynamic_field::exists<AchievementTypeKey>(&arg0.id, v2), 0);
        let v3 = 0x2::dynamic_field::borrow<AchievementTypeKey, AchievementTypeMeta>(&arg0.id, v2);
        assert!(v3.active, 2);
        if (0x1::option::is_some<AchievementCriterion>(&v3.criterion)) {
            assert!(0x1::option::is_some<u64>(&arg5), 4);
            let v4 = 0x1::option::borrow<AchievementCriterion>(&v3.criterion);
            let v5 = 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::new(v4.counter, v4.op, v4.threshold, false);
            assert!(0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::passes(&v5, *0x1::option::borrow<u64>(&arg5)), 3);
        };
        let v6 = Achievement{
            id           : 0x2::object::new(arg11),
            type_id      : v2.type_id,
            earned_at    : v0,
            evidence     : arg6,
            recipient_id : arg3,
        };
        let v7 = AchievementsWitness{dummy_field: false};
        let v8 = AchievementMinted{
            achievement_id    : 0x2::object::id<Achievement>(&v6),
            type_id           : v2.type_id,
            recipient_account : arg3,
            earned_at         : v0,
            oracle_pubkey     : arg9,
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<AchievementsWitness, AchievementMinted>(arg1, v7, v8);
        0x2::transfer::public_transfer<Achievement>(v6, 0x2::object::id_to_address(&arg3));
    }

    public fun new_criterion(arg0: 0x1::string::String, arg1: 0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::condition::Operator, arg2: u64) : AchievementCriterion {
        AchievementCriterion{
            counter   : arg0,
            op        : arg1,
            threshold : arg2,
        }
    }

    public fun recipient_id(arg0: &Achievement) : 0x2::object::ID {
        arg0.recipient_id
    }

    public fun register_type(arg0: &mut AchievementRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<u8>, arg7: 0x1::option::Option<AchievementCriterion>, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_operations(arg2, arg9);
        let v0 = AchievementTypeKey{type_id: arg3};
        assert!(!0x2::dynamic_field::exists<AchievementTypeKey>(&arg0.id, v0), 1);
        let v1 = AchievementTypeMeta{
            name        : arg4,
            description : arg5,
            image_url   : 0x2::url::new_unsafe_from_bytes(arg6),
            criterion   : arg7,
            active      : true,
            created_at  : 0x2::clock::timestamp_ms(arg8),
        };
        0x2::dynamic_field::add<AchievementTypeKey, AchievementTypeMeta>(&mut arg0.id, v0, v1);
        let v2 = AchievementsWitness{dummy_field: false};
        let v3 = AchievementTypeRegistered{
            type_id       : v0.type_id,
            name          : arg4,
            has_criterion : 0x1::option::is_some<AchievementCriterion>(&arg7),
            registered_by : 0x2::tx_context::sender(arg9),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<AchievementsWitness, AchievementTypeRegistered>(arg1, v2, v3);
    }

    public fun set_type_active(arg0: &mut AchievementRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg2: 0x1::string::String, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_operations(arg1, arg4);
        let v0 = AchievementTypeKey{type_id: arg2};
        assert!(0x2::dynamic_field::exists<AchievementTypeKey>(&arg0.id, v0), 0);
        0x2::dynamic_field::borrow_mut<AchievementTypeKey, AchievementTypeMeta>(&mut arg0.id, v0).active = arg3;
    }

    public fun update_type_image_url(arg0: &mut AchievementRegistry, arg1: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::ZenkoRegistry, arg2: &0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::RoleRegistry, arg3: 0x1::string::String, arg4: vector<u8>, arg5: &0x2::tx_context::TxContext) {
        assert_version(arg0);
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::access::assert_operations(arg2, arg5);
        let v0 = AchievementTypeKey{type_id: arg3};
        assert!(0x2::dynamic_field::exists<AchievementTypeKey>(&arg0.id, v0), 0);
        0x2::dynamic_field::borrow_mut<AchievementTypeKey, AchievementTypeMeta>(&mut arg0.id, v0).image_url = 0x2::url::new_unsafe_from_bytes(arg4);
        let v1 = AchievementsWitness{dummy_field: false};
        let v2 = AchievementTypeImageUpdated{
            type_id    : arg3,
            updated_by : 0x2::tx_context::sender(arg5),
        };
        0x7e6f2598d7d759e281f544894a0fdfd5c1f98c6e7bab9f73c41f0a4a472254f7::zenko::emit_satellite_event<AchievementsWitness, AchievementTypeImageUpdated>(arg1, v1, v2);
    }

    // decompiled from Move bytecode v7
}

