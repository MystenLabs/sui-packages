module 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::app {
    struct ReefApp has key {
        id: 0x2::object::UID,
        owner: address,
        contributors: 0x2::vec_set::VecSet<address>,
        version: u64,
        bundles: 0x2::table::Table<0x1::string::String, AppBundle>,
        sponsor_purse_id: 0x1::option::Option<0x2::object::ID>,
        allow_tenant_middleware_secrets: bool,
        created_ms: u64,
        updated_ms: u64,
        min: 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::Min,
    }

    struct AppBundle has copy, drop, store {
        blob_id: 0x1::string::String,
        sha256: vector<u8>,
        manifest_sha256: vector<u8>,
        version: u64,
        published_ms: u64,
    }

    struct ExtKey<phantom T0, T1: copy + drop + store> has copy, drop, store {
        key: T1,
    }

    struct AppCreated has copy, drop {
        app_id: 0x2::object::ID,
        owner: address,
    }

    struct BundlePublished has copy, drop {
        app_id: 0x2::object::ID,
        slug: 0x1::string::String,
        blob_id: 0x1::string::String,
        sha256: vector<u8>,
        manifest_sha256: vector<u8>,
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

    fun assert_slug(arg0: &0x1::string::String) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 >= 2 && v1 <= 32, 3);
        let v2 = if (*0x1::vector::borrow<u8>(v0, 0) >= 97) {
            if (*0x1::vector::borrow<u8>(v0, 0) <= 122) {
                *0x1::vector::borrow<u8>(v0, v1 - 1) != 45
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 3);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u8>(v0)) {
            let v4 = 0x1::vector::borrow<u8>(v0, v3);
            let v5 = if (*v4 >= 97 && *v4 <= 122) {
                true
            } else if (*v4 >= 48 && *v4 <= 57) {
                true
            } else {
                *v4 == 45
            };
            assert!(v5, 3);
            v3 = v3 + 1;
        };
    }

    public fun bundle(arg0: &ReefApp, arg1: 0x1::string::String) : AppBundle {
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1), 11);
        *0x2::table::borrow<0x1::string::String, AppBundle>(&arg0.bundles, arg1)
    }

    public fun bundle_blob_id(arg0: &AppBundle) : &0x1::string::String {
        &arg0.blob_id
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

    public fun bundle_version(arg0: &AppBundle) : u64 {
        arg0.version
    }

    public fun configure(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefApp, arg2: 0x1::option::Option<0x2::object::ID>, arg3: bool, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        put_config(arg1, arg2, arg3, device_actor(arg4, arg5, arg6), arg5);
    }

    public fun configure_with_passkey(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefApp, arg3: 0x1::option::Option<0x2::object::ID>, arg4: bool, arg5: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::option::Option<0x2::object::ID>>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<bool>(&arg4));
        put_config(arg2, arg3, arg4, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::verify_action_for<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::ComputeWitness>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::w(), arg1, arg5, 35, v1, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg12);
    }

    public fun contributors(arg0: &ReefApp) : vector<address> {
        0x2::vec_set::into_keys<address>(arg0.contributors)
    }

    public fun create(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg2: &0x2::clock::Clock, arg3: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg1, arg2, arg3);
        let v1 = 0x2::clock::timestamp_ms(arg2);
        let v2 = ReefApp{
            id                              : 0x2::object::new(arg3),
            owner                           : v0,
            contributors                    : 0x2::vec_set::singleton<address>(v0),
            version                         : 0,
            bundles                         : 0x2::table::new<0x1::string::String, AppBundle>(arg3),
            sponsor_purse_id                : 0x1::option::none<0x2::object::ID>(),
            allow_tenant_middleware_secrets : false,
            created_ms                      : v1,
            updated_ms                      : v1,
            min                             : 0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::new_min(),
        };
        let v3 = 0x2::object::id<ReefApp>(&v2);
        let v4 = AppCreated{
            app_id : v3,
            owner  : v0,
        };
        0x2::event::emit<AppCreated>(v4);
        0x2::transfer::share_object<ReefApp>(v2);
        v3
    }

    public fun created_ms(arg0: &ReefApp) : u64 {
        arg0.created_ms
    }

    fun device_actor(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) : address {
        let v0 = 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::actor(arg0, arg1, arg2);
        assert!(!0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::is_passkey_account(arg0, v0), 8);
        v0
    }

    fun drop_bundle(arg0: &mut ReefApp, arg1: 0x1::string::String, arg2: address, arg3: &0x2::clock::Clock) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.min);
        assert!(0x2::vec_set::contains<address>(&arg0.contributors, &arg2), 2);
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1), 11);
        let AppBundle {
            blob_id         : _,
            sha256          : _,
            manifest_sha256 : _,
            version         : v3,
            published_ms    : _,
        } = 0x2::table::remove<0x1::string::String, AppBundle>(&mut arg0.bundles, arg1);
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg3);
        let v5 = BundleRemoved{
            app_id  : 0x2::object::id<ReefApp>(arg0),
            slug    : arg1,
            version : v3,
            by      : arg2,
        };
        0x2::event::emit_authenticated<BundleRemoved>(v5);
    }

    public fun ext_add<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg3: &mut ReefApp, arg4: T1, arg5: T2) {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_extension<T0>(arg2);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg3.min);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(!0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 9);
        0x2::dynamic_field::add<ExtKey<T0, T1>, T2>(&mut arg3.id, v0, arg5);
    }

    public fun ext_borrow<T0, T1: copy + drop + store, T2: store>(arg0: &ReefApp, arg1: T1) : &T2 {
        let v0 = ExtKey<T0, T1>{key: arg1};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0), 10);
        0x2::dynamic_field::borrow<ExtKey<T0, T1>, T2>(&arg0.id, v0)
    }

    public fun ext_borrow_mut<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg3: &mut ReefApp, arg4: T1) : &mut T2 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_extension<T0>(arg2);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg3.min);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 10);
        0x2::dynamic_field::borrow_mut<ExtKey<T0, T1>, T2>(&mut arg3.id, v0)
    }

    public fun ext_exists<T0, T1: copy + drop + store>(arg0: &ReefApp, arg1: T1) : bool {
        let v0 = ExtKey<T0, T1>{key: arg1};
        0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg0.id, v0)
    }

    public fun ext_remove<T0: drop, T1: copy + drop + store, T2: store>(arg0: T0, arg1: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg2: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg3: &mut ReefApp, arg4: T1) : T2 {
        0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::assert_extension<T0>(arg2);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg1);
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg3.min);
        let v0 = ExtKey<T0, T1>{key: arg4};
        assert!(0x2::dynamic_field::exists<ExtKey<T0, T1>>(&arg3.id, v0), 10);
        0x2::dynamic_field::remove<ExtKey<T0, T1>, T2>(&mut arg3.id, v0)
    }

    public fun has_bundle(arg0: &ReefApp, arg1: 0x1::string::String) : bool {
        0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1)
    }

    public fun is_contributor(arg0: &ReefApp, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.contributors, &arg1)
    }

    public fun min_version(arg0: &ReefApp) : u64 {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::min_value(&arg0.min)
    }

    fun move_owner(arg0: &mut ReefApp, arg1: address, arg2: address, arg3: &0x2::clock::Clock) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.min);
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

    public fun publish_bundle(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefApp, arg2: 0x1::string::String, arg3: 0x1::string::String, arg4: vector<u8>, arg5: vector<u8>, arg6: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        put_bundle(arg1, arg2, arg3, arg4, arg5, device_actor(arg6, arg7, arg8), arg7);
    }

    public fun publish_bundle_with_passkey(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefApp, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: vector<u8>, arg6: vector<u8>, arg7: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg8: u64, arg9: u64, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: vector<u8>, arg14: &0x2::clock::Clock, arg15: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::string::String>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::string::String>(&arg4));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<u8>>(&arg5));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<vector<u8>>(&arg6));
        put_bundle(arg2, arg3, arg4, arg5, arg6, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::verify_action_for<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::ComputeWitness>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::w(), arg1, arg7, 33, v1, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15), arg14);
    }

    fun put_bundle(arg0: &mut ReefApp, arg1: 0x1::string::String, arg2: 0x1::string::String, arg3: vector<u8>, arg4: vector<u8>, arg5: address, arg6: &0x2::clock::Clock) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.min);
        assert!(0x2::vec_set::contains<address>(&arg0.contributors, &arg5), 2);
        assert_slug(&arg1);
        let v0 = 0x1::string::length(&arg2);
        assert!(v0 > 0 && v0 <= 256, 5);
        assert!(0x1::vector::length<u8>(&arg3) == 32 && 0x1::vector::length<u8>(&arg4) == 32, 4);
        arg0.version = arg0.version + 1;
        let v1 = 0x2::clock::timestamp_ms(arg6);
        let v2 = AppBundle{
            blob_id         : arg2,
            sha256          : arg3,
            manifest_sha256 : arg4,
            version         : arg0.version,
            published_ms    : v1,
        };
        if (0x2::table::contains<0x1::string::String, AppBundle>(&arg0.bundles, arg1)) {
            *0x2::table::borrow_mut<0x1::string::String, AppBundle>(&mut arg0.bundles, arg1) = v2;
        } else {
            0x2::table::add<0x1::string::String, AppBundle>(&mut arg0.bundles, arg1, v2);
        };
        arg0.updated_ms = v1;
        let v3 = BundlePublished{
            app_id          : 0x2::object::id<ReefApp>(arg0),
            slug            : arg1,
            blob_id         : arg2,
            sha256          : arg3,
            manifest_sha256 : arg4,
            version         : arg0.version,
            by              : arg5,
        };
        0x2::event::emit_authenticated<BundlePublished>(v3);
    }

    fun put_config(arg0: &mut ReefApp, arg1: 0x1::option::Option<0x2::object::ID>, arg2: bool, arg3: address, arg4: &0x2::clock::Clock) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.min);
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
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.min);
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

    public fun raise_min(arg0: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::AdminCap, arg1: &mut ReefApp, arg2: u64) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::raise_min(0x2::object::id<ReefApp>(arg1), &mut arg1.min, arg2);
    }

    public fun remove_bundle(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefApp, arg2: 0x1::string::String, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        drop_bundle(arg1, arg2, device_actor(arg3, arg4, arg5), arg4);
    }

    public fun remove_bundle_with_passkey(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefApp, arg3: 0x1::string::String, arg4: u64, arg5: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        assert!(0x2::table::contains<0x1::string::String, AppBundle>(&arg2.bundles, arg3), 11);
        assert!(0x2::table::borrow<0x1::string::String, AppBundle>(&arg2.bundles, arg3).version == arg4, 13);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<0x1::string::String>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<u64>(&arg4));
        drop_bundle(arg2, arg3, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::verify_action_for<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::ComputeWitness>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::w(), arg1, arg5, 37, v1, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg12);
    }

    public fun set_contributor(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefApp, arg2: address, arg3: bool, arg4: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        put_contributor(arg1, arg2, arg3, device_actor(arg4, arg5, arg6), arg5);
    }

    public fun set_contributor_with_passkey(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefApp, arg3: address, arg4: bool, arg5: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg6: u64, arg7: u64, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: &0x2::clock::Clock, arg13: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<address>(&arg3));
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<bool>(&arg4));
        put_contributor(arg2, arg3, arg4, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::verify_action_for<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::ComputeWitness>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::w(), arg1, arg5, 34, v1, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13), arg12);
    }

    public fun sponsor_purse_id(arg0: &ReefApp) : 0x1::option::Option<0x2::object::ID> {
        arg0.sponsor_purse_id
    }

    public fun transfer_owner(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &mut ReefApp, arg2: address, arg3: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x2::tx_context::sender(arg5);
        if (v0 != arg1.owner || 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::has_grant(arg3, v0)) {
            assert!(device_actor(arg3, arg4, arg5) != arg1.owner && v0 != arg1.owner, 14);
            abort 1
        };
        move_owner(arg1, arg2, v0, arg4);
    }

    public fun transfer_owner_with_passkey(arg0: &0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::ComputeConfig, arg1: &0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::registry::ReefRegistry, arg2: &mut ReefApp, arg3: address, arg4: &mut 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::Sessions, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check(arg0);
        let v0 = 0x2::object::id<ReefApp>(arg2);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, 0x2::bcs::to_bytes<address>(&arg3));
        move_owner(arg2, arg3, 0x66d3b4e577029025a5cf3fe2cbf6c63990d2b322fe1e520630c9a90b95faf44c::session::verify_action_for<0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::ComputeWitness>(0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::witness::w(), arg1, arg4, 36, v1, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12), arg11);
    }

    public(friend) fun uid(arg0: &ReefApp) : &0x2::object::UID {
        &arg0.id
    }

    public(friend) fun uid_mut(arg0: &mut ReefApp) : &mut 0x2::object::UID {
        0x4e5a750f62142b0caa6f1411d7db8aaa4a85fdac2c4919217b5aa24007f56173::gate::check_min(&arg0.min);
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

