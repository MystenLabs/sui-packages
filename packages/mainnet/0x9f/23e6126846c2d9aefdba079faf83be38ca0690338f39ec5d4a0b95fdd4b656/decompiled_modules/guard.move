module 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::guard {
    struct Guard has key {
        id: 0x2::object::UID,
        version: u64,
        paused_until_ms: u64,
        active_pause_cap: 0x2::object::ID,
        history: vector<PauseRecord>,
    }

    struct PauseRecord has copy, drop, store {
        start_ms: u64,
        end_ms: u64,
    }

    struct PauseCap has store, key {
        id: 0x2::object::UID,
        guard_id: 0x2::object::ID,
    }

    struct GuardCreated has copy, drop {
        guard_id: 0x2::object::ID,
        pause_cap_id: 0x2::object::ID,
    }

    struct Paused has copy, drop {
        guard_id: 0x2::object::ID,
        cap_id: 0x1::option::Option<0x2::object::ID>,
        until_ms: u64,
        by_admin: bool,
        budget_used_ms: u64,
    }

    struct Unpaused has copy, drop {
        guard_id: 0x2::object::ID,
        at_ms: u64,
    }

    struct PauseCapRotated has copy, drop {
        guard_id: 0x2::object::ID,
        old: 0x2::object::ID,
        new: 0x2::object::ID,
    }

    public(friend) fun assert_version(arg0: &Guard) {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::assert_current(arg0.version);
    }

    public fun active_pause_cap(arg0: &Guard) : 0x2::object::ID {
        arg0.active_pause_cap
    }

    fun assert_active_cap(arg0: &PauseCap, arg1: &Guard) {
        assert!(arg0.guard_id == 0x2::object::id<Guard>(arg1) && 0x2::object::id<PauseCap>(arg0) == arg1.active_pause_cap, 13906835604567818246);
    }

    public(friend) fun assert_not_paused(arg0: &Guard, arg1: &0x2::clock::Clock) {
        assert_version(arg0);
        assert!(!is_paused(arg0, arg1), 13906835162186711054);
    }

    public fun create(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::Emission<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>, arg2: &mut 0x2::tx_context::TxContext) : PauseCap {
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::assert_version<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1);
        let v0 = 0x2::object::new(arg2);
        let v1 = 0x2::object::uid_to_inner(&v0);
        0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::emission::register_guard<0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::ddeoktst3::DDEOKTST3>(arg1, v1);
        let v2 = PauseCap{
            id       : 0x2::object::new(arg2),
            guard_id : v1,
        };
        let v3 = 0x2::object::id<PauseCap>(&v2);
        let v4 = Guard{
            id               : v0,
            version          : 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::current(),
            paused_until_ms  : 0,
            active_pause_cap : v3,
            history          : 0x1::vector::empty<PauseRecord>(),
        };
        0x2::transfer::share_object<Guard>(v4);
        let v5 = GuardCreated{
            guard_id     : v1,
            pause_cap_id : v3,
        };
        0x2::event::emit<GuardCreated>(v5);
        v2
    }

    public fun history(arg0: &Guard) : vector<PauseRecord> {
        arg0.history
    }

    public fun hot_key_can_pause(arg0: &Guard, arg1: &0x2::clock::Clock) : bool {
        if (is_paused(arg0, arg1)) {
            return false
        };
        let v0 = pause_budget_used_ms(arg0, arg1) + 259200000;
        if (0x2::clock::timestamp_ms(arg1) - arg0.paused_until_ms >= 86400000) {
            if (pauses_in_window(arg0, arg1) < 4) {
                if (v0 <= 259200000) {
                    v0 <= 518400000
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_paused(arg0: &Guard, arg1: &0x2::clock::Clock) : bool {
        0x2::clock::timestamp_ms(arg1) < arg0.paused_until_ms
    }

    public fun max_pauses_per_window() : u64 {
        4
    }

    public fun migrate(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Guard) {
        arg1.version = 0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::version::upgrade_from(0x2::object::id<Guard>(arg1), arg1.version);
    }

    public fun next_pause_allowed_ms(arg0: &Guard) : u64 {
        arg0.paused_until_ms + 86400000
    }

    public fun pause(arg0: &PauseCap, arg1: &mut Guard, arg2: &0x2::clock::Clock) {
        assert_version(arg1);
        assert_active_cap(arg0, arg1);
        assert!(!is_paused(arg1, arg2), 13906834943142985736);
        assert!(0x2::clock::timestamp_ms(arg2) - arg1.paused_until_ms >= 86400000, 13906834951733051402);
        assert!(pause_budget_used_ms(arg1, arg2) + 259200000 <= 259200000, 13906834960323641364);
        start_pause(arg1, 0x1::option::some<0x2::object::ID>(0x2::object::id<PauseCap>(arg0)), arg2);
    }

    public fun pause_admin(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Guard, arg2: &0x2::clock::Clock) {
        assert_version(arg1);
        assert!(!is_paused(arg1, arg2), 13906834990387625992);
        start_pause(arg1, 0x1::option::none<0x2::object::ID>(), arg2);
    }

    public fun pause_budget_left_ms(arg0: &Guard, arg1: &0x2::clock::Clock) : u64 {
        let v0 = pause_budget_used_ms(arg0, arg1);
        if (v0 < 518400000) {
            518400000 - v0
        } else {
            0
        }
    }

    public fun pause_budget_ms() : u64 {
        518400000
    }

    public fun pause_budget_used_ms(arg0: &Guard, arg1: &0x2::clock::Clock) : u64 {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        used_between(arg0, window_start(v0), v0)
    }

    public fun pause_duration_ms() : u64 {
        259200000
    }

    public fun paused_until_ms(arg0: &Guard) : u64 {
        arg0.paused_until_ms
    }

    public fun pauses_in_window(arg0: &Guard, arg1: &0x2::clock::Clock) : u64 {
        let v0 = &arg0.history;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<PauseRecord>(v0)) {
            if (0x1::vector::borrow<PauseRecord>(v0, v2).end_ms > window_start(0x2::clock::timestamp_ms(arg1))) {
                v1 = v1 + 1;
            };
            v2 = v2 + 1;
        };
        v1
    }

    public fun repause_gap_ms() : u64 {
        86400000
    }

    public fun rotate_pause_cap(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Guard, arg2: &mut 0x2::tx_context::TxContext) : PauseCap {
        assert_version(arg1);
        let v0 = 0x2::object::id<Guard>(arg1);
        let v1 = PauseCap{
            id       : 0x2::object::new(arg2),
            guard_id : v0,
        };
        let v2 = 0x2::object::id<PauseCap>(&v1);
        arg1.active_pause_cap = v2;
        let v3 = PauseCapRotated{
            guard_id : v0,
            old      : arg1.active_pause_cap,
            new      : v2,
        };
        0x2::event::emit<PauseCapRotated>(v3);
        v1
    }

    fun start_pause(arg0: &mut Guard, arg1: 0x1::option::Option<0x2::object::ID>, arg2: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = window_start(v0);
        let v2 = 0x1::vector::empty<PauseRecord>();
        let v3 = arg0.history;
        0x1::vector::reverse<PauseRecord>(&mut v3);
        let v4 = 0;
        while (v4 < 0x1::vector::length<PauseRecord>(&v3)) {
            let v5 = 0x1::vector::pop_back<PauseRecord>(&mut v3);
            if (v5.end_ms > v1) {
                0x1::vector::push_back<PauseRecord>(&mut v2, v5);
            };
            v4 = v4 + 1;
        };
        0x1::vector::destroy_empty<PauseRecord>(v3);
        arg0.history = v2;
        assert!(0x1::vector::length<PauseRecord>(&arg0.history) < 4, 13906835694762786832);
        let v6 = used_between(arg0, v1, v0) + 259200000;
        assert!(v6 <= 518400000, 13906835703352852498);
        let v7 = v0 + 259200000;
        let v8 = PauseRecord{
            start_ms : v0,
            end_ms   : v7,
        };
        0x1::vector::push_back<PauseRecord>(&mut arg0.history, v8);
        arg0.paused_until_ms = v7;
        let v9 = Paused{
            guard_id       : 0x2::object::id<Guard>(arg0),
            cap_id         : arg1,
            until_ms       : v7,
            by_admin       : 0x1::option::is_none<0x2::object::ID>(&arg1),
            budget_used_ms : v6,
        };
        0x2::event::emit<Paused>(v9);
    }

    public fun unpause_admin(arg0: &0x9f23e6126846c2d9aefdba079faf83be38ca0690338f39ec5d4a0b95fdd4b656::admin::AdminCap, arg1: &mut Guard, arg2: &0x2::clock::Clock) {
        assert_version(arg1);
        assert!(is_paused(arg1, arg2), 13906835024747626508);
        let v0 = 0x2::clock::timestamp_ms(arg2);
        arg1.paused_until_ms = v0;
        assert!(!0x1::vector::is_empty<PauseRecord>(&arg1.history), 13906835041927495692);
        0x1::vector::borrow_mut<PauseRecord>(&mut arg1.history, 0x1::vector::length<PauseRecord>(&arg1.history) - 1).end_ms = v0;
        let v1 = Unpaused{
            guard_id : 0x2::object::id<Guard>(arg1),
            at_ms    : v0,
        };
        0x2::event::emit<Unpaused>(v1);
    }

    fun used_between(arg0: &Guard, arg1: u64, arg2: u64) : u64 {
        let v0 = 0;
        let v1 = arg0.history;
        0x1::vector::reverse<PauseRecord>(&mut v1);
        let v2 = 0;
        while (v2 < 0x1::vector::length<PauseRecord>(&v1)) {
            let v3 = 0x1::vector::pop_back<PauseRecord>(&mut v1);
            let v4 = 0x1::u64::max(v3.start_ms, arg1);
            let v5 = 0x1::u64::min(v3.end_ms, arg2);
            let v6 = if (v5 > v4) {
                v0 + v5 - v4
            } else {
                v0
            };
            v0 = v6;
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<PauseRecord>(v1);
        v0
    }

    public fun window_ms() : u64 {
        2592000000
    }

    fun window_start(arg0: u64) : u64 {
        if (arg0 > 2592000000) {
            arg0 - 2592000000
        } else {
            0
        }
    }

    // decompiled from Move bytecode v7
}

