module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group {
    struct ComputePolicy has copy, drop, store {
        mode: u8,
        nodes: vector<u64>,
        allow_dev: bool,
        ttl_ms: u64,
    }

    struct ReefGroup has key {
        id: 0x2::object::UID,
        owner: address,
        owner_epoch: u64,
        app_id: 0x1::option::Option<0x2::object::ID>,
        pinned_version: 0x1::option::Option<u64>,
        database_id: 0x1::option::Option<0x2::object::ID>,
        role_registry_id: 0x1::option::Option<0x2::object::ID>,
        creator_witness: 0x1::option::Option<0x1::type_name::TypeName>,
        app_sponsor_eligible: bool,
        has_managed_db: bool,
        open_join: bool,
        synced_revision: u64,
        first_synced: bool,
        disabled_bundles: 0x2::vec_set::VecSet<0x1::string::String>,
        name: 0x1::string::String,
        app_starters: 0x2::vec_map::VecMap<0x1::string::String, u64>,
        start_counts: 0x2::vec_map::VecMap<0x1::string::String, DayCount>,
        decrypt_delegation: 0x1::option::Option<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>,
        compute_policy: ComputePolicy,
        created_ms: u64,
        version: 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::Min,
    }

    struct ManagedDbKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ManagedDb has store {
        db_cap: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseOwnerCap,
        registry_cap: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistryCap,
        seeded: 0x2::table::Table<0x1::string::String, bool>,
    }

    struct DayCount has copy, drop, store {
        day: u64,
        runs: u64,
    }

    struct TableNamesKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LostDeviceKey has copy, drop, store {
        device: address,
    }

    struct ServiceGrantKey has copy, drop, store {
        enclave: address,
    }

    struct ServiceGrant has copy, drop, store {
        node: u64,
        granted_ms: u64,
        expires_ms: u64,
    }

    struct ExtKey<phantom T0, T1: copy + drop + store> has copy, drop, store {
        key: T1,
    }

    struct MachineTierKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RequireSignedRequestClaimKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GroupCreated has copy, drop {
        group_id: 0x2::object::ID,
        owner: address,
        app_id: 0x1::option::Option<0x2::object::ID>,
        database_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct GroupOwnerTransferred has copy, drop {
        group_id: 0x2::object::ID,
        from: address,
        to: address,
        owner_epoch: u64,
    }

    struct DatabaseLinked has copy, drop {
        group_id: 0x2::object::ID,
        database_id: 0x2::object::ID,
        role_registry_id: 0x2::object::ID,
        delegation_id: u64,
        by: address,
    }

    struct DelegationReplaced has copy, drop {
        group_id: 0x2::object::ID,
        delegation_id: u64,
        by: address,
    }

    struct PinnedVersionSet has copy, drop {
        group_id: 0x2::object::ID,
        version: 0x1::option::Option<u64>,
        by: address,
    }

    struct ComputePolicySet has copy, drop {
        group_id: 0x2::object::ID,
        mode: u8,
        nodes: vector<u64>,
        allow_dev: bool,
        ttl_ms: u64,
        by: address,
    }

    struct MachineTierSet has copy, drop {
        group_id: 0x2::object::ID,
        tier: u8,
        by: address,
    }

    struct RequestClaimPolicySet has copy, drop {
        group_id: 0x2::object::ID,
        policy: u8,
        by: address,
    }

    struct ServiceAccessClaimed has copy, drop {
        group_id: 0x2::object::ID,
        enclave: address,
        node: u64,
        expires_ms: u64,
    }

    struct ServiceAccessRevoked has copy, drop {
        group_id: 0x2::object::ID,
        enclave: address,
        by: address,
    }

    fun new(arg0: address, arg1: 0x1::option::Option<0x2::object::ID>, arg2: 0x1::option::Option<0x2::object::ID>, arg3: 0x1::option::Option<0x2::object::ID>, arg4: 0x1::option::Option<0x1::type_name::TypeName>, arg5: bool, arg6: bool, arg7: bool, arg8: u64, arg9: bool, arg10: 0x1::string::String, arg11: 0x1::option::Option<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : ReefGroup {
        let v0 = if (0x1::option::is_some<0x2::object::ID>(&arg1)) {
            2
        } else {
            0
        };
        let v1 = ComputePolicy{
            mode      : v0,
            nodes     : vector[],
            allow_dev : false,
            ttl_ms    : 3600000,
        };
        ReefGroup{
            id                   : 0x2::object::new(arg13),
            owner                : arg0,
            owner_epoch          : 0,
            app_id               : arg1,
            pinned_version       : 0x1::option::none<u64>(),
            database_id          : arg2,
            role_registry_id     : arg3,
            creator_witness      : arg4,
            app_sponsor_eligible : arg5,
            has_managed_db       : arg6,
            open_join            : arg7,
            synced_revision      : arg8,
            first_synced         : arg9,
            disabled_bundles     : 0x2::vec_set::empty<0x1::string::String>(),
            name                 : arg10,
            app_starters         : 0x2::vec_map::empty<0x1::string::String, u64>(),
            start_counts         : 0x2::vec_map::empty<0x1::string::String, DayCount>(),
            decrypt_delegation   : arg11,
            compute_policy       : v1,
            created_ms           : 0x2::clock::timestamp_ms(arg12),
            version              : 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::new_min(),
        }
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut ReefGroup, arg2: u64) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::raise_min(0x2::object::id<ReefGroup>(arg1), &mut arg1.version, arg2);
    }

    public fun action_tag_transfer_group_owner() : u8 {
        32
    }

    fun admit_claim(arg0: &ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : (address, u64, u64) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::assert_current(arg1);
        let v0 = 0x2::tx_context::sender(arg3);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_trusted(arg1, v0, arg2), 11);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key(arg1, v0);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_node(&v1);
        let v3 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg1, v2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_kind(&v3) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::kind_compute(), 10);
        let v4 = &arg0.compute_policy;
        let v5 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_attested(arg1, v0);
        if (0x1::option::is_none<0x2::object::ID>(&arg0.app_id)) {
            assert!(v4.mode != 0, 12);
            assert!(v4.mode == 2 || 0x1::vector::contains<u64>(&v4.nodes, &v2), 13);
        } else if (!v5) {
            assert!(v4.mode == 1 && v4.allow_dev, 14);
            assert!(0x1::vector::contains<u64>(&v4.nodes, &v2), 13);
        };
        if (!policy_admits(arg0, arg1, v0, arg2)) {
            assert!(!v5, 20);
            abort 14
        };
        let v6 = 0x2::clock::timestamp_ms(arg2);
        let v7 = if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_machine_tier(arg1, v0) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::tier_consumer_phone() && v4.ttl_ms > 300000) {
            300000
        } else {
            v4.ttl_ms
        };
        let v8 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_expires_ms(&v1);
        let v9 = if (v6 + v7 < v8) {
            v6 + v7
        } else {
            v8
        };
        assert!(v9 > v6, 11);
        (v0, v2, v9)
    }

    public fun admits(arg0: &ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : bool {
        is_service(arg0, arg2, arg3) && policy_admits(arg0, arg1, arg2, arg3)
    }

    public fun app_id(arg0: &ReefGroup) : 0x1::option::Option<0x2::object::ID> {
        arg0.app_id
    }

    public fun app_starters(arg0: &ReefGroup) : &0x2::vec_map::VecMap<0x1::string::String, u64> {
        &arg0.app_starters
    }

    public(friend) fun app_starters_mut(arg0: &mut ReefGroup) : &mut 0x2::vec_map::VecMap<0x1::string::String, u64> {
        &mut arg0.app_starters
    }

    public(friend) fun assert_admin(arg0: &ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : address {
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        assert!(is_admin(arg0, arg1, arg2, v0), 2);
        v0
    }

    fun assert_linkable(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg3: address) {
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_database_id(arg2) == 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg0), 3);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::registry_is_linked(arg0, arg1), 4);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_admin(arg0, arg1, arg3), 2);
    }

    public(friend) fun assert_managed(arg0: &ReefGroup) {
        assert!(arg0.has_managed_db, 29);
    }

    public(friend) fun assert_owner(arg0: &ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) : address {
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg1, arg2, arg3);
        assert!(v0 == arg0.owner, 1);
        v0
    }

    public fun assert_writer(arg0: &ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : address {
        if (admits(arg0, arg3, 0x2::tx_context::sender(arg6), arg5)) {
            assert!(is_linked(arg0, arg1, arg2), 3);
            return 0x2::tx_context::sender(arg6)
        };
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        assert!(is_writer(arg0, arg1, arg2, v0), 31);
        v0
    }

    public(friend) fun check_current(arg0: &ReefGroup) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
    }

    public fun claim_service_access_stateless(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.database_id), 5);
        let (v0, v1, v2) = admit_claim(arg1, arg2, arg3, arg4);
        put_grant(arg1, v0, v1, 0x2::clock::timestamp_ms(arg3), v2);
    }

    public fun claim_service_access_with_db(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        assert!(arg2.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg3)), 3);
        assert!(0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), 7);
        let (v0, v1, v2) = admit_claim(arg2, arg4, arg5, arg6);
        assert!(!requires_signed_request_claim(arg2, arg4, v0), 22);
        let v3 = 0x2::clock::timestamp_ms(arg5);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegate_seal_cap_with_delegation(arg0, arg3, 0x1::option::borrow<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), v0, v2 - v3, arg5, arg6);
        put_grant(arg2, v0, v1, v3, v2);
    }

    public fun claim_service_access_with_db_for_request(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg7: u8, arg8: vector<u8>, arg9: u64, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        assert!(arg2.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg3)), 3);
        assert!(arg2.role_registry_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg4)) && 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::registry_is_linked(arg3, arg4), 4);
        assert!(0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), 7);
        let (v0, v1, v2) = admit_claim(arg2, arg6, arg11, arg12);
        let v3 = 0x2::clock::timestamp_ms(arg11);
        assert!(v3 < arg9, 23);
        assert!(arg9 - v3 <= 60000, 24);
        let v4 = request_claim_message(0x2::object::id<ReefGroup>(arg2), v0, 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::get_key_epoch(arg3), arg9);
        verify_request_claim_signature(arg7, &arg8, &arg10, &v4);
        let v5 = signer_address_from_key(arg7, &arg8);
        if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg5, v5)) {
            assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_live(arg5, v5, arg11), 27);
        };
        assert!(is_member(arg2, arg3, arg4, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::account_of(arg5, v5, arg11)), 27);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegate_seal_cap_with_delegation(arg0, arg3, 0x1::option::borrow<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), v0, v2 - v3, arg11, arg12);
        put_grant(arg2, v0, v1, v3, v2);
    }

    public fun clear_expired_grant(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: address, arg3: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        let v0 = ServiceGrantKey{enclave: arg2};
        assert!(0x2::dynamic_field::exists<ServiceGrantKey>(&arg1.id, v0), 18);
        let v1 = 0x2::dynamic_field::remove<ServiceGrantKey, ServiceGrant>(&mut arg1.id, v0);
        assert!(0x2::clock::timestamp_ms(arg3) >= v1.expires_ms, 18);
    }

    public fun compute_any() : u8 {
        2
    }

    public fun compute_listed() : u8 {
        1
    }

    public fun compute_off() : u8 {
        0
    }

    public fun compute_policy(arg0: &ReefGroup) : ComputePolicy {
        arg0.compute_policy
    }

    public fun create(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg1, arg2, arg3);
        share_stateless(v0, 0x1::option::none<0x2::object::ID>(), 0x1::option::none<0x1::type_name::TypeName>(), false, arg2, arg3)
    }

    public fun create_for_app(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4);
        let v1 = 0x1::option::none<0x1::type_name::TypeName>();
        share_stateless(v0, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg1)), 0x1::option::none<0x1::type_name::TypeName>(), sponsor_eligible(arg1, &v1), arg3, arg4)
    }

    public fun create_for_app_with_witness<T0: drop>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        let v1 = 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T0>());
        share_stateless(v0, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2)), v1, sponsor_eligible(arg2, &v1), arg4, arg5)
    }

    public fun create_managed(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: 0x1::string::String, arg3: bool, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        new_managed(arg0, arg1, 0x1::option::none<0x2::object::ID>(), 0x1::option::none<0x1::type_name::TypeName>(), false, true, 0, arg2, arg3, arg4, arg5, arg6)
    }

    public fun create_managed_for_app(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: 0x1::string::String, arg4: bool, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x1::option::none<0x1::type_name::TypeName>();
        let v1 = !0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::declares_tables(arg2);
        let v2 = if (v1) {
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::version(arg2)
        } else {
            0
        };
        new_managed(arg0, arg1, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2)), 0x1::option::none<0x1::type_name::TypeName>(), sponsor_eligible(arg2, &v0), v1, v2, arg3, arg4, arg5, arg6, arg7)
    }

    public fun create_managed_for_app_with_witness<T0: drop>(arg0: T0, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg4: 0x1::string::String, arg5: bool, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T0>());
        let v1 = !0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::declares_tables(arg3);
        let v2 = if (v1) {
            0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::version(arg3)
        } else {
            0
        };
        new_managed(arg1, arg2, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg3)), v0, sponsor_eligible(arg3, &v0), v1, v2, arg4, arg5, arg6, arg7, arg8)
    }

    public fun create_with_db(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        share_external_db(v0, 0x1::option::none<0x2::object::ID>(), 0x1::option::none<0x1::type_name::TypeName>(), false, arg1, arg2, arg3, arg5, arg6)
    }

    public fun create_with_db_for_app(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg5, arg6, arg7);
        let v1 = 0x1::option::none<0x1::type_name::TypeName>();
        share_external_db(v0, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg1)), 0x1::option::none<0x1::type_name::TypeName>(), sponsor_eligible(arg1, &v1), arg2, arg3, arg4, arg6, arg7)
    }

    public fun create_with_db_for_app_with_witness<T0: drop>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg6, arg7, arg8);
        let v1 = 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T0>());
        share_external_db(v0, 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2)), v1, sponsor_eligible(arg2, &v1), arg3, arg4, arg5, arg7, arg8)
    }

    public fun created_ms(arg0: &ReefGroup) : u64 {
        arg0.created_ms
    }

    public fun creator_witness(arg0: &ReefGroup) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.creator_witness
    }

    public fun database_id(arg0: &ReefGroup) : 0x1::option::Option<0x2::object::ID> {
        arg0.database_id
    }

    public fun day_count_day(arg0: &DayCount) : u64 {
        arg0.day
    }

    public fun day_count_runs(arg0: &DayCount) : u64 {
        arg0.runs
    }

    public fun delegation_id(arg0: &ReefGroup) : 0x1::option::Option<u64> {
        if (0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)) {
            0x1::option::some<u64>(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_id(0x1::option::borrow<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)))
        } else {
            0x1::option::none<u64>()
        }
    }

    public fun disabled_bundles(arg0: &ReefGroup) : &0x2::vec_set::VecSet<0x1::string::String> {
        &arg0.disabled_bundles
    }

    public(friend) fun disabled_bundles_mut(arg0: &mut ReefGroup) : &mut 0x2::vec_set::VecSet<0x1::string::String> {
        &mut arg0.disabled_bundles
    }

    fun drop_grant(arg0: &mut ReefGroup, arg1: address, arg2: address) {
        let v0 = ServiceGrantKey{enclave: arg1};
        if (0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<ServiceGrantKey, ServiceGrant>(&mut arg0.id, v0);
        };
        let v1 = ServiceAccessRevoked{
            group_id : 0x2::object::id<ReefGroup>(arg0),
            enclave  : arg1,
            by       : arg2,
        };
        0x2::event::emit_authenticated<ServiceAccessRevoked>(v1);
    }

    public fun ext_add<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: T1, arg4: T2) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        let v0 = ExtKey<T0, T1>{key: arg3};
        assert!(!0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg2.id, v0), 16);
        0x2::dynamic_field::add<ExtKey<T0, T1>, T2>(&mut arg2.id, v0, arg4);
    }

    public fun ext_borrow<T0, T1: copy + drop + store, T2: store>(arg0: &ReefGroup, arg1: T1) : &T2 {
        let v0 = ExtKey<T0, T1>{key: arg1};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0), 17);
        0x2::dynamic_field::borrow<ExtKey<T0, T1>, T2>(&arg0.id, v0)
    }

    public fun ext_borrow_mut<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: T1) : &mut T2 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        let v0 = ExtKey<T0, T1>{key: arg3};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg2.id, v0), 17);
        0x2::dynamic_field::borrow_mut<ExtKey<T0, T1>, T2>(&mut arg2.id, v0)
    }

    public fun ext_exists<T0, T1: copy + drop + store>(arg0: &ReefGroup, arg1: T1) : bool {
        let v0 = ExtKey<T0, T1>{key: arg1};
        0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0)
    }

    public fun ext_remove<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: T1) : T2 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        let v0 = ExtKey<T0, T1>{key: arg3};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg2.id, v0), 17);
        0x2::dynamic_field::remove<ExtKey<T0, T1>, T2>(&mut arg2.id, v0)
    }

    public fun first_synced(arg0: &ReefGroup) : bool {
        arg0.first_synced
    }

    public fun grant_expires_ms(arg0: &ServiceGrant) : u64 {
        arg0.expires_ms
    }

    public fun grant_granted_ms(arg0: &ServiceGrant) : u64 {
        arg0.granted_ms
    }

    public fun grant_node(arg0: &ServiceGrant) : u64 {
        arg0.node
    }

    public fun group_tier_any_attested() : u8 {
        0
    }

    public fun group_tier_cloud_nitro_only() : u8 {
        1
    }

    public fun has_decrypt_delegation(arg0: &ReefGroup) : bool {
        0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)
    }

    public fun has_managed_db(arg0: &ReefGroup) : bool {
        arg0.has_managed_db
    }

    public fun is_admin(arg0: &ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        is_linked(arg0, arg1, arg2) && 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_admin(arg1, arg2, arg3)
    }

    public fun is_app_sponsor_eligible(arg0: &ReefGroup) : bool {
        arg0.app_sponsor_eligible
    }

    public fun is_bundle_disabled(arg0: &ReefGroup, arg1: &0x1::string::String) : bool {
        0x2::vec_set::contains<0x1::string::String>(&arg0.disabled_bundles, arg1)
    }

    public fun is_linked(arg0: &ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry) : bool {
        if (arg0.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg1))) {
            if (arg0.role_registry_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg2))) {
                0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::registry_is_linked(arg1, arg2)
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_member(arg0: &ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        is_linked(arg0, arg1, arg2) && 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_read(arg1, arg2, arg3)
    }

    public fun is_open_join(arg0: &ReefGroup) : bool {
        arg0.open_join
    }

    public fun is_seeded(arg0: &ReefGroup, arg1: &0x1::string::String) : bool {
        if (!arg0.has_managed_db) {
            return false
        };
        let v0 = ManagedDbKey{dummy_field: false};
        0x2::table::contains<0x1::string::String, bool>(&0x2::dynamic_field::borrow<ManagedDbKey, ManagedDb>(&arg0.id, v0).seeded, *arg1)
    }

    public fun is_service(arg0: &ReefGroup, arg1: address, arg2: &0x2::clock::Clock) : bool {
        let v0 = ServiceGrantKey{enclave: arg1};
        0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0) && 0x2::clock::timestamp_ms(arg2) < 0x2::dynamic_field::borrow<ServiceGrantKey, ServiceGrant>(&arg0.id, v0).expires_ms
    }

    public fun is_writer(arg0: &ReefGroup, arg1: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg3: address) : bool {
        is_linked(arg0, arg1, arg2) && 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_write(arg1, arg2, arg3)
    }

    public fun link_database(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        let v0 = assert_owner(arg1, arg5, arg6, arg7);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.database_id) && 0x1::option::is_none<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg1.decrypt_delegation), 5);
        assert_linkable(arg2, arg3, &arg4, v0);
        arg1.database_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg2));
        arg1.role_registry_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg3));
        0x1::option::fill<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&mut arg1.decrypt_delegation, arg4);
        let v1 = DatabaseLinked{
            group_id         : 0x2::object::id<ReefGroup>(arg1),
            database_id      : 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg2),
            role_registry_id : 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg3),
            delegation_id    : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_id(&arg4),
            by               : v0,
        };
        0x2::event::emit_authenticated<DatabaseLinked>(v1);
    }

    public(friend) fun lost_device_key(arg0: address) : LostDeviceKey {
        LostDeviceKey{device: arg0}
    }

    public fun lost_device_reported_ms(arg0: &ReefGroup, arg1: address) : u64 {
        let v0 = LostDeviceKey{device: arg1};
        if (0x2::dynamic_field::exists<LostDeviceKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<LostDeviceKey, u64>(&arg0.id, v0)
        } else {
            0
        }
    }

    public fun machine_tier(arg0: &ReefGroup) : u8 {
        let v0 = MachineTierKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<MachineTierKey, u8>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<MachineTierKey, u8>(&arg0.id, v0)
        } else {
            0
        }
    }

    public(friend) fun managed_db(arg0: &ReefGroup) : &ManagedDb {
        assert!(arg0.has_managed_db, 29);
        let v0 = ManagedDbKey{dummy_field: false};
        0x2::dynamic_field::borrow<ManagedDbKey, ManagedDb>(&arg0.id, v0)
    }

    public(friend) fun managed_db_cap(arg0: &ManagedDb) : &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseOwnerCap {
        &arg0.db_cap
    }

    public(friend) fun managed_db_mut(arg0: &mut ReefGroup) : &mut ManagedDb {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        assert!(arg0.has_managed_db, 29);
        let v0 = ManagedDbKey{dummy_field: false};
        0x2::dynamic_field::borrow_mut<ManagedDbKey, ManagedDb>(&mut arg0.id, v0)
    }

    public(friend) fun managed_registry_cap(arg0: &ManagedDb) : &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistryCap {
        &arg0.registry_cap
    }

    public(friend) fun managed_seeded(arg0: &ManagedDb) : &0x2::table::Table<0x1::string::String, bool> {
        &arg0.seeded
    }

    public(friend) fun managed_seeded_mut(arg0: &mut ManagedDb) : &mut 0x2::table::Table<0x1::string::String, bool> {
        &mut arg0.seeded
    }

    public fun max_name() : u64 {
        64
    }

    public fun max_request_proof_ttl_ms() : u64 {
        60000
    }

    public fun min_version(arg0: &ReefGroup) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::min_value(&arg0.version)
    }

    fun move_owner(arg0: &mut ReefGroup, arg1: address) {
        assert!(arg1 != @0x0 && arg1 != arg0.owner, 15);
        arg0.owner = arg1;
        arg0.owner_epoch = arg0.owner_epoch + 1;
        let v0 = GroupOwnerTransferred{
            group_id    : 0x2::object::id<ReefGroup>(arg0),
            from        : arg0.owner,
            to          : arg1,
            owner_epoch : arg0.owner_epoch,
        };
        0x2::event::emit_authenticated<GroupOwnerTransferred>(v0);
    }

    fun move_owner_with_db(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &mut ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: address, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = arg1.owner;
        move_owner(arg1, arg4);
        let v1 = ManagedDbKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<ManagedDbKey, ManagedDb>(&arg1.id, v1);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::transfer_database_ownership(arg0, arg2, &v2.db_cap, arg4, arg5);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::transfer_registry_ownership(arg0, arg3, &v2.registry_cap, arg4, arg5, arg6);
        let v3 = 0x1::string::utf8(b"admin");
        if (v0 != arg4 && 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::has_role(arg3, v0, &v3)) {
            let v4 = 0x1::vector::empty<0x1::string::String>();
            0x1::vector::push_back<0x1::string::String>(&mut v4, v3);
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::revoke_roles(arg0, arg3, &v2.registry_cap, v0, v4, arg5, arg6);
        };
        if (!0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::has_role(arg3, arg4, &v3)) {
            let v5 = 0x1::vector::empty<0x1::string::String>();
            0x1::vector::push_back<0x1::string::String>(&mut v5, v3);
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::add_roles(arg0, arg3, &v2.registry_cap, arg4, v5, arg5, arg6);
        };
        if (v0 != arg4 && !0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::can_read(arg2, arg3, v0)) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::revoke_principal_caps(arg0, arg2, &v2.db_cap, v0, arg5);
        };
    }

    public fun name(arg0: &ReefGroup) : &0x1::string::String {
        &arg0.name
    }

    public(friend) fun new_day_count(arg0: u64, arg1: u64) : DayCount {
        DayCount{
            day  : arg0,
            runs : arg1,
        }
    }

    fun new_managed(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: 0x1::option::Option<0x2::object::ID>, arg3: 0x1::option::Option<0x1::type_name::TypeName>, arg4: bool, arg5: bool, arg6: u64, arg7: 0x1::string::String, arg8: bool, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        assert!(0x1::string::length(&arg7) <= 64, 30);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg9, arg10, arg11);
        let (v1, v2, v3, v4) = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::create_with_registry_for(arg0, v0, arg7, 0x1::string::utf8(b"reef group"), b"", 256, arg10, arg11);
        let v5 = v4;
        let v6 = v3;
        let v7 = v2;
        let v8 = v1;
        let v9 = 0x1::vector::empty<0x1::string::String>();
        0x1::vector::push_back<0x1::string::String>(&mut v9, 0x1::string::utf8(b"admin"));
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::assign_roles(arg0, &mut v6, &v5, v0, v9, arg10, arg11);
        0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::set_table_owner(arg0, &mut v8, &v7, 0x1::string::utf8(b"~seal"), 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::retired_owner(), arg10);
        let v10 = 0x1::vector::empty<vector<u8>>();
        let v11 = &mut v10;
        0x1::vector::push_back<vector<u8>>(v11, b"sys_agent_audit");
        0x1::vector::push_back<vector<u8>>(v11, b"sys_agent_conversations");
        0x1::vector::push_back<vector<u8>>(v11, b"sys_agent_takedowns");
        0x1::vector::reverse<vector<u8>>(&mut v10);
        let v12 = 0;
        while (v12 < 0x1::vector::length<vector<u8>>(&v10)) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::set_table_owner(arg0, &mut v8, &v7, 0x1::string::utf8(0x1::vector::pop_back<vector<u8>>(&mut v10)), 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::system_writer_owner(), arg10);
            v12 = v12 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(v10);
        let v13 = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::create_decrypt_delegation(arg0, &mut v8, &v7, 0, arg10, arg11);
        let v14 = 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(&v8);
        let v15 = 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(&v6);
        let v16 = new(v0, arg2, 0x1::option::some<0x2::object::ID>(v14), 0x1::option::some<0x2::object::ID>(v15), arg3, arg4, true, arg8, arg6, arg5, arg7, 0x1::option::some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(v13), arg10, arg11);
        let v17 = ManagedDbKey{dummy_field: false};
        let v18 = ManagedDb{
            db_cap       : v7,
            registry_cap : v5,
            seeded       : 0x2::table::new<0x1::string::String, bool>(arg11),
        };
        0x2::dynamic_field::add<ManagedDbKey, ManagedDb>(&mut v16.id, v17, v18);
        let v19 = 0x2::object::id<ReefGroup>(&v16);
        let v20 = GroupCreated{
            group_id    : v19,
            owner       : v0,
            app_id      : arg2,
            database_id : 0x1::option::some<0x2::object::ID>(v14),
        };
        0x2::event::emit<GroupCreated>(v20);
        let v21 = DatabaseLinked{
            group_id         : v19,
            database_id      : v14,
            role_registry_id : v15,
            delegation_id    : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_id(&v13),
            by               : v0,
        };
        0x2::event::emit_authenticated<DatabaseLinked>(v21);
        0x2::transfer::public_share_object<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(v8);
        0x2::transfer::public_share_object<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(v6);
        0x2::transfer::share_object<ReefGroup>(v16);
        v19
    }

    public fun normalize_compute_policy(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        if (0x1::option::is_none<0x2::object::ID>(&arg1.app_id)) {
            return
        };
        let v0 = &mut arg1.compute_policy;
        if (v0.mode == 0 || v0.mode == 1 && !v0.allow_dev) {
            v0.mode = 2;
            v0.nodes = vector[];
            v0.allow_dev = false;
        };
    }

    public fun owner(arg0: &ReefGroup) : address {
        arg0.owner
    }

    public fun owner_epoch(arg0: &ReefGroup) : u64 {
        arg0.owner_epoch
    }

    public fun phone_max_service_ttl_ms() : u64 {
        300000
    }

    public fun pinned_version(arg0: &ReefGroup) : 0x1::option::Option<u64> {
        arg0.pinned_version
    }

    public fun policy_admits(arg0: &ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: address, arg3: &0x2::clock::Clock) : bool {
        if (!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_trusted(arg1, arg2, arg3)) {
            return false
        };
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key(arg1, arg2);
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_node(&v0);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg1, v1);
        if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_kind(&v2) != 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::kind_compute()) {
            return false
        };
        let v3 = &arg0.compute_policy;
        let v4 = v3.mode == 1 && 0x1::vector::contains<u64>(&v3.nodes, &v1);
        if (0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::is_attested(arg1, arg2)) {
            if (machine_tier(arg0) == 1 && 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_machine_tier(arg1, arg2) != 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::tier_cloud_nitro()) {
                return false
            };
            if (0x1::option::is_some<0x2::object::ID>(&arg0.app_id)) {
                true
            } else if (v4) {
                true
            } else {
                v3.mode == 2
            }
        } else {
            if (machine_tier(arg0) == 1) {
                return false
            };
            v4 && v3.allow_dev
        }
    }

    public fun policy_allow_dev(arg0: &ComputePolicy) : bool {
        arg0.allow_dev
    }

    public fun policy_mode(arg0: &ComputePolicy) : u8 {
        arg0.mode
    }

    public fun policy_nodes(arg0: &ComputePolicy) : &vector<u64> {
        &arg0.nodes
    }

    public fun policy_ttl_ms(arg0: &ComputePolicy) : u64 {
        arg0.ttl_ms
    }

    fun put_grant(arg0: &mut ReefGroup, arg1: address, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = ServiceGrantKey{enclave: arg1};
        let v1 = ServiceGrant{
            node       : arg2,
            granted_ms : arg3,
            expires_ms : arg4,
        };
        if (0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow_mut<ServiceGrantKey, ServiceGrant>(&mut arg0.id, v0) = v1;
        } else {
            0x2::dynamic_field::add<ServiceGrantKey, ServiceGrant>(&mut arg0.id, v0, v1);
        };
        let v2 = ServiceAccessClaimed{
            group_id   : 0x2::object::id<ReefGroup>(arg0),
            enclave    : arg1,
            node       : arg2,
            expires_ms : arg4,
        };
        0x2::event::emit<ServiceAccessClaimed>(v2);
    }

    fun put_machine_tier(arg0: &mut ReefGroup, arg1: u8, arg2: address) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        assert!(arg1 == 0 || arg1 == 1, 19);
        let v0 = MachineTierKey{dummy_field: false};
        if (arg1 == 0) {
            if (0x2::dynamic_field::exists<MachineTierKey>(&arg0.id, v0)) {
                0x2::dynamic_field::remove<MachineTierKey, u8>(&mut arg0.id, v0);
            };
        } else if (0x2::dynamic_field::exists<MachineTierKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow_mut<MachineTierKey, u8>(&mut arg0.id, v0) = arg1;
        } else {
            0x2::dynamic_field::add<MachineTierKey, u8>(&mut arg0.id, v0, arg1);
        };
        let v1 = MachineTierSet{
            group_id : 0x2::object::id<ReefGroup>(arg0),
            tier     : arg1,
            by       : arg2,
        };
        0x2::event::emit_authenticated<MachineTierSet>(v1);
    }

    fun put_policy(arg0: &mut ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: u8, arg3: vector<u64>, arg4: bool, arg5: u64, arg6: address) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        let v0 = if (arg2 == 0) {
            true
        } else if (arg2 == 1) {
            true
        } else {
            arg2 == 2
        };
        assert!(v0, 8);
        if (0x1::option::is_some<0x2::object::ID>(&arg0.app_id)) {
            assert!(arg2 == 2 || arg2 == 1 && arg4, 32);
        };
        assert!(0x1::vector::length<u64>(&arg3) <= 32, 8);
        let v1 = &arg3;
        let v2 = 0;
        while (v2 < 0x1::vector::length<u64>(v1)) {
            let v3 = 0x1::vector::borrow<u64>(v1, v2);
            assert!(*v3 < 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_count(arg1), 9);
            let v4 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node(arg1, *v3);
            assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::node_kind(&v4) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::kind_compute(), 10);
            v2 = v2 + 1;
        };
        let v5 = if (arg5 == 0) {
            3600000
        } else {
            arg5
        };
        assert!(v5 >= 60000 && v5 <= 86400000, 8);
        let v6 = ComputePolicy{
            mode      : arg2,
            nodes     : arg3,
            allow_dev : arg4,
            ttl_ms    : v5,
        };
        arg0.compute_policy = v6;
        let v7 = ComputePolicySet{
            group_id  : 0x2::object::id<ReefGroup>(arg0),
            mode      : arg2,
            nodes     : arg3,
            allow_dev : arg4,
            ttl_ms    : v5,
            by        : arg6,
        };
        0x2::event::emit_authenticated<ComputePolicySet>(v7);
    }

    fun put_request_claim_policy(arg0: &mut ReefGroup, arg1: u8, arg2: address) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        let v0 = if (arg1 == 0) {
            true
        } else if (arg1 == 1) {
            true
        } else {
            arg1 == 2
        };
        assert!(v0, 21);
        let v1 = RequireSignedRequestClaimKey{dummy_field: false};
        if (arg1 == 0) {
            if (0x2::dynamic_field::exists<RequireSignedRequestClaimKey>(&arg0.id, v1)) {
                0x2::dynamic_field::remove<RequireSignedRequestClaimKey, u8>(&mut arg0.id, v1);
            };
        } else if (0x2::dynamic_field::exists<RequireSignedRequestClaimKey>(&arg0.id, v1)) {
            *0x2::dynamic_field::borrow_mut<RequireSignedRequestClaimKey, u8>(&mut arg0.id, v1) = arg1;
        } else {
            0x2::dynamic_field::add<RequireSignedRequestClaimKey, u8>(&mut arg0.id, v1, arg1);
        };
        let v2 = RequestClaimPolicySet{
            group_id : 0x2::object::id<ReefGroup>(arg0),
            policy   : arg1,
            by       : arg2,
        };
        0x2::event::emit_authenticated<RequestClaimPolicySet>(v2);
    }

    public fun replace_delegation(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        assert!(arg1.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg2)) && is_linked(arg1, arg2, arg3), 3);
        assert!(0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_database_id(&arg4) == 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg2), 3);
        if (0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg1.decrypt_delegation)) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::destroy_decrypt_delegation(0x1::option::extract<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&mut arg1.decrypt_delegation));
        };
        0x1::option::fill<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&mut arg1.decrypt_delegation, arg4);
        let v0 = DelegationReplaced{
            group_id      : 0x2::object::id<ReefGroup>(arg1),
            delegation_id : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_id(&arg4),
            by            : assert_admin(arg1, arg2, arg3, arg5, arg6, arg7),
        };
        0x2::event::emit_authenticated<DelegationReplaced>(v0);
    }

    public(friend) fun replace_delegation_internal(arg0: &mut ReefGroup, arg1: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg2: address) {
        if (0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg0.decrypt_delegation)) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::destroy_decrypt_delegation(0x1::option::extract<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&mut arg0.decrypt_delegation));
        };
        0x1::option::fill<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&mut arg0.decrypt_delegation, arg1);
        let v0 = DelegationReplaced{
            group_id      : 0x2::object::id<ReefGroup>(arg0),
            delegation_id : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_id(&arg1),
            by            : arg2,
        };
        0x2::event::emit_authenticated<DelegationReplaced>(v0);
    }

    public fun request_claim_all_tiers() : u8 {
        1
    }

    public fun request_claim_disabled() : u8 {
        2
    }

    public fun request_claim_message(arg0: 0x2::object::ID, arg1: address, arg2: u64, arg3: u64) : vector<u8> {
        let v0 = b"reef-request-claim:v1";
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x2::object::ID>(&arg0));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<u64>(&arg3));
        v0
    }

    public fun request_claim_phone_only() : u8 {
        0
    }

    public fun request_claim_policy(arg0: &ReefGroup) : u8 {
        let v0 = RequireSignedRequestClaimKey{dummy_field: false};
        if (0x2::dynamic_field::exists_with_type<RequireSignedRequestClaimKey, u8>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<RequireSignedRequestClaimKey, u8>(&arg0.id, v0)
        } else {
            0
        }
    }

    public fun requires_signed_request_claim(arg0: &ReefGroup, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg2: address) : bool {
        let v0 = request_claim_policy(arg0);
        if (v0 == 2) {
            return false
        };
        if (v0 == 1) {
            return true
        };
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::key_machine_tier(arg1, arg2) == 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::tier_consumer_phone()
    }

    public fun revoke_service_access_stateless(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: address, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        assert!(0x1::option::is_none<0x2::object::ID>(&arg1.database_id), 5);
        let v0 = assert_owner(arg1, arg3, arg4, arg5);
        drop_grant(arg1, arg2, v0);
    }

    public fun revoke_service_access_with_db(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        let v0 = assert_admin(arg2, arg3, arg4, arg6, arg7, arg8);
        if (0x1::option::is_some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation)) {
            0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::revoke_delegation_principal_caps(arg0, arg3, 0x1::option::borrow<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(&arg2.decrypt_delegation), arg5, arg7);
        };
        drop_grant(arg2, arg5, v0);
    }

    public fun role_registry_id(arg0: &ReefGroup) : 0x1::option::Option<0x2::object::ID> {
        arg0.role_registry_id
    }

    public fun seal_only_table() : 0x1::string::String {
        0x1::string::utf8(b"~seal")
    }

    public fun seeded_count(arg0: &ReefGroup) : u64 {
        if (!arg0.has_managed_db) {
            return 0
        };
        let v0 = ManagedDbKey{dummy_field: false};
        0x2::table::length<0x1::string::String, bool>(&0x2::dynamic_field::borrow<ManagedDbKey, ManagedDb>(&arg0.id, v0).seeded)
    }

    public fun service_grant(arg0: &ReefGroup, arg1: address) : 0x1::option::Option<ServiceGrant> {
        let v0 = ServiceGrantKey{enclave: arg1};
        if (0x2::dynamic_field::exists<ServiceGrantKey>(&arg0.id, v0)) {
            0x1::option::some<ServiceGrant>(*0x2::dynamic_field::borrow<ServiceGrantKey, ServiceGrant>(&arg0.id, v0))
        } else {
            0x1::option::none<ServiceGrant>()
        }
    }

    public fun set_compute_policy(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg3: u8, arg4: vector<u64>, arg5: bool, arg6: u64, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_owner(arg1, arg7, arg8, arg9);
        put_policy(arg1, arg2, arg3, arg4, arg5, arg6, v0);
    }

    public fun set_compute_policy_with_db(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::enclave::Enclaves, arg5: u8, arg6: vector<u64>, arg7: bool, arg8: u64, arg9: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_admin(arg1, arg2, arg3, arg9, arg10, arg11);
        put_policy(arg1, arg4, arg5, arg6, arg7, arg8, v0);
    }

    public fun set_machine_tier(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: u8, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_owner(arg1, arg3, arg4, arg5);
        put_machine_tier(arg1, arg2, v0);
    }

    public fun set_machine_tier_with_db(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: u8, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_admin(arg1, arg2, arg3, arg5, arg6, arg7);
        put_machine_tier(arg1, arg4, v0);
    }

    public(friend) fun set_name_internal(arg0: &mut ReefGroup, arg1: 0x1::string::String) {
        arg0.name = arg1;
    }

    public(friend) fun set_open_join_internal(arg0: &mut ReefGroup, arg1: bool) {
        arg0.open_join = arg1;
    }

    public fun set_pinned_version(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: 0x1::option::Option<u64>, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        arg1.pinned_version = arg2;
        let v0 = PinnedVersionSet{
            group_id : 0x2::object::id<ReefGroup>(arg1),
            version  : arg2,
            by       : assert_owner(arg1, arg3, arg4, arg5),
        };
        0x2::event::emit_authenticated<PinnedVersionSet>(v0);
    }

    public fun set_request_claim_policy(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: u8, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_owner(arg1, arg3, arg4, arg5);
        put_request_claim_policy(arg1, arg2, v0);
    }

    public fun set_request_claim_policy_with_db(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg4: u8, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = assert_admin(arg1, arg2, arg3, arg5, arg6, arg7);
        put_request_claim_policy(arg1, arg4, v0);
    }

    public(friend) fun set_sync_state(arg0: &mut ReefGroup, arg1: u64, arg2: bool) {
        arg0.synced_revision = arg1;
        arg0.first_synced = arg2;
    }

    fun share_external_db(arg0: address, arg1: 0x1::option::Option<0x2::object::ID>, arg2: 0x1::option::Option<0x1::type_name::TypeName>, arg3: bool, arg4: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_linkable(arg4, arg5, &arg6, arg0);
        let v0 = 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg4);
        let v1 = 0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry>(arg5);
        let v2 = new(arg0, arg1, 0x1::option::some<0x2::object::ID>(v0), 0x1::option::some<0x2::object::ID>(v1), arg2, arg3, false, false, 0, true, 0x1::string::utf8(b""), 0x1::option::some<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(arg6), arg7, arg8);
        let v3 = 0x2::object::id<ReefGroup>(&v2);
        let v4 = GroupCreated{
            group_id    : v3,
            owner       : arg0,
            app_id      : arg1,
            database_id : 0x1::option::some<0x2::object::ID>(v0),
        };
        0x2::event::emit<GroupCreated>(v4);
        let v5 = DatabaseLinked{
            group_id         : v3,
            database_id      : v0,
            role_registry_id : v1,
            delegation_id    : 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::delegation_get_id(&arg6),
            by               : arg0,
        };
        0x2::event::emit_authenticated<DatabaseLinked>(v5);
        0x2::transfer::share_object<ReefGroup>(v2);
        v3
    }

    fun share_stateless(arg0: address, arg1: 0x1::option::Option<0x2::object::ID>, arg2: 0x1::option::Option<0x1::type_name::TypeName>, arg3: bool, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = new(arg0, arg1, 0x1::option::none<0x2::object::ID>(), 0x1::option::none<0x2::object::ID>(), arg2, arg3, false, false, 0, true, 0x1::string::utf8(b""), 0x1::option::none<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::DatabaseDecryptDelegationCap>(), arg4, arg5);
        let v1 = 0x2::object::id<ReefGroup>(&v0);
        let v2 = GroupCreated{
            group_id    : v1,
            owner       : arg0,
            app_id      : arg1,
            database_id : 0x1::option::none<0x2::object::ID>(),
        };
        0x2::event::emit<GroupCreated>(v2);
        0x2::transfer::share_object<ReefGroup>(v0);
        v1
    }

    public fun sig_scheme_ed25519() : u8 {
        0
    }

    public fun sig_scheme_secp256r1() : u8 {
        2
    }

    fun signer_address_from_key(arg0: u8, arg1: &vector<u8>) : address {
        let v0 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v0, arg0);
        0x1::vector::append<u8>(&mut v0, *arg1);
        0x2::address::from_bytes(0x2::hash::blake2b256(&v0))
    }

    fun sponsor_eligible(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg1: &0x1::option::Option<0x1::type_name::TypeName>) : bool {
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::sponsor_group_witness(arg0);
        0x1::option::is_none<0x1::type_name::TypeName>(&v0) || &v0 == arg1
    }

    public fun start_counts(arg0: &ReefGroup) : &0x2::vec_map::VecMap<0x1::string::String, DayCount> {
        &arg0.start_counts
    }

    public(friend) fun start_counts_mut(arg0: &mut ReefGroup) : &mut 0x2::vec_map::VecMap<0x1::string::String, DayCount> {
        &mut arg0.start_counts
    }

    public fun synced_revision(arg0: &ReefGroup) : u64 {
        arg0.synced_revision
    }

    public fun table_names(arg0: &ReefGroup) : vector<0x1::string::String> {
        let v0 = TableNamesKey{dummy_field: false};
        if (0x2::dynamic_field::exists<TableNamesKey>(&arg0.id, v0)) {
            let v2 = TableNamesKey{dummy_field: false};
            *0x2::dynamic_field::borrow<TableNamesKey, vector<0x1::string::String>>(&arg0.id, v2)
        } else {
            0x1::vector::empty<0x1::string::String>()
        }
    }

    public(friend) fun table_names_key() : TableNamesKey {
        TableNamesKey{dummy_field: false}
    }

    public fun transfer_owner(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefGroup, arg2: address, arg3: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        assert!(!arg1.has_managed_db, 28);
        assert!(0x2::tx_context::sender(arg3) == arg1.owner, 1);
        move_owner(arg1, arg2);
    }

    public fun transfer_owner_with_db(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &mut ReefGroup, arg3: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg5: address, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        assert!(arg2.has_managed_db, 29);
        assert!(is_linked(arg2, arg3, arg4), 3);
        assert!(0x2::tx_context::sender(arg7) == arg2.owner, 1);
        move_owner_with_db(arg0, arg2, arg3, arg4, arg5, arg6, arg7);
    }

    public fun transfer_owner_with_db_and_passkey(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut ReefGroup, arg4: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg5: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::roles::RoleRegistry, arg6: address, arg7: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg3.version);
        assert!(arg3.has_managed_db, 29);
        assert!(is_linked(arg3, arg4, arg5), 3);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg2, arg7, 32, transfer_payload(0x2::object::id<ReefGroup>(arg3), arg6), arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15) == arg3.owner, 1);
        move_owner_with_db(arg0, arg3, arg4, arg5, arg6, arg14, arg15);
    }

    public fun transfer_owner_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefGroup, arg3: address, arg4: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        assert!(!arg2.has_managed_db, 28);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg4, 32, transfer_payload(0x2::object::id<ReefGroup>(arg2), arg3), arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12) == arg2.owner, 1);
        move_owner(arg2, arg3);
    }

    public fun transfer_payload(arg0: 0x2::object::ID, arg1: address) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<address>(&arg1));
        v0
    }

    public(friend) fun uid(arg0: &ReefGroup) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut ReefGroup) : &mut 0x2::object::UID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.version);
        &mut arg0.id
    }

    fun verify_request_claim_signature(arg0: u8, arg1: &vector<u8>, arg2: &vector<u8>, arg3: &vector<u8>) {
        if (arg0 == 0) {
            assert!(0x1::vector::length<u8>(arg1) == 32 && 0x1::vector::length<u8>(arg2) == 64, 25);
            assert!(0x2::ed25519::ed25519_verify(arg2, arg1, arg3), 26);
        } else {
            assert!(arg0 == 2, 25);
            let v0 = if (0x1::vector::length<u8>(arg1) == 33) {
                if (*0x1::vector::borrow<u8>(arg1, 0) == 2 || *0x1::vector::borrow<u8>(arg1, 0) == 3) {
                    0x1::vector::length<u8>(arg2) == 64
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v0, 25);
            assert!(0x2::ecdsa_r1::secp256r1_verify(arg2, arg1, arg3, 1), 26);
        };
    }

    public(friend) fun write_system(arg0: &0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::gate::AbyssConfig, arg1: &ReefGroup, arg2: &mut 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<vector<u8>>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert!(arg1.has_managed_db, 29);
        assert!(arg1.database_id == 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::Database>(arg2)), 3);
        let v0 = 0x1::vector::length<vector<u8>>(&arg5);
        let v1 = 0x1::vector::empty<0x1::string::String>();
        let v2 = 0;
        while (v2 < v0) {
            0x1::vector::push_back<0x1::string::String>(&mut v1, arg3);
            v2 = v2 + 1;
        };
        let v3 = 0x1::vector::empty<0x1::string::String>();
        let v4 = 0;
        while (v4 < v0) {
            0x1::vector::push_back<0x1::string::String>(&mut v3, 0x1::string::utf8(b"policy_member"));
            v4 = v4 + 1;
        };
        let (_, _) = 0xe37ebda6b528146a0d408431f250e620721fb7fa7abc4853a857d6afe3394cd1::database::append_batch_as<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::SystemWriter>(arg0, arg2, 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::system_writer(), arg5, v3, v1, arg4, arg6, arg7);
    }

    // decompiled from Move bytecode v7
}

