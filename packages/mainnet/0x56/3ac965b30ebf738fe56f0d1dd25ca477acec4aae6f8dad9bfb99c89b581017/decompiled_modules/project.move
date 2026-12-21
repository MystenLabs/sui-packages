module 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project {
    struct Project has key {
        id: 0x2::object::UID,
        app_id: 0x2::object::ID,
        slug: 0x1::string::String,
        name: 0x1::string::String,
        description: 0x1::string::String,
        icon: 0x1::string::String,
        category: 0x1::string::String,
        homepage: 0x1::string::String,
        listed: bool,
        settings: 0x1::string::String,
        data_mode: u8,
        layout_blob_id: 0x1::option::Option<0x1::string::String>,
        layout_sha256: 0x1::option::Option<vector<u8>>,
        bundle_names: 0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String>,
        shared_group: 0x1::option::Option<0x2::object::ID>,
        revision: u64,
        created_ms: u64,
        updated_ms: u64,
        version: 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::Min,
    }

    struct ProjectCreated has copy, drop {
        project_id: 0x2::object::ID,
        app_id: 0x2::object::ID,
        slug: 0x1::string::String,
        owner: address,
    }

    struct ProjectUpdated has copy, drop {
        project_id: 0x2::object::ID,
        revision: u64,
        by: address,
    }

    struct BundleNameSet has copy, drop {
        project_id: 0x2::object::ID,
        slug: 0x1::string::String,
        name: 0x1::string::String,
        revision: u64,
        by: address,
    }

    struct BundleNameRemoved has copy, drop {
        project_id: 0x2::object::ID,
        slug: 0x1::string::String,
        revision: u64,
        by: address,
    }

    struct SharedGroupSet has copy, drop {
        project_id: 0x2::object::ID,
        group_id: 0x2::object::ID,
        by: address,
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Project, arg2: u64) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::raise_min(0x2::object::id<Project>(arg1), &mut arg1.version, arg2);
    }

    public fun action_tag_clear_layout() : u8 {
        50
    }

    public fun action_tag_set_layout() : u8 {
        49
    }

    public fun app_id(arg0: &Project) : 0x2::object::ID {
        arg0.app_id
    }

    fun approved(arg0: &Project, arg1: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg2: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg3: u8, arg4: vector<u8>, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : address {
        let v0 = 0x2::object::id<Project>(arg0);
        let v1 = 0x2::bcs::to_bytes<0x2::object::ID>(&v0);
        0x1::vector::append<u8>(&mut v1, arg4);
        0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::verify_action_for<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness::MorphingWitness>(0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness::w(), arg1, arg2, arg3, v1, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
    }

    fun assert_app(arg0: &Project, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp) {
        assert!(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg1) == arg0.app_id, 14);
    }

    fun assert_contributor(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg1: address) {
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::is_contributor(arg0, arg1), 1);
    }

    fun assert_info(arg0: &0x1::string::String, arg1: &0x1::string::String, arg2: &0x1::string::String, arg3: &0x1::string::String, arg4: &0x1::string::String) {
        assert_len(arg0, 64);
        assert_len(arg1, 2000);
        assert_len(arg2, 16384);
        assert_len(arg3, 128);
        assert_len(arg4, 128 * 2);
    }

    fun assert_len(arg0: &0x1::string::String, arg1: u64) {
        assert!(0x1::string::length(arg0) <= arg1, 4);
    }

    fun assert_slug(arg0: &0x1::string::String, arg1: u64, arg2: u64) {
        let v0 = 0x1::string::as_bytes(arg0);
        let v1 = 0x1::vector::length<u8>(v0);
        assert!(v1 >= arg1 && v1 <= arg2, 3);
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

    public fun bundle_name(arg0: &Project, arg1: &0x1::string::String) : 0x1::option::Option<0x1::string::String> {
        if (0x2::vec_map::contains<0x1::string::String, 0x1::string::String>(&arg0.bundle_names, arg1)) {
            0x1::option::some<0x1::string::String>(*0x2::vec_map::get<0x1::string::String, 0x1::string::String>(&arg0.bundle_names, arg1))
        } else {
            0x1::option::none<0x1::string::String>()
        }
    }

    public fun bundle_name_count(arg0: &Project) : u64 {
        0x2::vec_map::length<0x1::string::String, 0x1::string::String>(&arg0.bundle_names)
    }

    public fun bundle_names(arg0: &Project) : &0x2::vec_map::VecMap<0x1::string::String, 0x1::string::String> {
        &arg0.bundle_names
    }

    public fun category(arg0: &Project) : &0x1::string::String {
        &arg0.category
    }

    public(friend) fun check_current(arg0: &Project) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg0.version);
    }

    public(friend) entry fun clear_layout(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        drop_layout(arg1, arg2, device_actor(arg3, arg4, arg5), arg4);
    }

    public(friend) entry fun clear_layout_with_passkey(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg4: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: u64, arg6: u64, arg7: vector<u8>, arg8: vector<u8>, arg9: vector<u8>, arg10: vector<u8>, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        let v0 = approved(arg1, arg3, arg4, 50, b"", arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12);
        drop_layout(arg1, arg2, v0, arg11);
    }

    fun contributor(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg1: address) : address {
        assert_contributor(arg0, arg1);
        arg1
    }

    public(friend) entry fun create(arg0: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::gate::ComputeConfig, arg1: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg2: &mut 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::registry::StoreRegistry, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: u8, arg10: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg1);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::registry::check_current(arg2);
        assert_slug(&arg3, 3, 48);
        assert_info(&arg4, &arg5, &arg6, &arg7, &arg8);
        assert!(arg9 == 0 || arg9 == 1, 9);
        let v0 = 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::create_with_sponsor_witness<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness::MorphingWitness>(0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::witness::w(), arg0, arg10, arg11, arg12);
        let v1 = 0x2::clock::timestamp_ms(arg11);
        let v2 = Project{
            id             : 0x2::object::new(arg12),
            app_id         : v0,
            slug           : arg3,
            name           : arg4,
            description    : arg5,
            icon           : arg6,
            category       : arg7,
            homepage       : arg8,
            listed         : true,
            settings       : 0x1::string::utf8(b"{}"),
            data_mode      : arg9,
            layout_blob_id : 0x1::option::none<0x1::string::String>(),
            layout_sha256  : 0x1::option::none<vector<u8>>(),
            bundle_names   : 0x2::vec_map::empty<0x1::string::String, 0x1::string::String>(),
            shared_group   : 0x1::option::none<0x2::object::ID>(),
            revision       : 1,
            created_ms     : v1,
            updated_ms     : v1,
            version        : 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::new_min(),
        };
        let v3 = 0x2::object::id<Project>(&v2);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::registry::claim_slug(arg2, arg3, v3);
        let v4 = ProjectCreated{
            project_id : v3,
            app_id     : v0,
            slug       : arg3,
            owner      : 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg10, arg11, arg12),
        };
        0x2::event::emit_authenticated<ProjectCreated>(v4);
        0x2::transfer::share_object<Project>(v2);
        v3
    }

    public fun created_ms(arg0: &Project) : u64 {
        arg0.created_ms
    }

    public fun data_mode(arg0: &Project) : u8 {
        arg0.data_mode
    }

    public fun data_personal() : u8 {
        0
    }

    public fun data_shared() : u8 {
        1
    }

    public fun description(arg0: &Project) : &0x1::string::String {
        &arg0.description
    }

    fun device_actor(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg1: &0x2::clock::Clock, arg2: &0x2::tx_context::TxContext) : address {
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg0, arg1, arg2);
        assert!(!0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::is_passkey_account(arg0, v0), 15);
        v0
    }

    fun drop_layout(arg0: &mut Project, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg2: address, arg3: &0x2::clock::Clock) {
        assert_contributor(arg1, arg2);
        arg0.layout_blob_id = 0x1::option::none<0x1::string::String>();
        arg0.layout_sha256 = 0x1::option::none<vector<u8>>();
        touch(arg0, arg2, arg3);
    }

    public fun homepage(arg0: &Project) : &0x1::string::String {
        &arg0.homepage
    }

    public fun icon(arg0: &Project) : &0x1::string::String {
        &arg0.icon
    }

    fun is_digit(arg0: u8) : bool {
        arg0 >= 48 && arg0 <= 57
    }

    public fun is_listed(arg0: &Project) : bool {
        arg0.listed
    }

    fun is_lower(arg0: u8) : bool {
        arg0 >= 97 && arg0 <= 122
    }

    public fun layout_blob_id(arg0: &Project) : &0x1::option::Option<0x1::string::String> {
        &arg0.layout_blob_id
    }

    public fun layout_sha256(arg0: &Project) : &0x1::option::Option<vector<u8>> {
        &arg0.layout_sha256
    }

    public fun max_bundle_names() : u64 {
        32
    }

    public fun min_version(arg0: &Project) : u64 {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::min_value(&arg0.version)
    }

    public fun name(arg0: &Project) : &0x1::string::String {
        &arg0.name
    }

    fun put_layout(arg0: &mut Project, arg1: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg2: 0x1::string::String, arg3: vector<u8>, arg4: address, arg5: &0x2::clock::Clock) {
        assert_contributor(arg1, arg4);
        let v0 = 0x1::string::length(&arg2);
        assert!(v0 > 0 && v0 <= 256, 4);
        assert!(0x1::vector::length<u8>(&arg3) == 32, 12);
        arg0.layout_blob_id = 0x1::option::some<0x1::string::String>(arg2);
        arg0.layout_sha256 = 0x1::option::some<vector<u8>>(arg3);
        touch(arg0, arg4, arg5);
    }

    public(friend) entry fun remove_bundle_name(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: 0x1::string::String, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        let v0 = contributor(arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6));
        assert!(0x2::vec_map::contains<0x1::string::String, 0x1::string::String>(&arg1.bundle_names, &arg3), 5);
        let (_, _) = 0x2::vec_map::remove<0x1::string::String, 0x1::string::String>(&mut arg1.bundle_names, &arg3);
        touch(arg1, v0, arg5);
        let v3 = BundleNameRemoved{
            project_id : 0x2::object::id<Project>(arg1),
            slug       : arg3,
            revision   : arg1.revision,
            by         : v0,
        };
        0x2::event::emit_authenticated<BundleNameRemoved>(v3);
    }

    public fun revision(arg0: &Project) : u64 {
        arg0.revision
    }

    public(friend) entry fun set_bundle_name(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        let v0 = contributor(arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg5, arg6, arg7));
        assert_slug(&arg3, 2, 32);
        assert_len(&arg4, 64);
        if (0x2::vec_map::contains<0x1::string::String, 0x1::string::String>(&arg1.bundle_names, &arg3)) {
            *0x2::vec_map::get_mut<0x1::string::String, 0x1::string::String>(&mut arg1.bundle_names, &arg3) = arg4;
        } else {
            assert!(0x2::vec_map::length<0x1::string::String, 0x1::string::String>(&arg1.bundle_names) < 32, 8);
            0x2::vec_map::insert<0x1::string::String, 0x1::string::String>(&mut arg1.bundle_names, arg3, arg4);
        };
        touch(arg1, v0, arg6);
        let v1 = BundleNameSet{
            project_id : 0x2::object::id<Project>(arg1),
            slug       : arg3,
            name       : arg4,
            revision   : arg1.revision,
            by         : v0,
        };
        0x2::event::emit_authenticated<BundleNameSet>(v1);
    }

    public(friend) entry fun set_data_mode(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: u8, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        assert!(arg3 == 0 || arg3 == 1, 9);
        arg1.data_mode = arg3;
        touch(arg1, contributor(arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6)), arg5);
    }

    public(friend) entry fun set_layout(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: 0x1::string::String, arg4: vector<u8>, arg5: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        put_layout(arg1, arg2, arg3, arg4, device_actor(arg5, arg6, arg7), arg6);
    }

    public(friend) entry fun set_layout_with_passkey(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg4: 0x1::string::String, arg5: vector<u8>, arg6: &mut 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: vector<u8>, arg11: vector<u8>, arg12: vector<u8>, arg13: &0x2::clock::Clock, arg14: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        let v0 = 0x2::bcs::to_bytes<0x1::string::String>(&arg4);
        0x1::vector::append<u8>(&mut v0, 0x2::bcs::to_bytes<vector<u8>>(&arg5));
        let v1 = approved(arg1, arg3, arg6, 49, v0, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14);
        put_layout(arg1, arg2, arg4, arg5, v1, arg13);
    }

    public(friend) entry fun set_listed(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: bool, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        assert!(v0 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg2), 2);
        arg1.listed = arg3;
        touch(arg1, v0, arg5);
    }

    public(friend) entry fun set_settings(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: 0x1::string::String, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        assert_len(&arg3, 4096);
        arg1.settings = arg3;
        touch(arg1, contributor(arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6)), arg5);
    }

    public(friend) entry fun set_shared_group(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        assert!(0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::app_id(arg3) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp>(arg2)), 18);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        assert!(v0 == 0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::owner(arg2), 2);
        let v1 = 0x2::object::id<0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::group::ReefGroup>(arg3);
        arg1.shared_group = 0x1::option::some<0x2::object::ID>(v1);
        touch(arg1, v0, arg5);
        let v2 = SharedGroupSet{
            project_id : 0x2::object::id<Project>(arg1),
            group_id   : v1,
            by         : v0,
        };
        0x2::event::emit_authenticated<SharedGroupSet>(v2);
    }

    public fun settings(arg0: &Project) : &0x1::string::String {
        &arg0.settings
    }

    public fun shared_group(arg0: &Project) : 0x1::option::Option<0x2::object::ID> {
        arg0.shared_group
    }

    public fun slug(arg0: &Project) : &0x1::string::String {
        &arg0.slug
    }

    fun touch(arg0: &mut Project, arg1: address, arg2: &0x2::clock::Clock) {
        arg0.revision = arg0.revision + 1;
        arg0.updated_ms = 0x2::clock::timestamp_ms(arg2);
        let v0 = ProjectUpdated{
            project_id : 0x2::object::id<Project>(arg0),
            revision   : arg0.revision,
            by         : arg1,
        };
        0x2::event::emit_authenticated<ProjectUpdated>(v0);
    }

    public(friend) entry fun update_info(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Project, arg2: &0x92d4975f04ed50e07c6ec0d1de086e50f442b19014adf36fdddc231ce361398d::app::ReefApp, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert_app(arg1, arg2);
        assert_info(&arg3, &arg4, &arg5, &arg6, &arg7);
        arg1.name = arg3;
        arg1.description = arg4;
        arg1.icon = arg5;
        arg1.category = arg6;
        arg1.homepage = arg7;
        touch(arg1, contributor(arg2, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg8, arg9, arg10)), arg9);
    }

    public fun updated_ms(arg0: &Project) : u64 {
        arg0.updated_ms
    }

    // decompiled from Move bytecode v7
}

