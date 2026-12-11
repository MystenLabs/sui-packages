module 0x3ff9de33db46741d6b9abf0b02e3ea4c6f1815a3bfc2830c0fd9637c93089839::config {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Config has key {
        id: 0x2::object::UID,
        version: u64,
        paused: bool,
        max_ttl_ms: u64,
    }

    struct ConfigUpdated has copy, drop {
        paused: bool,
        max_ttl_ms: u64,
        version: u64,
    }

    public fun assert_active(arg0: &Config) {
        assert!(arg0.version == 1, 0);
        assert!(!arg0.paused, 1);
    }

    fun emit_updated(arg0: &Config) {
        let v0 = ConfigUpdated{
            paused     : arg0.paused,
            max_ttl_ms : arg0.max_ttl_ms,
            version    : arg0.version,
        };
        0x2::event::emit<ConfigUpdated>(v0);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v0, 0x2::tx_context::sender(arg0));
        let v1 = Config{
            id         : 0x2::object::new(arg0),
            version    : 1,
            paused     : false,
            max_ttl_ms : 10000,
        };
        0x2::transfer::share_object<Config>(v1);
    }

    public fun is_paused(arg0: &Config) : bool {
        arg0.paused
    }

    public fun max_ttl_ms(arg0: &Config) : u64 {
        arg0.max_ttl_ms
    }

    public fun migrate(arg0: &AdminCap, arg1: &mut Config) {
        assert!(arg1.version < 1, 3);
        arg1.version = 1;
        emit_updated(arg1);
    }

    public fun set_max_ttl_ms(arg0: &AdminCap, arg1: &mut Config, arg2: u64) {
        assert!(arg2 > 0 && arg2 <= 60000, 2);
        arg1.max_ttl_ms = arg2;
        emit_updated(arg1);
    }

    public fun set_paused(arg0: &AdminCap, arg1: &mut Config, arg2: bool) {
        arg1.paused = arg2;
        emit_updated(arg1);
    }

    public fun version(arg0: &Config) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

