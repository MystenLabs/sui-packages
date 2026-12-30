module 0x6b50143adbd5fce767ca5fefeb45aced2f7fd00ca11c60f3c33333417b2323c::run_log {
    struct AdminCap has store, key {
        id: 0x2::object::UID,
    }

    struct RunLog has key {
        id: 0x2::object::UID,
        referee: vector<u8>,
        runs: u64,
        cruise_runs: u64,
        cup_runs: u64,
        demo_runs: u64,
        meters: u64,
        recorded: 0x2::table::Table<vector<u8>, bool>,
    }

    struct Record has copy, drop {
        log: address,
        run_id: vector<u8>,
        player: address,
        mode: u8,
        week: u64,
        name: 0x1::string::String,
        ship: 0x1::string::String,
        meters: u64,
        near_misses: u64,
        points: u64,
        duration_ms: u64,
        steps: u64,
        stardust: u64,
        lives_used: u64,
        seed: vector<u8>,
        path_hash: vector<u8>,
        blob_id: 0x1::string::String,
        finished_ms: u64,
    }

    struct RunRecorded has copy, drop {
        number: u64,
        run_id: vector<u8>,
        player: address,
        mode: u8,
        week: u64,
        name: 0x1::string::String,
        ship: 0x1::string::String,
        meters: u64,
        near_misses: u64,
        points: u64,
        duration_ms: u64,
        steps: u64,
        stardust: u64,
        lives_used: u64,
        seed: vector<u8>,
        path_hash: vector<u8>,
        blob_id: 0x1::string::String,
        finished_ms: u64,
    }

    struct RefereeSet has copy, drop {
        key: vector<u8>,
    }

    public fun cruise_runs(arg0: &RunLog) : u64 {
        arg0.cruise_runs
    }

    public fun cup_runs(arg0: &RunLog) : u64 {
        arg0.cup_runs
    }

    public fun demo_runs(arg0: &RunLog) : u64 {
        arg0.demo_runs
    }

    fun init(arg0: &mut 0x2::tx_context::TxContext) {
        let v0 = RunLog{
            id          : 0x2::object::new(arg0),
            referee     : b"",
            runs        : 0,
            cruise_runs : 0,
            cup_runs    : 0,
            demo_runs   : 0,
            meters      : 0,
            recorded    : 0x2::table::new<vector<u8>, bool>(arg0),
        };
        0x2::transfer::share_object<RunLog>(v0);
        let v1 = AdminCap{id: 0x2::object::new(arg0)};
        0x2::transfer::transfer<AdminCap>(v1, 0x2::tx_context::sender(arg0));
    }

    public fun is_recorded(arg0: &RunLog, arg1: vector<u8>) : bool {
        0x2::table::contains<vector<u8>, bool>(&arg0.recorded, arg1)
    }

    fun parse(arg0: vector<u8>) : Record {
        let v0 = 0x2::bcs::new(arg0);
        assert!(0x2::bcs::peel_vec_u8(&mut v0) == b"spacesurf:log:v1", 5);
        let v1 = 0x2::bcs::peel_vec_u8(&mut v0);
        assert!(0x1::vector::length<u8>(&v1) >= 8 && 0x1::vector::length<u8>(&v1) <= 64, 5);
        let v2 = 0x2::bcs::peel_u8(&mut v0);
        let v3 = if (v2 == 0) {
            true
        } else if (v2 == 1) {
            true
        } else {
            v2 == 2
        };
        assert!(v3, 5);
        let v4 = &mut v0;
        let v5 = &mut v0;
        let v6 = 0x2::bcs::peel_vec_u8(&mut v0);
        assert!(0x1::vector::length<u8>(&v6) <= 64, 5);
        let v7 = 0x2::bcs::peel_vec_u8(&mut v0);
        assert!(0x1::vector::length<u8>(&v7) <= 64, 5);
        let v8 = &mut v0;
        let v9 = 0x2::bcs::into_remainder_bytes(v0);
        assert!(0x1::vector::is_empty<u8>(&v9), 5);
        Record{
            log         : 0x2::bcs::peel_address(&mut v0),
            run_id      : v1,
            player      : 0x2::bcs::peel_address(&mut v0),
            mode        : v2,
            week        : 0x2::bcs::peel_u64(&mut v0),
            name        : peel_string(v4, 32),
            ship        : peel_string(v5, 32),
            meters      : 0x2::bcs::peel_u64(&mut v0),
            near_misses : 0x2::bcs::peel_u64(&mut v0),
            points      : 0x2::bcs::peel_u64(&mut v0),
            duration_ms : 0x2::bcs::peel_u64(&mut v0),
            steps       : 0x2::bcs::peel_u64(&mut v0),
            stardust    : 0x2::bcs::peel_u64(&mut v0),
            lives_used  : 0x2::bcs::peel_u64(&mut v0),
            seed        : v6,
            path_hash   : v7,
            blob_id     : peel_string(v8, 64),
            finished_ms : 0x2::bcs::peel_u64(&mut v0),
        }
    }

    fun peel_string(arg0: &mut 0x2::bcs::BCS, arg1: u64) : 0x1::string::String {
        let v0 = 0x2::bcs::peel_vec_u8(arg0);
        assert!(0x1::vector::length<u8>(&v0) <= arg1, 5);
        let v1 = 0x1::string::try_utf8(v0);
        assert!(0x1::option::is_some<0x1::string::String>(&v1), 5);
        0x1::option::destroy_some<0x1::string::String>(v1)
    }

    public fun record(arg0: &mut RunLog, arg1: vector<u8>, arg2: vector<u8>) {
        let v0 = 0x2::object::id_address<RunLog>(arg0);
        record_at(arg0, v0, arg1, arg2);
    }

    fun record_at(arg0: &mut RunLog, arg1: address, arg2: vector<u8>, arg3: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg0.referee) == 32, 1);
        assert!(0x2::ed25519::ed25519_verify(&arg3, &arg0.referee, &arg2), 2);
        let v0 = parse(arg2);
        assert!(v0.log == arg1, 3);
        assert!(!0x2::table::contains<vector<u8>, bool>(&arg0.recorded, v0.run_id), 4);
        0x2::table::add<vector<u8>, bool>(&mut arg0.recorded, v0.run_id, true);
        arg0.runs = arg0.runs + 1;
        if (v0.mode == 1) {
            arg0.cup_runs = arg0.cup_runs + 1;
        } else if (v0.mode == 2) {
            arg0.demo_runs = arg0.demo_runs + 1;
        } else {
            arg0.cruise_runs = arg0.cruise_runs + 1;
        };
        arg0.meters = arg0.meters + v0.meters;
        let Record {
            log         : _,
            run_id      : v2,
            player      : v3,
            mode        : v4,
            week        : v5,
            name        : v6,
            ship        : v7,
            meters      : v8,
            near_misses : v9,
            points      : v10,
            duration_ms : v11,
            steps       : v12,
            stardust    : v13,
            lives_used  : v14,
            seed        : v15,
            path_hash   : v16,
            blob_id     : v17,
            finished_ms : v18,
        } = v0;
        let v19 = RunRecorded{
            number      : arg0.runs,
            run_id      : v2,
            player      : v3,
            mode        : v4,
            week        : v5,
            name        : v6,
            ship        : v7,
            meters      : v8,
            near_misses : v9,
            points      : v10,
            duration_ms : v11,
            steps       : v12,
            stardust    : v13,
            lives_used  : v14,
            seed        : v15,
            path_hash   : v16,
            blob_id     : v17,
            finished_ms : v18,
        };
        0x2::event::emit<RunRecorded>(v19);
    }

    public fun referee(arg0: &RunLog) : vector<u8> {
        arg0.referee
    }

    public fun runs(arg0: &RunLog) : u64 {
        arg0.runs
    }

    public fun set_referee(arg0: &AdminCap, arg1: &mut RunLog, arg2: vector<u8>) {
        assert!(0x1::vector::length<u8>(&arg2) == 32, 6);
        arg1.referee = arg2;
        let v0 = RefereeSet{key: arg2};
        0x2::event::emit<RefereeSet>(v0);
    }

    public fun total_meters(arg0: &RunLog) : u64 {
        arg0.meters
    }

    // decompiled from Move bytecode v7
}

