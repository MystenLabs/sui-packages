module 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::library {
    struct Library has key {
        id: 0x2::object::UID,
        entries: 0x2::table::Table<address, vector<Install>>,
        version: 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::Min,
    }

    struct Install has copy, drop, store {
        project: 0x2::object::ID,
        installed_ms: u64,
    }

    struct AppInstalled has copy, drop {
        project: 0x2::object::ID,
        account: address,
        installed_ms: u64,
    }

    struct AppUninstalled has copy, drop {
        project: 0x2::object::ID,
        account: address,
    }

    public(friend) fun add(arg0: &mut Library, arg1: address, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) : bool {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg0.version);
        if (!0x2::table::contains<address, vector<Install>>(&arg0.entries, arg1)) {
            0x2::table::add<address, vector<Install>>(&mut arg0.entries, arg1, 0x1::vector::empty<Install>());
        };
        let v0 = 0x2::table::borrow_mut<address, vector<Install>>(&mut arg0.entries, arg1);
        let v1 = index_of(v0, arg2);
        if (0x1::option::is_some<u64>(&v1)) {
            return false
        };
        assert!(0x1::vector::length<Install>(v0) < 500, 1);
        let v2 = 0x2::clock::timestamp_ms(arg3);
        let v3 = Install{
            project      : arg2,
            installed_ms : v2,
        };
        0x1::vector::push_back<Install>(v0, v3);
        let v4 = AppInstalled{
            project      : arg2,
            account      : arg1,
            installed_ms : v2,
        };
        0x2::event::emit_authenticated<AppInstalled>(v4);
        true
    }

    public fun raise_min(arg0: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::registry::AdminCap, arg1: &mut Library, arg2: u64) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::raise_min(0x2::object::id<Library>(arg1), &mut arg1.version, arg2);
    }

    public fun count(arg0: &Library, arg1: address) : u64 {
        if (0x2::table::contains<address, vector<Install>>(&arg0.entries, arg1)) {
            0x1::vector::length<Install>(0x2::table::borrow<address, vector<Install>>(&arg0.entries, arg1))
        } else {
            0
        }
    }

    fun index_of(arg0: &vector<Install>, arg1: 0x2::object::ID) : 0x1::option::Option<u64> {
        let v0 = 0;
        let v1;
        while (v0 < 0x1::vector::length<Install>(arg0)) {
            if (0x1::vector::borrow<Install>(arg0, v0).project == arg1) {
                v1 = 0x1::option::some<u64>(v0);
                return v1
            };
            v0 = v0 + 1;
        };
        v1 = 0x1::option::none<u64>();
        v1
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Library{
            id      : 0x2::object::new(arg0),
            entries : 0x2::table::new<address, vector<Install>>(arg0),
            version : 0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::new_min(),
        };
        0x2::transfer::share_object<Library>(v0);
    }

    public(friend) entry fun install(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Library, arg2: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        add(arg1, 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5), 0x2::object::id<0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::project::Project>(arg2), arg4);
    }

    public fun install_project(arg0: &Install) : 0x2::object::ID {
        arg0.project
    }

    public fun install_time(arg0: &Install) : u64 {
        arg0.installed_ms
    }

    public fun installs(arg0: &Library, arg1: address) : vector<Install> {
        if (0x2::table::contains<address, vector<Install>>(&arg0.entries, arg1)) {
            *0x2::table::borrow<address, vector<Install>>(&arg0.entries, arg1)
        } else {
            0x1::vector::empty<Install>()
        }
    }

    public fun is_installed(arg0: &Library, arg1: address, arg2: 0x2::object::ID) : bool {
        if (0x2::table::contains<address, vector<Install>>(&arg0.entries, arg1)) {
            let v1 = index_of(0x2::table::borrow<address, vector<Install>>(&arg0.entries, arg1), arg2);
            0x1::option::is_some<u64>(&v1)
        } else {
            false
        }
    }

    public fun max_installs() : u64 {
        500
    }

    public fun min_version(arg0: &Library) : u64 {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::min_value(&arg0.version)
    }

    public(friend) entry fun uninstall(arg0: &0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::MorphingConfig, arg1: &mut Library, arg2: 0x2::object::ID, arg3: &0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::Sessions, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check(arg0);
        0x19940077e34e3d059ffdb259bd8b3a445fe7a6a20674d0fe5907b73cbe8de290::gate::check_min(&arg1.version);
        let v0 = 0x221d74bcc4d5c34b11b4d6712d04d3a1a8c49349a07ccdb77308af822b43c355::session::actor(arg3, arg4, arg5);
        if (!0x2::table::contains<address, vector<Install>>(&arg1.entries, v0)) {
            return
        };
        let v1 = 0x2::table::borrow_mut<address, vector<Install>>(&mut arg1.entries, v0);
        let v2 = index_of(v1, arg2);
        if (0x1::option::is_none<u64>(&v2)) {
            return
        };
        0x1::vector::remove<Install>(v1, 0x1::option::destroy_some<u64>(v2));
        if (0x1::vector::is_empty<Install>(v1)) {
            0x2::table::remove<address, vector<Install>>(&mut arg1.entries, v0);
        };
        let v3 = AppUninstalled{
            project : arg2,
            account : v0,
        };
        0x2::event::emit_authenticated<AppUninstalled>(v3);
    }

    // decompiled from Move bytecode v7
}

