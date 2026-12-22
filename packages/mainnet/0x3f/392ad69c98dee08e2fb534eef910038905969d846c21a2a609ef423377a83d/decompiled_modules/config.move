module 0xcc59815b79ce4c86172b694bfabc10bd23549a71135a7651f150cbff0ad5aaee::config {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct Config has key {
        id: 0x2::object::UID,
        version: u64,
        problem_publishers: 0x2::table::Table<address, bool>,
        recorder: address,
    }

    public fun add_problem_publisher(arg0: &AdminCap, arg1: &mut Config, arg2: address) {
        assert_version(arg1);
        assert!(!0x2::table::contains<address, bool>(&arg1.problem_publishers, arg2), 13906834401976975366);
        0x2::table::add<address, bool>(&mut arg1.problem_publishers, arg2, true);
    }

    public(friend) fun assert_version(arg0: &Config) {
        assert!(arg0.version == 3, 13906834569480437762);
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = Config{
            id                 : 0x2::object::new(arg0),
            version            : 3,
            problem_publishers : 0x2::table::new<address, bool>(arg0),
            recorder           : 0x2::tx_context::sender(arg0),
        };
        0x2::transfer::share_object<Config>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::public_transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_problem_publisher(arg0: &Config, arg1: address) : bool {
        0x2::table::contains<address, bool>(&arg0.problem_publishers, arg1)
    }

    public fun migrate(arg0: &AdminCap, arg1: &mut Config) {
        assert!(arg1.version < 3, 13906834474991288324);
        arg1.version = 3;
    }

    public fun recorder(arg0: &Config) : address {
        arg0.recorder
    }

    public fun remove_problem_publisher(arg0: &AdminCap, arg1: &mut Config, arg2: address) {
        assert_version(arg1);
        assert!(0x2::table::contains<address, bool>(&arg1.problem_publishers, arg2), 13906834427746910216);
        0x2::table::remove<address, bool>(&mut arg1.problem_publishers, arg2);
    }

    public fun set_recorder(arg0: &AdminCap, arg1: &mut Config, arg2: address) {
        assert_version(arg1);
        arg1.recorder = arg2;
    }

    public(friend) fun uid_mut(arg0: &mut Config) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun version(arg0: &Config) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

