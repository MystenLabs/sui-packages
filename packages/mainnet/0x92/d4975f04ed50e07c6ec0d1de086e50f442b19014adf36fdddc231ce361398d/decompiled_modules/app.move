module 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app {
    struct AppContractRegistry has key {
        id: 0x2::object::UID,
        contracts: 0x2::table::Table<address, 0x2::object::ID>,
        version: 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::Min,
    }

    struct ReefApp has key {
        id: 0x2::object::UID,
        owner: address,
        sponsor_group_witness: 0x1::option::Option<0x1::type_name::TypeName>,
        sponsor_purse_id: 0x1::option::Option<0x2::object::ID>,
        allow_tenant_middleware_secrets: bool,
        version: u64,
        contributors: 0x2::vec_set::VecSet<address>,
        bundle_slugs: vector<0x1::string::String>,
        bundles: 0x2::table::Table<0x1::string::String, AppBundle>,
        created_ms: u64,
        updated_ms: u64,
        min: 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::Min,
    }

    struct AppBundle has copy, drop, store {
        blob_id: 0x1::string::String,
        sha256: vector<u8>,
        manifest_sha256: vector<u8>,
        tables: vector<0x1::string::String>,
        contract: 0x1::option::Option<AppContract>,
        version: u64,
        published_ms: u64,
    }

    struct AppContract has copy, drop, store {
        package_id: address,
        original_id: address,
        witness: 0x1::ascii::String,
    }

    struct AppContractKey has copy, drop, store {
        original_id: address,
    }

    struct ExtKey<phantom T0, T1: copy + drop + store> has copy, drop, store {
        key: T1,
    }

    struct AppCreated has copy, drop {
        app_id: 0x2::object::ID,
        owner: address,
        sponsor_group_witness: 0x1::option::Option<0x1::type_name::TypeName>,
    }

    struct BundlePublished has copy, drop {
        app_id: 0x2::object::ID,
        slug: 0x1::string::String,
        blob_id: 0x1::string::String,
        sha256: vector<u8>,
        manifest_sha256: vector<u8>,
        tables: vector<0x1::string::String>,
        contract_package: 0x1::option::Option<address>,
        version: u64,
        by: address,
    }

    struct ContributorSet has copy, drop {
        app_id: 0x2::object::ID,
        contributor: address,
        on: bool,
        by: address,
    }

    struct AppConfigured has copy, drop {
        app_id: 0x2::object::ID,
        sponsor_purse_id: 0x1::option::Option<0x2::object::ID>,
        allow_tenant_middleware_secrets: bool,
        by: address,
    }

    struct AppTransferred has copy, drop {
        app_id: 0x2::object::ID,
        from: address,
        to: address,
    }

    struct BundleRemoved has copy, drop {
        app_id: 0x2::object::ID,
        slug: 0x1::string::String,
        version: u64,
        by: address,
    }

    struct ContractClaimed has copy, drop {
        app_id: 0x2::object::ID,
        original_id: address,
    }

    public fun action_tag_configure_app() : u8 {
        35
    }

    public fun action_tag_publish_bundle() : u8 {
        33
    }

    public fun action_tag_remove_bundle() : u8 {
        37
    }

    public fun action_tag_set_contributor() : u8 {
        34
    }

    public fun action_tag_transfer_app() : u8 {
        36
    }

    public fun allow_tenant_middleware_secrets(arg0: &ReefApp) : bool {
        arg0.allow_tenant_middleware_secrets
    }

    public fun app_of_contract(arg0: &AppContractRegistry, arg1: address) : 0x1::option::Option<0x2::object::ID> {
        if (0x2::table::contains<address, 0x2::object::ID>(&arg0.contracts, arg1)) {
            0x1::option::some<0x2::object::ID>(*0x2::table::borrow<address, 0x2::object::ID>(&arg0.contracts, arg1))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    fun assert_identifier(arg0: &vector<u8>) {
        let v0 = 0x1::vector::length<u8>(arg0);
        assert!(v0 >= 1 && v0 <= 64, 18);
        assert!(is_alpha(*0x1::vector::borrow<u8>(arg0, 0)) || *0x1::vector::borrow<u8>(arg0, 0) == 95, 18);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u8>(arg0)) {
            let v2 = 0x1::vector::borrow<u8>(arg0, v1);
            let v3 = if (is_alpha(*v2)) {
                true
            } else if (is_digit(*v2)) {
                true
            } else {
                *v2 == 95
            };
            assert!(v3, 18);
            v1 = v1 + 1;
        };
    }

    fun assert_slug(arg0: &0x1::string::String) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 >= 2 && v1 <= 32, 3);
        assert!(is_lower(*0x1::vector::borrow<u8>(v0, 0)) && *0x1::vector::borrow<u8>(v0, v1 - 1) != 45, 3);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(v0)) {
            let v3 = 0x1::vector::borrow<u8>(v0, v2);
            let v4 = if (is_lower(*v3)) {
                true
            } else if (is_digit(*v3)) {
                true
            } else {
                *v3 == 45
            };
            assert!(v4, 3);
            v2 = v2 + 1;
        };
    }

    fun assert_table_name(arg0: &0x1::string::String) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 >= 1 && v1 <= 48, 15);
        assert!(is_lower(*0x1::vector::borrow<u8>(v0, 0)), 15);
        let v2 = 0;
        while (v2 < 0x1::vector::length<u8>(v0)) {
            let v3 = 0x1::vector::borrow<u8>(v0, v2);
            let v4 = if (is_lower(*v3)) {
                true
            } else if (is_digit(*v3)) {
                true
            } else {
                *v3 == 95
            };
            assert!(v4, 15);
            v2 = v2 + 1;
        };
        let v5 = b"sqlite_";
        let v6 = if (!starts_with(v0, &v5)) {
            let v7 = b"sys_";
            !starts_with(v0, &v7)
        } else {
            false
        };
        assert!(v6, 15);
    }

    fun attach_contract_slug(arg0: &mut 0x2::object::UID, arg1: address, arg2: 0x1::string::String) {
        let v0 = AppContractKey{original_id: arg1};
        if (!0x2::dynamic_field::exists<AppContractKey>(arg0, v0)) {
            0x2::dynamic_field::add<AppContractKey, vector<0x1::string::String>>(arg0, v0, 0x1::vector::empty<0x1::string::String>());
        };
        let v1 = 0x2::dynamic_field::borrow_mut<AppContractKey, vector<0x1::string::String>>(arg0, v0);
        if (!0x1::vector::contains<0x1::string::String>(v1, &arg2)) {
            0x1::vector::push_back<0x1::string::String>(v1, arg2);
        };
    }

    public fun borrow_bundle(arg0: &ReefApp, arg1: 0x1::string::String) : &AppBundle {
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1), 11);
        0x2::table::borrow<0x1::string::String, AppBundle>(&arg0.bundles, arg1)
    }

    public fun bundle(arg0: &ReefApp, arg1: 0x1::string::String) : AppBundle {
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1), 11);
        *0x2::table::borrow<0x1::string::String, AppBundle>(&arg0.bundles, arg1)
    }

    public fun bundle_blob_id(arg0: &AppBundle) : &0x1::string::String {
        &arg0.blob_id
    }

    public fun bundle_contract(arg0: &AppBundle) : &0x1::option::Option<AppContract> {
        &arg0.contract
    }

    public fun bundle_manifest_sha256(arg0: &AppBundle) : &vector<u8> {
        &arg0.manifest_sha256
    }

    public fun bundle_published_ms(arg0: &AppBundle) : u64 {
        arg0.published_ms
    }

    public fun bundle_sha256(arg0: &AppBundle) : &vector<u8> {
        &arg0.sha256
    }

    public fun bundle_slugs(arg0: &ReefApp) : &vector<0x1::string::String> {
        &arg0.bundle_slugs
    }

    public fun bundle_tables(arg0: &AppBundle) : &vector<0x1::string::String> {
        &arg0.tables
    }

    public fun bundle_version(arg0: &AppBundle) : u64 {
        arg0.version
    }

    public fun configure(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefApp, arg2: 0x1::option::Option<0x2::object::ID>, arg3: bool, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        put_config(arg1, arg2, arg3, device_actor(arg4, arg5, arg6), arg5);
    }

    public fun configure_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefApp, arg3: 0x1::option::Option<0x2::object::ID>, arg4: bool, arg5: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::option::Option<0x2::object::ID>>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<bool>(&arg4));
        put_config(arg2, arg3, arg4, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg5, 35, v1, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg12);
    }

    public fun contract_original_id(arg0: &AppContract) : address {
        arg0.original_id
    }

    public fun contract_package_id(arg0: &AppContract) : address {
        arg0.package_id
    }

    public fun contract_slugs(arg0: &ReefApp, arg1: address) : vector<0x1::string::String> {
        let v0 = AppContractKey{original_id: arg1};
        if (0x2::dynamic_field::exists<AppContractKey>(&arg0.id, v0)) {
            *0x2::dynamic_field::borrow<AppContractKey, vector<0x1::string::String>>(&arg0.id, v0)
        } else {
            0x1::vector::empty<0x1::string::String>()
        }
    }

    public fun contract_witness(arg0: &AppContract) : &0x1::ascii::String {
        &arg0.witness
    }

    public fun contracts_min_version(arg0: &AppContractRegistry) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::min_value(&arg0.version)
    }

    public fun contracts_table_id(arg0: &AppContractRegistry) : 0x2::object::ID {
        0x2::object::id<0x2::table::Table<address, 0x2::object::ID>>(&arg0.contracts)
    }

    public fun contributors(arg0: &ReefApp) : vector<address> {
        0x2::vec_set::into_keys<address>(arg0.contributors)
    }

    public fun create(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg1, arg2, arg3);
        make_app(v0, 0x1::option::none<0x1::type_name::TypeName>(), arg2, arg3)
    }

    public fun create_with_sponsor_witness<T0: drop>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg2, arg3, arg4);
        make_app(v0, 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_original_ids<T0>()), arg3, arg4)
    }

    public fun created_ms(arg0: &ReefApp) : u64 {
        arg0.created_ms
    }

    public fun declares_tables(arg0: &ReefApp) : bool {
        let v0 = &arg0.bundle_slugs;
        let v1 = 0;
        let v2;
        while (v1 < 0x1::vector::length<0x1::string::String>(v0)) {
            if (!0x1::vector::is_empty<0x1::string::String>(&0x2::table::borrow<0x1::string::String, AppBundle>(&arg0.bundles, *0x1::vector::borrow<0x1::string::String>(v0, v1)).tables)) {
                v2 = true;
                return v2
            };
            v1 = v1 + 1;
        };
        v2 = false;
        v2
    }

    fun detach_contract_slug(arg0: &mut 0x2::object::UID, arg1: address, arg2: &0x1::string::String) {
        let v0 = AppContractKey{original_id: arg1};
        if (!0x2::dynamic_field::exists<AppContractKey>(arg0, v0)) {
            return
        };
        let v1 = 0x2::dynamic_field::borrow_mut<AppContractKey, vector<0x1::string::String>>(arg0, v0);
        let v2 = 0;
        let v3;
        while (v2 < 0x1::vector::length<0x1::string::String>(v1)) {
            if (0x1::vector::borrow<0x1::string::String>(v1, v2) == arg2) {
                v3 = 0x1::option::some<u64>(v2);
                /* label 8 */
                if (0x1::option::is_some<u64>(&v3)) {
                    0x1::vector::remove<0x1::string::String>(v1, 0x1::option::destroy_some<u64>(v3));
                };
                if (0x1::vector::is_empty<0x1::string::String>(v1)) {
                    0x2::dynamic_field::remove<AppContractKey, vector<0x1::string::String>>(arg0, v0);
                };
                return
            };
            v2 = v2 + 1;
        };
        v3 = 0x1::option::none<u64>();
        /* goto 8 */
    }

    fun device_actor(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) : address {
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg0, arg1, arg2);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg0, v0), 8);
        v0
    }

    fun drop_bundle(arg0: &mut ReefApp, arg1: 0x1::string::String, arg2: address, arg3: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.min);
        assert!(0x2::vec_set::contains<address>(&arg0.contributors, &arg2), 2);
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1), 11);
        let AppBundle {
            blob_id         : _,
            sha256          : _,
            manifest_sha256 : _,
            tables          : _,
            contract        : v4,
            version         : v5,
            published_ms    : _,
        } = 0x2::table::remove<0x1::string::String, AppBundle>(&mut arg0.bundles, arg1);
        let v7 = v4;
        let v8 = &arg0.bundle_slugs;
        let v9 = 0;
        let v10;
        while (v9 < 0x1::vector::length<0x1::string::String>(v8)) {
            if (0x1::vector::borrow<0x1::string::String>(v8, v9) == &arg1) {
                v10 = 0x1::option::some<u64>(v9);
                /* label 11 */
                if (0x1::option::is_some<u64>(&v10)) {
                    0x1::vector::remove<0x1::string::String>(&mut arg0.bundle_slugs, 0x1::option::destroy_some<u64>(v10));
                };
                if (0x1::option::is_some<AppContract>(&v7)) {
                    let v11 = &mut arg0.id;
                    detach_contract_slug(v11, 0x1::option::borrow<AppContract>(&v7).original_id, &arg1);
                };
                arg0.version = arg0.version + 1;
                arg0.updated_ms = 0x2::clock::timestamp_ms(arg3);
                let v12 = BundleRemoved{
                    app_id  : 0x2::object::id<ReefApp>(arg0),
                    slug    : arg1,
                    version : v5,
                    by      : arg2,
                };
                0x2::event::emit_authenticated<BundleRemoved>(v12);
                return
            };
            v9 = v9 + 1;
        };
        v10 = 0x1::option::none<u64>();
        /* goto 11 */
    }

    public fun ext_add<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut ReefApp, arg4: T1, arg5: T2) {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg3.min);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(!0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 9);
        0x2::dynamic_field::add<ExtKey<T0, T1>, T2>(&mut arg3.id, v0, arg5);
    }

    public fun ext_borrow<T0, T1: copy + drop + store, T2: store>(arg0: &ReefApp, arg1: T1) : &T2 {
        let v0 = ExtKey<T0, T1>{key: arg1};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0), 10);
        0x2::dynamic_field::borrow<ExtKey<T0, T1>, T2>(&arg0.id, v0)
    }

    public fun ext_borrow_mut<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut ReefApp, arg4: T1) : &mut T2 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg3.min);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 10);
        0x2::dynamic_field::borrow_mut<ExtKey<T0, T1>, T2>(&mut arg3.id, v0)
    }

    public fun ext_exists<T0, T1: copy + drop + store>(arg0: &ReefApp, arg1: T1) : bool {
        let v0 = ExtKey<T0, T1>{key: arg1};
        0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0)
    }

    public fun ext_remove<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: &mut ReefApp, arg4: T1) : T2 {
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::assert_extension<T0>(arg2);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg1);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg3.min);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 10);
        0x2::dynamic_field::remove<ExtKey<T0, T1>, T2>(&mut arg3.id, v0)
    }

    public fun has_bundle(arg0: &ReefApp, arg1: 0x1::string::String) : bool {
        0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AppContractRegistry{
            id        : 0x2::object::new(arg0),
            contracts : 0x2::table::new<address, 0x2::object::ID>(arg0),
            version   : 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::new_min(),
        };
        0x2::transfer::share_object<AppContractRegistry>(v0);
    }

    fun is_alpha(arg0: u8) : bool {
        arg0 >= 97 && arg0 <= 122 || arg0 >= 65 && arg0 <= 90
    }

    public fun is_contributor(arg0: &ReefApp, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.contributors, &arg1)
    }

    fun is_digit(arg0: u8) : bool {
        arg0 >= 48 && arg0 <= 57
    }

    fun is_lower(arg0: u8) : bool {
        arg0 >= 97 && arg0 <= 122
    }

    fun make_app(arg0: address, arg1: 0x1::option::Option<0x1::type_name::TypeName>, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = ReefApp{
            id                              : 0x2::object::new(arg3),
            owner                           : arg0,
            sponsor_group_witness           : arg1,
            sponsor_purse_id                : 0x1::option::none<0x2::object::ID>(),
            allow_tenant_middleware_secrets : false,
            version                         : 0,
            contributors                    : 0x2::vec_set::singleton<address>(arg0),
            bundle_slugs                    : 0x1::vector::empty<0x1::string::String>(),
            bundles                         : 0x2::table::new<0x1::string::String, AppBundle>(arg3),
            created_ms                      : v0,
            updated_ms                      : v0,
            min                             : 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::new_min(),
        };
        let v2 = 0x2::object::id<ReefApp>(&v1);
        let v3 = AppCreated{
            app_id                : v2,
            owner                 : arg0,
            sponsor_group_witness : arg1,
        };
        0x2::event::emit<AppCreated>(v3);
        0x2::transfer::share_object<ReefApp>(v1);
        v2
    }

    public fun max_app_tables() : u64 {
        128
    }

    public fun max_bundles() : u64 {
        32
    }

    public fun max_tables() : u64 {
        64
    }

    public fun min_version(arg0: &ReefApp) : u64 {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::min_value(&arg0.min)
    }

    fun move_owner(arg0: &mut ReefApp, arg1: address, arg2: address, arg3: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.min);
        assert!(arg2 == arg0.owner, 1);
        assert!(arg1 != @0x0 && arg1 != arg0.owner, 12);
        if (!0x2::vec_set::contains<address>(&arg0.contributors, &arg1)) {
            assert!(0x2::vec_set::length<address>(&arg0.contributors) < 64, 6);
            0x2::vec_set::insert<address>(&mut arg0.contributors, arg1);
        };
        arg0.owner = arg1;
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg3);
        let v0 = AppTransferred{
            app_id : 0x2::object::id<ReefApp>(arg0),
            from   : arg2,
            to     : arg1,
        };
        0x2::event::emit_authenticated<AppTransferred>(v0);
    }

    public fun owner(arg0: &ReefApp) : address {
        arg0.owner
    }

    public fun proven_contract(arg0: &0x2::package::Publisher, arg1: &0x1::string::String) : AppContract {
        let (v0, v1) = split_type(arg1);
        let v2 = *0x2::package::published_package(arg0);
        let v3 = 0x2::address::from_ascii_bytes(0x1::ascii::as_bytes(&v2));
        0x1::ascii::append(&mut v2, 0x1::ascii::string(b"::"));
        0x1::ascii::append(&mut v2, 0x1::ascii::string(v0));
        0x1::ascii::append(&mut v2, 0x1::ascii::string(b"::"));
        0x1::ascii::append(&mut v2, 0x1::ascii::string(v1));
        AppContract{
            package_id  : v3,
            original_id : v3,
            witness     : v2,
        }
    }

    public fun publish_bundle(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefApp, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<0x1::string::String>, arg7: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        put_bundle(arg1, arg2, arg3, arg4, arg5, arg6, 0x1::option::none<AppContract>(), device_actor(arg7, arg8, arg9), arg8);
    }

    public fun publish_bundle_with_contract(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut AppContractRegistry, arg2: &mut ReefApp, arg3: &0x2::package::Publisher, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: vector<u8>, arg7: vector<u8>, arg8: vector<0x1::string::String>, arg9: 0x1::string::String, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.version);
        put_bundle_with_contract(arg1, arg2, arg4, arg5, arg6, arg7, arg8, proven_contract(arg3, &arg9), device_actor(arg10, arg11, arg12), arg11);
    }

    public fun publish_bundle_with_contract_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut AppContractRegistry, arg3: &mut ReefApp, arg4: &0x2::package::Publisher, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<0x1::string::String>, arg10: 0x1::string::String, arg11: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg12: u64, arg13: u64, arg14: vector<u8>, arg15: vector<u8>, arg16: vector<u8>, arg17: vector<u8>, arg18: &0x2::clock::Clock, arg19: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg2.version);
        let v0 = proven_contract(arg4, &arg10);
        let v1 = 0x1::option::some<AppContract>(v0);
        let v2 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg11, 33, publish_payload(0x2::object::id<ReefApp>(arg3), &arg5, &arg6, &arg7, &arg8, &arg9, &v1), arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19);
        put_bundle_with_contract(arg2, arg3, arg5, arg6, arg7, arg8, arg9, v0, v2, arg18);
    }

    public fun publish_bundle_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefApp, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: vector<0x1::string::String>, arg8: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: u64, arg10: u64, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: vector<u8>, arg15: &0x2::clock::Clock, arg16: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x1::option::none<AppContract>();
        let v1 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg8, 33, publish_payload(0x2::object::id<ReefApp>(arg2), &arg3, &arg4, &arg5, &arg6, &arg7, &v0), arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16);
        put_bundle(arg2, arg3, arg4, arg5, arg6, arg7, v0, v1, arg15);
    }

    public fun publish_payload(arg0: 0x2::object::ID, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: &vector<u8>, arg4: &vector<u8>, arg5: &vector<0x1::string::String>, arg6: &0x1::option::Option<AppContract>) : vector<u8> {
        let v0 = 0x2::bcs::to_bytes<0x2::object::ID>(&arg0);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg1));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::string::String>(arg2));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(arg3));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(arg4));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<0x1::string::String>>(arg5));
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<0x1::option::Option<AppContract>>(arg6));
        v0
    }

    fun put_bundle(arg0: &mut ReefApp, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: vector<0x1::string::String>, arg6: 0x1::option::Option<AppContract>, arg7: address, arg8: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.min);
        assert!(0x2::vec_set::contains<address>(&arg0.contributors, &arg7), 2);
        assert_slug(&arg1);
        let v0 = 0x1::string::length(&arg2);
        assert!(v0 > 0 && v0 <= 256, 5);
        assert!(0x1::vector::length<u8>(&arg3) == 32 && 0x1::vector::length<u8>(&arg4) == 32, 4);
        assert!(0x1::vector::length<0x1::string::String>(&arg5) <= 64, 6);
        let v1 = 0;
        while (v1 < 0x1::vector::length<0x1::string::String>(&arg5)) {
            assert_table_name(0x1::vector::borrow<0x1::string::String>(&arg5, v1));
            let v2 = v1 + 1;
            while (v2 < 0x1::vector::length<0x1::string::String>(&arg5)) {
                assert!(0x1::vector::borrow<0x1::string::String>(&arg5, v2) != 0x1::vector::borrow<0x1::string::String>(&arg5, v1), 16);
                v2 = v2 + 1;
            };
            v1 = v1 + 1;
        };
        let v3 = 0x1::vector::length<0x1::string::String>(&arg5);
        let v4 = &arg0.bundle_slugs;
        let v5 = 0;
        while (v5 < 0x1::vector::length<0x1::string::String>(v4)) {
            let v6 = 0x1::vector::borrow<0x1::string::String>(v4, v5);
            if (v6 != &arg1) {
                let v7 = 0x2::table::borrow<0x1::string::String, AppBundle>(&arg0.bundles, *v6);
                let v8 = &arg5;
                let v9 = 0;
                while (v9 < 0x1::vector::length<0x1::string::String>(v8)) {
                    assert!(!0x1::vector::contains<0x1::string::String>(&v7.tables, 0x1::vector::borrow<0x1::string::String>(v8, v9)), 17);
                    v9 = v9 + 1;
                };
                v3 = v3 + 0x1::vector::length<0x1::string::String>(&v7.tables);
            };
            v5 = v5 + 1;
        };
        assert!(v3 <= 128, 6);
        let v10 = 0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1);
        if (v10) {
            let v11 = 0x2::table::borrow<0x1::string::String, AppBundle>(&arg0.bundles, arg1).contract;
            if (0x1::option::is_some<AppContract>(&v11)) {
                let v12 = 0x1::option::borrow<AppContract>(&v11).original_id;
                let v13 = 0x1::option::is_some<AppContract>(&arg6) && 0x1::option::borrow<AppContract>(&arg6).original_id == v12;
                if (!v13) {
                    let v14 = &mut arg0.id;
                    detach_contract_slug(v14, v12, &arg1);
                };
            };
        } else {
            assert!(0x1::vector::length<0x1::string::String>(&arg0.bundle_slugs) < 32, 6);
            0x1::vector::push_back<0x1::string::String>(&mut arg0.bundle_slugs, arg1);
        };
        if (0x1::option::is_some<AppContract>(&arg6)) {
            let v15 = &mut arg0.id;
            attach_contract_slug(v15, 0x1::option::borrow<AppContract>(&arg6).original_id, arg1);
        };
        arg0.version = arg0.version + 1;
        let v16 = 0x2::clock::timestamp_ms(arg8);
        let v17 = &arg6;
        let v18 = if (0x1::option::is_some<AppContract>(v17)) {
            0x1::option::some<address>(0x1::option::borrow<AppContract>(v17).package_id)
        } else {
            0x1::option::none<address>()
        };
        let v19 = AppBundle{
            blob_id         : arg2,
            sha256          : arg3,
            manifest_sha256 : arg4,
            tables          : arg5,
            contract        : arg6,
            version         : arg0.version,
            published_ms    : v16,
        };
        if (v10) {
            *0x2::table::borrow_mut<0x1::string::String, AppBundle>(&mut arg0.bundles, arg1) = v19;
        } else {
            0x2::table::add<0x1::string::String, AppBundle>(&mut arg0.bundles, arg1, v19);
        };
        arg0.updated_ms = v16;
        let v20 = BundlePublished{
            app_id           : 0x2::object::id<ReefApp>(arg0),
            slug             : arg1,
            blob_id          : arg2,
            sha256           : arg3,
            manifest_sha256  : arg4,
            tables           : arg5,
            contract_package : v18,
            version          : arg0.version,
            by               : arg7,
        };
        0x2::event::emit_authenticated<BundlePublished>(v20);
    }

    fun put_bundle_with_contract(arg0: &mut AppContractRegistry, arg1: &mut ReefApp, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: vector<0x1::string::String>, arg7: AppContract, arg8: address, arg9: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg1.min);
        assert!(0x2::vec_set::contains<address>(&arg1.contributors, &arg8), 2);
        let v0 = 0x2::object::id<ReefApp>(arg1);
        let v1 = arg7.original_id;
        if (0x2::table::contains<address, 0x2::object::ID>(&arg0.contracts, v1)) {
            assert!(*0x2::table::borrow<address, 0x2::object::ID>(&arg0.contracts, v1) == v0, 19);
        } else {
            0x2::table::add<address, 0x2::object::ID>(&mut arg0.contracts, v1, v0);
            let v2 = ContractClaimed{
                app_id      : v0,
                original_id : v1,
            };
            0x2::event::emit_authenticated<ContractClaimed>(v2);
        };
        put_bundle(arg1, arg2, arg3, arg4, arg5, arg6, 0x1::option::some<AppContract>(arg7), arg8, arg9);
    }

    fun put_config(arg0: &mut ReefApp, arg1: 0x1::option::Option<0x2::object::ID>, arg2: bool, arg3: address, arg4: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.min);
        assert!(arg3 == arg0.owner, 1);
        arg0.sponsor_purse_id = arg1;
        arg0.allow_tenant_middleware_secrets = arg2;
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg4);
        let v0 = AppConfigured{
            app_id                          : 0x2::object::id<ReefApp>(arg0),
            sponsor_purse_id                : arg1,
            allow_tenant_middleware_secrets : arg2,
            by                              : arg3,
        };
        0x2::event::emit_authenticated<AppConfigured>(v0);
    }

    fun put_contributor(arg0: &mut ReefApp, arg1: address, arg2: bool, arg3: address, arg4: &0x2::clock::Clock) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.min);
        assert!(arg3 == arg0.owner, 1);
        if (arg2) {
            if (!0x2::vec_set::contains<address>(&arg0.contributors, &arg1)) {
                assert!(0x2::vec_set::length<address>(&arg0.contributors) < 64, 6);
                0x2::vec_set::insert<address>(&mut arg0.contributors, arg1);
            };
        } else {
            assert!(arg1 != arg0.owner, 7);
            if (0x2::vec_set::contains<address>(&arg0.contributors, &arg1)) {
                0x2::vec_set::remove<address>(&mut arg0.contributors, &arg1);
            };
        };
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg4);
        let v0 = ContributorSet{
            app_id      : 0x2::object::id<ReefApp>(arg0),
            contributor : arg1,
            on          : arg2,
            by          : arg3,
        };
        0x2::event::emit_authenticated<ContributorSet>(v0);
    }

    public fun raise_contracts_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut AppContractRegistry, arg2: u64) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::raise_min(0x2::object::id<AppContractRegistry>(arg1), &mut arg1.version, arg2);
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut ReefApp, arg2: u64) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::raise_min(0x2::object::id<ReefApp>(arg1), &mut arg1.min, arg2);
    }

    public fun remove_bundle(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefApp, arg2: 0x1::string::String, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        drop_bundle(arg1, arg2, device_actor(arg3, arg4, arg5), arg4);
    }

    public fun remove_bundle_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefApp, arg3: 0x1::string::String, arg4: u64, arg5: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg2.bundles, arg3), 11);
        assert!(0x2::table::borrow<0x1::string::String, AppBundle>(&arg2.bundles, arg3).version == arg4, 13);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::string::String>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u64>(&arg4));
        drop_bundle(arg2, arg3, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg5, 37, v1, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg12);
    }

    public fun set_contributor(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefApp, arg2: address, arg3: bool, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        put_contributor(arg1, arg2, arg3, device_actor(arg4, arg5, arg6), arg5);
    }

    public fun set_contributor_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefApp, arg3: address, arg4: bool, arg5: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<address>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<bool>(&arg4));
        put_contributor(arg2, arg3, arg4, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg5, 34, v1, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg12);
    }

    fun split_type(arg0: &0x1::string::String) : (vector<u8>, vector<u8>) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::string::utf8(b"::");
        let v2 = 0x1::string::index_of(arg0, &v1);
        let v3 = b"";
        let v4 = b"";
        let v5 = 0;
        while (v5 < 0x1::vector::length<u8>(v0)) {
            if (v5 < v2) {
                0x1::vector::push_back<u8>(&mut v3, *0x1::vector::borrow<u8>(v0, v5));
            } else if (v5 >= v2 + 2) {
                0x1::vector::push_back<u8>(&mut v4, *0x1::vector::borrow<u8>(v0, v5));
            };
            v5 = v5 + 1;
        };
        assert_identifier(&v3);
        assert_identifier(&v4);
        (v3, v4)
    }

    public fun sponsor_group_witness(arg0: &ReefApp) : 0x1::option::Option<0x1::type_name::TypeName> {
        arg0.sponsor_group_witness
    }

    public fun sponsor_purse_id(arg0: &ReefApp) : 0x1::option::Option<0x2::object::ID> {
        arg0.sponsor_purse_id
    }

    fun starts_with(arg0: &vector<u8>, arg1: &vector<u8>) : bool {
        if (0x1::vector::length<u8>(arg0) < 0x1::vector::length<u8>(arg1)) {
            return false
        };
        let v0 = 0;
        while (v0 < 0x1::vector::length<u8>(arg1)) {
            if (*0x1::vector::borrow<u8>(arg0, v0) != *0x1::vector::borrow<u8>(arg1, v0)) {
                return false
            };
            v0 = v0 + 1;
        };
        true
    }

    public fun transfer_owner(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &mut ReefApp, arg2: address, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg5);
        if (v0 != arg1.owner || 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::has_grant(arg3, v0)) {
            assert!(device_actor(arg3, arg4, arg5) != arg1.owner && v0 != arg1.owner, 14);
            abort 1
        };
        move_owner(arg1, arg2, v0, arg4);
    }

    public fun transfer_owner_with_passkey(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut ReefApp, arg3: address, arg4: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<address>(&arg3));
        move_owner(arg2, arg3, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::ComputeWitness>(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::witness::w(), arg1, arg4, 36, v1, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12), arg11);
    }

    public(friend) fun uid(arg0: &ReefApp) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut ReefApp) : &mut 0x2::object::UID {
        0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::check_min(&arg0.min);
        &mut arg0.id
    }

    public fun updated_ms(arg0: &ReefApp) : u64 {
        arg0.updated_ms
    }

    public fun version(arg0: &ReefApp) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

