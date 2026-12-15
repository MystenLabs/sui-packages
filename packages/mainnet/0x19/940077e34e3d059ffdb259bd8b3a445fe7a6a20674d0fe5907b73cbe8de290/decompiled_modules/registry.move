module 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::registry {
    struct StoreRegistry has key {
        id: 0x2::object::UID,
        slugs: 0x2::table::Table<0x1::string::String, 0x2::object::ID>,
        delisted: 0x2::table::Table<0x2::object::ID, bool>,
        reports: 0x2::table::Table<0x2::object::ID, u64>,
        version: 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::Min,
    }

    struct ReportKey has copy, drop, store {
        project_id: 0x2::object::ID,
        reporter: address,
    }

    struct ProjectDelisted has copy, drop {
        project_id: 0x2::object::ID,
        by: address,
        reason: 0x1::string::String,
        at_ms: u64,
    }

    struct ProjectRelisted has copy, drop {
        project_id: 0x2::object::ID,
        by: address,
        reason: 0x1::string::String,
        at_ms: u64,
    }

    struct ProjectReported has copy, drop {
        project_id: 0x2::object::ID,
        reporter: address,
        reason: 0x1::string::String,
        reports: u64,
        at_ms: u64,
    }

    struct SlugClaimed has copy, drop {
        project_id: 0x2::object::ID,
        slug: 0x1::string::String,
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut StoreRegistry, arg2: u64) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::raise_min(0x2::object::id<StoreRegistry>(arg1), &mut arg1.version, arg2);
    }

    public(friend) fun check_current(arg0: &StoreRegistry) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg0.version);
    }

    public(friend) fun claim_slug(arg0: &mut StoreRegistry, arg1: 0x1::string::String, arg2: 0x2::object::ID) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg0.version);
        assert!(!0x2::table::contains<0x1::string::String, 0x2::object::ID>(&arg0.slugs, arg1), 6);
        0x2::table::add<0x1::string::String, 0x2::object::ID>(&mut arg0.slugs, arg1, arg2);
        let v0 = SlugClaimed{
            project_id : arg2,
            slug       : arg1,
        };
        0x2::event::emit_authenticated<SlugClaimed>(v0);
    }

    public(friend) entry fun delist(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut StoreRegistry, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: 0x2::object::ID, arg4: 0x1::string::String, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert!(!0x2::table::contains<0x2::object::ID, bool>(&arg1.delisted, arg3), 2);
        0x2::table::add<0x2::object::ID, bool>(&mut arg1.delisted, arg3, true);
        let v0 = ProjectDelisted{
            project_id : arg3,
            by         : moderator(arg2, &arg4, arg6),
            reason     : arg4,
            at_ms      : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit_authenticated<ProjectDelisted>(v0);
    }

    public fun delisted_id(arg0: &StoreRegistry) : 0x2::object::ID {
        0x2::object::id<0x2::table::Table<0x2::object::ID, bool>>(&arg0.delisted)
    }

    public fun has_reported(arg0: &StoreRegistry, arg1: 0x2::object::ID, arg2: address) : bool {
        let v0 = ReportKey{
            project_id : arg1,
            reporter   : arg2,
        };
        0x2::dynamic_field::exists<ReportKey>(&arg0.id, v0)
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = StoreRegistry{
            id       : 0x2::object::new(arg0),
            slugs    : 0x2::table::new<0x1::string::String, 0x2::object::ID>(arg0),
            delisted : 0x2::table::new<0x2::object::ID, bool>(arg0),
            reports  : 0x2::table::new<0x2::object::ID, u64>(arg0),
            version  : 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::new_min(),
        };
        0x2::transfer::share_object<StoreRegistry>(v0);
    }

    public fun is_delisted(arg0: &StoreRegistry, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, bool>(&arg0.delisted, arg1)
    }

    public fun max_reason() : u64 {
        1000
    }

    public fun min_version(arg0: &StoreRegistry) : u64 {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::min_value(&arg0.version)
    }

    fun moderator(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg1: &0x1::string::String, arg2: &0x2::tx_context::TxContext) : address {
        assert!(0x1::string::length(arg1) <= 1000, 5);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::is_moderator(arg0, v0), 1);
        v0
    }

    public fun project_of_slug(arg0: &StoreRegistry, arg1: 0x1::string::String) : 0x1::option::Option<0x2::object::ID> {
        if (0x2::table::contains<0x1::string::String, 0x2::object::ID>(&arg0.slugs, arg1)) {
            0x1::option::some<0x2::object::ID>(*0x2::table::borrow<0x1::string::String, 0x2::object::ID>(&arg0.slugs, arg1))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public(friend) entry fun relist(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut StoreRegistry, arg2: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::ReefRegistry, arg3: 0x2::object::ID, arg4: 0x1::string::String, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert!(0x2::table::contains<0x2::object::ID, bool>(&arg1.delisted, arg3), 3);
        0x2::table::remove<0x2::object::ID, bool>(&mut arg1.delisted, arg3);
        let v0 = ProjectRelisted{
            project_id : arg3,
            by         : moderator(arg2, &arg4, arg6),
            reason     : arg4,
            at_ms      : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit_authenticated<ProjectRelisted>(v0);
    }

    public(friend) entry fun report(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut StoreRegistry, arg2: 0x2::object::ID, arg3: 0x1::string::String, arg4: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        assert!(0x1::string::length(&arg3) <= 1000, 5);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg4, arg5, arg6);
        let v1 = ReportKey{
            project_id : arg2,
            reporter   : v0,
        };
        assert!(!0x2::dynamic_field::exists<ReportKey>(&arg1.id, v1), 4);
        0x2::dynamic_field::add<ReportKey, bool>(&mut arg1.id, v1, true);
        let v2 = if (0x2::table::contains<0x2::object::ID, u64>(&arg1.reports, arg2)) {
            let v3 = 0x2::table::borrow_mut<0x2::object::ID, u64>(&mut arg1.reports, arg2);
            *v3 = *v3 + 1;
            *v3
        } else {
            0x2::table::add<0x2::object::ID, u64>(&mut arg1.reports, arg2, 1);
            1
        };
        let v4 = ProjectReported{
            project_id : arg2,
            reporter   : v0,
            reason     : arg3,
            reports    : v2,
            at_ms      : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit_authenticated<ProjectReported>(v4);
    }

    public fun report_count(arg0: &StoreRegistry, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, u64>(&arg0.reports, arg1)) {
            *0x2::table::borrow<0x2::object::ID, u64>(&arg0.reports, arg1)
        } else {
            0
        }
    }

    public fun slugs_id(arg0: &StoreRegistry) : 0x2::object::ID {
        0x2::object::id<0x2::table::Table<0x1::string::String, 0x2::object::ID>>(&arg0.slugs)
    }

    // decompiled from Move bytecode v7
}

