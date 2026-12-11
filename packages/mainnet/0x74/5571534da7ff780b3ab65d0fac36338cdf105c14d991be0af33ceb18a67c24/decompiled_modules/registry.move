module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry {
    struct Roles has store {
        keepers: 0x2::vec_set::VecSet<address>,
        watchers: 0x2::vec_set::VecSet<address>,
    }

    struct Flags has copy, drop, store {
        admin_requests: bool,
        admin_accepts: bool,
        guardian_requests: bool,
        guardian_accepts: bool,
        dispute: bool,
        finality_hold: bool,
        resume_ms: u64,
    }

    struct BudgetParams has copy, drop, store {
        cap: u64,
        share_bps: u64,
        haircut_bps: u64,
        r_floor: u64,
    }

    struct Caps has copy, drop, store {
        bet_bps: u64,
        cell_bps: u64,
        column_bps: u64,
        account_column_bps: u64,
        account_open_bps: u64,
        account_dir_bps: u64,
        dir_bps: u64,
        pre_bps: u64,
        total_bps: u64,
    }

    struct Level has copy, drop, store {
        loss_1h_bps: u64,
        loss_24h_bps: u64,
        cap_mult_bps: u64,
    }

    struct Counters has copy, drop, store {
        pre: u64,
        fin: u64,
        dir_pre: vector<u64>,
        open_bets: u64,
        next_bet_id: u64,
    }

    struct AcctRisk has copy, drop, store {
        open_payout: u64,
        dir_payout: vector<u64>,
    }

    struct Ring has store {
        gain: vector<u64>,
        loss: vector<u64>,
        head: u64,
        gain_24h: u64,
        loss_24h: u64,
    }

    struct Breaker has store {
        levels: vector<Level>,
        on_until_ms: vector<u64>,
        active: vector<bool>,
        latched: bool,
        ref_b: u64,
        ref_b_ms: u64,
        last_level: u8,
        last_eval_ms: u64,
    }

    struct Route has store {
        cum_gain: u128,
        cum_loss: u128,
        hwm: u128,
        due: u64,
        gas_due: u64,
    }

    struct Econ has copy, drop, store {
        gas_per_bet: u64,
        sponsor_day_cap: u64,
    }

    struct ExposureKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ExposureV1 has copy, drop, store {
        cap: u64,
        funded_bps: u64,
    }

    struct QueueGuardKey has copy, drop, store {
        dummy_field: bool,
    }

    struct QueueGuardV1 has copy, drop, store {
        gate_owed: u64,
        gate_nodes: u64,
        busy_owed: u64,
        busy_mult_bps: u64,
        cover_bps: u64,
        min_unfunded: u64,
        day_queue_cap: u64,
        acct_day_queue_cap: u64,
        acct_open_cap: u64,
    }

    struct QueueStateKey has copy, drop, store {
        dummy_field: bool,
    }

    struct QueueStateV1 has copy, drop, store {
        day: u64,
        queued_today: u64,
        open_unfunded: u64,
        open_count: u64,
        total_queued: u128,
        total_paid_now: u128,
    }

    struct CapModeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct InBandKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CoverageKey has copy, drop, store {
        dummy_field: bool,
    }

    struct CoverageV1 has copy, drop, store {
        min_bps: u64,
        max_missed: u64,
    }

    struct BetCeilingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MultTiersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MultTiersV1 has copy, drop, store {
        from_mult_bps: vector<u64>,
        scale_bps: vector<u64>,
    }

    struct AcctCapKey has copy, drop, store {
        account_id: 0x2::object::ID,
    }

    struct AcctCapV1 has copy, drop, store {
        scale_bps: u64,
        max_payout: u64,
    }

    struct MultBoundsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MultBoundsV1 has copy, drop, store {
        min_mult_bps: u64,
        max_mult_bps: u64,
        clamp_limit_bps: u64,
        valid_from_ms: u64,
    }

    struct MultBoundsSetV1 has copy, drop, store {
        configs: vector<MultBoundsV1>,
    }

    struct StakeLimitKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PartialAcceptKey has copy, drop, store {
        dummy_field: bool,
    }

    struct EdgeConfigKey has copy, drop, store {
        dummy_field: bool,
    }

    struct EdgeConfigV1 has copy, drop, store {
        from_f_bps: vector<u64>,
        edge_ppm: vector<u64>,
        delta_global_ppm: u64,
        valid_from_ms: u64,
    }

    struct EdgeConfigsV1 has copy, drop, store {
        configs: vector<EdgeConfigV1>,
    }

    struct BreakerTimingKey has copy, drop, store {
        dummy_field: bool,
    }

    struct BreakerTimingV1 has copy, drop, store {
        level_hold_ms: u64,
        ref_b_refresh_ms: u64,
    }

    struct AcctQueueKey has copy, drop, store {
        account_id: 0x2::object::ID,
    }

    struct AcctQueueV1 has copy, drop, store {
        day: u64,
        queued: u64,
        open_unfunded: u64,
        open_count: u64,
    }

    struct TapRegistry<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        exchange_id: 0x2::object::ID,
        config_id: 0x2::object::ID,
        roles: Roles,
        flags: Flags,
        budget: BudgetParams,
        fill_tol_bps: u64,
        caps: Caps,
        counters: Counters,
        accounts: 0x2::table::Table<0x2::object::ID, AcctRisk>,
        ring: Ring,
        breaker: Breaker,
        route: Route,
        signer_valid_until_ms: u64,
        econ: Econ,
        extra_fields: 0x2::bag::Bag,
    }

    fun new<T0>(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: &mut 0x2::tx_context::TxContext) : TapRegistry<T0> {
        let v0 = Roles{
            keepers  : 0x2::vec_set::empty<address>(),
            watchers : 0x2::vec_set::empty<address>(),
        };
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 288) {
            0x1::vector::push_back<u64>(&mut v1, 0);
            v2 = v2 + 1;
        };
        let v3 = vector[];
        let v4 = 0;
        while (v4 < 288) {
            0x1::vector::push_back<u64>(&mut v3, 0);
            v4 = v4 + 1;
        };
        let v5 = Flags{
            admin_requests    : false,
            admin_accepts     : false,
            guardian_requests : false,
            guardian_accepts  : false,
            dispute           : false,
            finality_hold     : false,
            resume_ms         : 0,
        };
        let v6 = BudgetParams{
            cap         : 0,
            share_bps   : 1500,
            haircut_bps : 1000,
            r_floor     : 0,
        };
        let v7 = Counters{
            pre         : 0,
            fin         : 0,
            dir_pre     : vector[0, 0],
            open_bets   : 0,
            next_bet_id : 1,
        };
        let v8 = Ring{
            gain     : v1,
            loss     : v3,
            head     : 0,
            gain_24h : 0,
            loss_24h : 0,
        };
        let v9 = Breaker{
            levels       : launch_levels(),
            on_until_ms  : vector[0, 0, 0],
            active       : vector[false, false, false],
            latched      : false,
            ref_b        : 0,
            ref_b_ms     : 0,
            last_level   : 0,
            last_eval_ms : 0,
        };
        let v10 = Route{
            cum_gain : 0,
            cum_loss : 0,
            hwm      : 0,
            due      : 0,
            gas_due  : 0,
        };
        let v11 = Econ{
            gas_per_bet     : 0,
            sponsor_day_cap : 500000000,
        };
        let v12 = TapRegistry<T0>{
            id                    : 0x2::object::new(arg2),
            version               : 4,
            exchange_id           : arg1,
            config_id             : arg0,
            roles                 : v0,
            flags                 : v5,
            budget                : v6,
            fill_tol_bps          : 18446744073709551615,
            caps                  : launch_caps(),
            counters              : v7,
            accounts              : 0x2::table::new<0x2::object::ID, AcctRisk>(arg2),
            ring                  : v8,
            breaker               : v9,
            route                 : v10,
            signer_valid_until_ms : 0,
            econ                  : v11,
            extra_fields          : 0x2::bag::new(arg2),
        };
        let v13 = &mut v12;
        install_owed_queue_defaults<T0>(v13);
        v12
    }

    public fun id<T0>(arg0: &TapRegistry<T0>) : 0x2::object::ID {
        0x2::object::id<TapRegistry<T0>>(arg0)
    }

    public fun assert_admin<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(arg0.config_id, arg1);
    }

    public fun assert_version<T0>(arg0: &TapRegistry<T0>) {
        assert!(arg0.version == 4, 13835060185585942529);
    }

    public fun accepts_paused<T0>(arg0: &TapRegistry<T0>) : bool {
        let v0 = &arg0.flags;
        if (v0.admin_accepts) {
            true
        } else if (v0.guardian_accepts) {
            true
        } else if (v0.dispute) {
            true
        } else {
            arg0.breaker.latched
        }
    }

    public fun account_caps<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : (u64, u64) {
        let v0 = AcctCapKey{account_id: arg1};
        if (!0x2::bag::contains<AcctCapKey>(&arg0.extra_fields, v0)) {
            return (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 0)
        };
        let v1 = 0x2::bag::borrow<AcctCapKey, AcctCapV1>(&arg0.extra_fields, v0);
        (v1.scale_bps, v1.max_payout)
    }

    public fun account_dir<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u8) : u64 {
        if (!0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)) {
            return 0
        };
        let v0 = &0x2::table::borrow<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1).dir_payout;
        if (arg2 == 2) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(*0x1::vector::borrow<u64>(v0, 0), *0x1::vector::borrow<u64>(v0, 1))
        } else {
            *0x1::vector::borrow<u64>(v0, (arg2 as u64))
        }
    }

    public fun account_open<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)) {
            0x2::table::borrow<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1).open_payout
        } else {
            0
        }
    }

    public fun account_open_unfunded<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : u64 {
        let v0 = AcctQueueKey{account_id: arg1};
        if (0x2::bag::contains<AcctQueueKey>(&arg0.extra_fields, v0)) {
            0x2::bag::borrow<AcctQueueKey, AcctQueueV1>(&arg0.extra_fields, v0).open_unfunded
        } else {
            0
        }
    }

    public fun account_open_unfunded_count<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : u64 {
        let v0 = AcctQueueKey{account_id: arg1};
        if (0x2::bag::contains<AcctQueueKey>(&arg0.extra_fields, v0)) {
            0x2::bag::borrow<AcctQueueKey, AcctQueueV1>(&arg0.extra_fields, v0).open_count
        } else {
            0
        }
    }

    public fun account_queued_today<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u64) : u64 {
        let v0 = AcctQueueKey{account_id: arg1};
        if (!0x2::bag::contains<AcctQueueKey>(&arg0.extra_fields, v0)) {
            return 0
        };
        let v1 = 0x2::bag::borrow<AcctQueueKey, AcctQueueV1>(&arg0.extra_fields, v0);
        if (v1.day == arg2 / 86400000) {
            v1.queued
        } else {
            0
        }
    }

    public(friend) fun accrue_gas<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg0.econ.gas_per_bet, arg1);
        if (v0 > 0) {
            arg0.route.gas_due = arg0.route.gas_due + v0;
            book_loss<T0>(arg0, v0, arg2);
        };
        v0
    }

    public(friend) fun accrue_route<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = &arg0.route;
        if (v0.cum_gain <= v0.cum_loss) {
            return
        };
        let v1 = v0.cum_gain - v0.cum_loss;
        if (v1 <= v0.hwm) {
            return
        };
        let v2 = v1 - v0.hwm;
        let v3 = if (v2 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v2 as u64)
        };
        let v4 = outflow(v3, arg1, arg2);
        arg0.route.hwm = v1;
        arg0.route.due = arg0.route.due + v3;
        if (v4 > 0) {
            ring_add<T0>(arg0, v4, false, arg3);
        };
    }

    public fun add_keeper<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: address) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(!0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg2), 13838441325576585237);
        if (!0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg0.roles.keepers, arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 10, 0, false, 0);
    }

    public fun add_watcher<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: address) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(!0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg2), 13838441394296061973);
        if (!0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg0.roles.watchers, arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 12, 0, false, 0);
    }

    public fun admin_force_pause<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: bool, arg3: bool, arg4: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg2 || arg3, 13839568131721920539);
        if (arg2) {
            arg0.flags.admin_requests = true;
        };
        if (arg3) {
            arg0.flags.admin_accepts = true;
        };
        emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_force_pause_event(0x2::object::id<TapRegistry<T0>>(arg0), arg4, arg2, arg3, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
    }

    public fun admin_force_resume<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg2);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835627271593132037);
        let v0 = 0x2::clock::timestamp_ms(arg4);
        advance_ring<T0>(arg0, v0);
        let (v1, v2) = trailing_losses<T0>(arg0);
        let v3 = arg0.flags;
        let v4 = arg0.breaker.latched;
        let v5 = arg0.breaker.last_level;
        let v6 = arg0.breaker.ref_b;
        let v7 = requests_paused<T0>(arg0);
        let v8 = accepts_paused<T0>(arg0);
        reset_ring<T0>(arg0);
        let v9 = &mut arg0.breaker;
        v9.latched = false;
        v9.last_level = 0;
        v9.last_eval_ms = v0;
        let v10 = 0;
        while (v10 < 0x1::vector::length<bool>(&v9.active)) {
            *0x1::vector::borrow_mut<bool>(&mut v9.active, v10) = false;
            *0x1::vector::borrow_mut<u64>(&mut v9.on_until_ms, v10) = 0;
            v10 = v10 + 1;
        };
        arg0.breaker.ref_b_ms = 0;
        rereference<T0>(arg0, arg1, v0);
        arg0.flags.admin_requests = false;
        arg0.flags.admin_accepts = false;
        arg0.flags.guardian_requests = false;
        arg0.flags.guardian_accepts = false;
        arg0.flags.dispute = false;
        let v11 = 0x2::object::id<TapRegistry<T0>>(arg0);
        if (v4) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(v11, 17, 3, false, 0);
        };
        emit_pause_transitions<T0>(arg0, v7, v8);
        if (v5 != 0) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_breaker_level_event(v11, 0, 0, 0, arg0.breaker.ref_b);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_force_resume_event(v11, arg3, v4, v5, v1, v2, v6, arg0.breaker.ref_b, v3.admin_requests, v3.admin_accepts, v3.guardian_requests, v3.guardian_accepts, v3.dispute, v0);
    }

    public(friend) fun admit<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: u64, arg4: u64) {
        let v0 = &mut arg0.counters;
        v0.pre = v0.pre + arg4;
        if (arg2 != 1) {
            *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 0) = *0x1::vector::borrow<u64>(&v0.dir_pre, 0) + arg3;
        };
        if (arg2 != 0) {
            *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 1) = *0x1::vector::borrow<u64>(&v0.dir_pre, 1) + arg3;
        };
        v0.open_bets = v0.open_bets + 1;
        let v1 = row_mut<T0>(arg0, arg1);
        v1.open_payout = v1.open_payout + arg3;
        if (arg2 != 1) {
            *0x1::vector::borrow_mut<u64>(&mut v1.dir_payout, 0) = *0x1::vector::borrow<u64>(&v1.dir_payout, 0) + arg3;
        };
        if (arg2 != 0) {
            *0x1::vector::borrow_mut<u64>(&mut v1.dir_payout, 1) = *0x1::vector::borrow<u64>(&v1.dir_payout, 1) + arg3;
        };
    }

    fun advance_ring<T0>(arg0: &mut TapRegistry<T0>, arg1: u64) {
        let v0 = arg1 / 300000;
        let v1 = &mut arg0.ring;
        if (v1.head == 0) {
            v1.head = v0;
            return
        };
        if (v0 <= v1.head) {
            return
        };
        let v2 = 1;
        while (v2 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(v0 - v1.head, 288)) {
            let v3 = (v1.head + v2) % 288;
            v1.gain_24h = v1.gain_24h - *0x1::vector::borrow<u64>(&v1.gain, v3);
            v1.loss_24h = v1.loss_24h - *0x1::vector::borrow<u64>(&v1.loss, v3);
            *0x1::vector::borrow_mut<u64>(&mut v1.gain, v3) = 0;
            *0x1::vector::borrow_mut<u64>(&mut v1.loss, v3) = 0;
            v2 = v2 + 1;
        };
        v1.head = v0;
    }

    public fun assert_bound<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) {
        assert_version<T0>(arg0);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1) == arg0.config_id, 13835341686332588035);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg2) == arg0.exchange_id, 13835623165604397061);
    }

    public fun assert_config<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config) {
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1) == arg0.config_id, 13835341707807424515);
    }

    public fun assert_guardian<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>) {
        assert_config<T0>(arg0, arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_role<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::uid(arg1), arg0.config_id, arg2);
    }

    public fun assert_keeper<T0>(arg0: &TapRegistry<T0>, arg1: address) {
        assert!(0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg1), 13835904670646009863);
    }

    public(friend) fun assert_schedule_lead(arg0: u64, arg1: &0x2::clock::Clock) {
        assert!((arg0 as u128) >= (0x2::clock::timestamp_ms(arg1) as u128) + (10000 as u128), 13841817616549019687);
    }

    public fun assert_watcher<T0>(arg0: &TapRegistry<T0>, arg1: address) {
        assert!(0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg1), 13836186149917818889);
    }

    public fun b_exposure<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(b_tap<T0>(arg0, arg1), exposure_cap<T0>(arg0))
    }

    public fun b_tap<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let v0 = &arg0.budget;
        let v1 = committed<T0>(arg1);
        let v2 = v1 + v1 * (v0.haircut_bps as u128) / 10000 + (v0.r_floor as u128);
        let v3 = (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T0>(arg1) as u128);
        if (v2 >= v3) {
            return 0
        };
        let v4 = (v3 - v2) * (v0.share_bps as u128) / 10000;
        let v5 = if (v4 > (v0.cap as u128)) {
            v0.cap
        } else {
            (v4 as u64)
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(v5, v0.cap)
    }

    public fun bet_ceiling<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = BetCeilingKey{dummy_field: false};
        if (0x2::bag::contains<BetCeilingKey>(&arg0.extra_fields, v0)) {
            let v2 = BetCeilingKey{dummy_field: false};
            *0x2::bag::borrow<BetCeilingKey, u64>(&arg0.extra_fields, v2)
        } else {
            0
        }
    }

    public(friend) fun book_gain<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64) {
        if (arg1 == 0) {
            return
        };
        ring_add<T0>(arg0, arg1, true, arg2);
        arg0.route.cum_gain = arg0.route.cum_gain + (arg1 as u128);
    }

    public(friend) fun book_loss<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64) {
        if (arg1 == 0) {
            return
        };
        ring_add<T0>(arg0, arg1, false, arg2);
        arg0.route.cum_loss = arg0.route.cum_loss + (arg1 as u128);
    }

    public(friend) fun breaker_eval<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64) : (u64, u8) {
        if (arg0.breaker.latched) {
            return (0, 3)
        };
        if (arg1 == 0) {
            return (10000, 0)
        };
        let (v0, v1) = breaker_timing<T0>(arg0);
        let v2 = if (arg0.breaker.ref_b == 0) {
            true
        } else if (arg0.breaker.ref_b_ms == 0) {
            true
        } else {
            (arg2 as u128) >= (arg0.breaker.ref_b_ms as u128) + (v1 as u128)
        };
        if (v2) {
            arg0.breaker.ref_b = arg1;
            arg0.breaker.ref_b_ms = arg2;
        };
        let v3 = arg0.breaker.ref_b;
        let v4 = arg0.breaker.levels;
        let v5 = 0;
        while (v5 < 2) {
            if (*0x1::vector::borrow<bool>(&arg0.breaker.active, v5)) {
                let v6 = *0x1::vector::borrow<Level>(&v4, v5);
                let v7 = clearance_ms<T0>(arg0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v3, v6.loss_1h_bps), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v3, v6.loss_24h_bps), arg2);
                if (0x1::option::is_some<u64>(&v7)) {
                    *0x1::vector::borrow_mut<bool>(&mut arg0.breaker.active, v5) = false;
                    *0x1::vector::borrow_mut<u64>(&mut arg0.breaker.on_until_ms, v5) = sat_add(0x1::option::destroy_some<u64>(v7), v0);
                };
            };
            v5 = v5 + 1;
        };
        advance_ring<T0>(arg0, arg2);
        arg0.breaker.last_eval_ms = arg2;
        let (v8, v9) = trailing_losses<T0>(arg0);
        let v10 = 0;
        let v11 = 0;
        while (v11 < 3) {
            let v12 = 0x1::vector::borrow<Level>(&v4, v11);
            let v13 = v8 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v3, v12.loss_1h_bps) || v9 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v3, v12.loss_24h_bps);
            if (v11 == 2) {
                if (v13 && !arg0.breaker.latched) {
                    arg0.breaker.latched = true;
                    emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
                };
            } else if (v13) {
                *0x1::vector::borrow_mut<bool>(&mut arg0.breaker.active, v11) = true;
            };
            if (v13 || v11 < 2 && arg2 < *0x1::vector::borrow<u64>(&arg0.breaker.on_until_ms, v11)) {
                v10 = (v11 as u8) + 1;
            };
            v11 = v11 + 1;
        };
        if (v10 != arg0.breaker.last_level) {
            arg0.breaker.last_level = v10;
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_breaker_level_event(0x2::object::id<TapRegistry<T0>>(arg0), v10, v8, v9, v3);
        };
        if (v10 == 3) {
            return (0, 3)
        };
        let v14 = if (v10 == 0) {
            10000
        } else {
            0x1::vector::borrow<Level>(&v4, ((v10 - 1) as u64)).cap_mult_bps
        };
        (v14, v10)
    }

    public fun breaker_latched<T0>(arg0: &TapRegistry<T0>) : bool {
        arg0.breaker.latched
    }

    public fun breaker_level<T0>(arg0: &TapRegistry<T0>) : u8 {
        arg0.breaker.last_level
    }

    public fun breaker_rereference<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg2);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835627104089407493);
        rereference<T0>(arg0, arg1, 0x2::clock::timestamp_ms(arg3));
    }

    public fun breaker_timing<T0>(arg0: &TapRegistry<T0>) : (u64, u64) {
        let v0 = BreakerTimingKey{dummy_field: false};
        if (!0x2::bag::contains<BreakerTimingKey>(&arg0.extra_fields, v0)) {
            return (3600000, 3600000)
        };
        let v1 = BreakerTimingKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<BreakerTimingKey, BreakerTimingV1>(&arg0.extra_fields, v1);
        (v2.level_hold_ms, v2.ref_b_refresh_ms)
    }

    public fun budget<T0>(arg0: &TapRegistry<T0>) : BudgetParams {
        arg0.budget
    }

    public fun budget_cap(arg0: &BudgetParams) : u64 {
        arg0.cap
    }

    public fun budget_share_bps(arg0: &BudgetParams) : u64 {
        arg0.share_bps
    }

    public fun cap_base<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        if (owed_mode<T0>(arg0, arg1)) {
            b_exposure<T0>(arg0, arg1)
        } else {
            b_tap<T0>(arg0, arg1)
        }
    }

    public fun cap_mode<T0>(arg0: &TapRegistry<T0>) : bool {
        let v0 = CapModeKey{dummy_field: false};
        0x2::bag::contains<CapModeKey>(&arg0.extra_fields, v0) && *0x2::bag::borrow<CapModeKey, bool>(&arg0.extra_fields, v0)
    }

    public fun caps<T0>(arg0: &TapRegistry<T0>) : Caps {
        arg0.caps
    }

    public fun caps_account_column_bps(arg0: &Caps) : u64 {
        arg0.account_column_bps
    }

    public fun caps_account_dir_bps(arg0: &Caps) : u64 {
        arg0.account_dir_bps
    }

    public fun caps_account_open_bps(arg0: &Caps) : u64 {
        arg0.account_open_bps
    }

    public fun caps_bet_bps(arg0: &Caps) : u64 {
        arg0.bet_bps
    }

    public fun caps_cell_bps(arg0: &Caps) : u64 {
        arg0.cell_bps
    }

    public fun caps_column_bps(arg0: &Caps) : u64 {
        arg0.column_bps
    }

    public fun caps_dir_bps(arg0: &Caps) : u64 {
        arg0.dir_bps
    }

    public fun caps_pre_bps(arg0: &Caps) : u64 {
        arg0.pre_bps
    }

    public fun caps_total_bps(arg0: &Caps) : u64 {
        arg0.total_bps
    }

    fun clearance_ms<T0>(arg0: &TapRegistry<T0>, arg1: u64, arg2: u64, arg3: u64) : 0x1::option::Option<u64> {
        let v0 = &arg0.ring;
        let v1 = v0.head;
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        while (v4 < 12) {
            let v5 = (v1 + 288 - v4) % 288;
            v3 = v3 + *0x1::vector::borrow<u64>(&v0.gain, v5);
            v2 = v2 + *0x1::vector::borrow<u64>(&v0.loss, v5);
            v4 = v4 + 1;
        };
        let v6 = v0.loss_24h;
        let v7 = v0.gain_24h;
        let v8 = v1;
        let v9 = 0x1::option::none<u64>();
        loop {
            if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(v2, v3) > arg1 || 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(v6, v7) > arg2) {
                v9 = 0x1::option::none<u64>();
            } else if (true) {
                let v10 = if (v8 == v1) {
                    0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(v8 * 300000, arg0.breaker.last_eval_ms)
                } else {
                    v8 * 300000
                };
                v9 = 0x1::option::some<u64>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(v10, arg3));
            };
            if (v8 >= arg3 / 300000 || v8 >= v1 + 288) {
                break
            };
            v8 = v8 + 1;
            let v11 = v8 - 12;
            if (v11 <= v1 && v11 + 288 > v1) {
                let v12 = v11 % 288;
                v3 = v3 - *0x1::vector::borrow<u64>(&v0.gain, v12);
                v2 = v2 - *0x1::vector::borrow<u64>(&v0.loss, v12);
            };
            let v13 = v8 - 288;
            if (v13 <= v1 && v13 + 288 > v1) {
                let v14 = v13 % 288;
                v7 = v7 - *0x1::vector::borrow<u64>(&v0.gain, v14);
                v6 = v6 - *0x1::vector::borrow<u64>(&v0.loss, v14);
            };
        };
        v9
    }

    fun committed<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u128 {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve<T0>(arg0) + (0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::unfunded_total<T0>(arg0) as u128)
    }

    public fun config_id<T0>(arg0: &TapRegistry<T0>) : 0x2::object::ID {
        arg0.config_id
    }

    public fun counters_fin<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.counters.fin
    }

    public fun counters_pre<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.counters.pre
    }

    public(friend) fun coverage_ok<T0>(arg0: &TapRegistry<T0>, arg1: u64, arg2: u64, arg3: u64) : bool {
        let v0 = (arg3 as u128);
        let v1 = (arg1 as u128);
        let v2 = CoverageKey{dummy_field: false};
        if (!0x2::bag::contains<CoverageKey>(&arg0.extra_fields, v2)) {
            return v0 * 10000 >= (arg2 as u128) * (9000 as u128)
        };
        if (arg3 == 0) {
            return false
        };
        if (arg2 < arg1) {
            return v0 * 10000 >= (arg2 as u128) * (9000 as u128)
        };
        let v3 = CoverageKey{dummy_field: false};
        let v4 = 0x2::bag::borrow<CoverageKey, CoverageV1>(&arg0.extra_fields, v3);
        if (v0 * 2 < v1) {
            return false
        };
        v0 * 10000 >= v1 * (v4.min_bps as u128) || v0 + (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(v4.max_missed, arg1 / 5) as u128) >= v1
    }

    public fun coverage_rule<T0>(arg0: &TapRegistry<T0>) : (u64, u64) {
        let v0 = CoverageKey{dummy_field: false};
        if (!0x2::bag::contains<CoverageKey>(&arg0.extra_fields, v0)) {
            return (9000, 0)
        };
        let v1 = CoverageKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<CoverageKey, CoverageV1>(&arg0.extra_fields, v1);
        (v2.min_bps, v2.max_missed)
    }

    public fun create_and_share<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg0), arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg0);
        assert!(arg4 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 13836467105203617803);
        let v0 = new<T0>(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg0), 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1), arg6);
        v0.budget.cap = arg3;
        v0.budget.share_bps = arg4;
        v0.econ.gas_per_bet = arg5;
        let v1 = 0x2::object::id<TapRegistry<T0>>(&v0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_create_registry_event(v1, 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1), 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg0));
        0x2::transfer::share_object<TapRegistry<T0>>(v0);
        v1
    }

    public fun cum_gain<T0>(arg0: &TapRegistry<T0>) : u128 {
        arg0.route.cum_gain
    }

    public fun cum_loss<T0>(arg0: &TapRegistry<T0>) : u128 {
        arg0.route.cum_loss
    }

    public fun cutover<T0>(arg0: &mut TapRegistry<T0>, arg1: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        assert_config<T0>(arg0, arg1);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg2) == arg0.exchange_id, 13835627829938880517);
        assert!(0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::version() >= 3, 13841257342359961635);
        if (0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::installed_version<T0>(arg2) < 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::version()) {
            0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::upgrade_version<T0>(arg2, arg1, arg3);
        };
        migrate<T0>(arg0, arg3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::retire_previous_versions<T0>(arg1, arg2, arg3);
    }

    public fun default_edge_config() : EdgeConfigV1 {
        EdgeConfigV1{
            from_f_bps       : vector[0, 100000, 112000, 126000, 141000, 159000, 178000, 1000000],
            edge_ppm         : vector[50000, 55000, 60000, 65000, 70000, 75000, 80000, 120000],
            delta_global_ppm : 0,
            valid_from_ms    : 0,
        }
    }

    fun default_guard() : QueueGuardV1 {
        QueueGuardV1{
            gate_owed          : 0,
            gate_nodes         : 0,
            busy_owed          : 0,
            busy_mult_bps      : 10000,
            cover_bps          : 30000,
            min_unfunded       : 0,
            day_queue_cap      : 0,
            acct_day_queue_cap : 0,
            acct_open_cap      : 0,
        }
    }

    public(friend) fun dir_in_band() : u8 {
        2
    }

    public fun dir_pre<T0>(arg0: &TapRegistry<T0>, arg1: u8) : u64 {
        if (arg1 == 2) {
            return 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(*0x1::vector::borrow<u64>(&arg0.counters.dir_pre, 0), *0x1::vector::borrow<u64>(&arg0.counters.dir_pre, 1))
        };
        *0x1::vector::borrow<u64>(&arg0.counters.dir_pre, (arg1 as u64))
    }

    fun drop_row_if_empty<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID) {
        if (0x2::table::borrow<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1).open_payout == 0) {
            0x2::table::remove<0x2::object::ID, AcctRisk>(&mut arg0.accounts, arg1);
        };
    }

    public fun edge_config_at<T0>(arg0: &TapRegistry<T0>, arg1: u64) : EdgeConfigV1 {
        let v0 = edge_configs<T0>(arg0);
        let v1 = vector[];
        let v2 = &v0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<EdgeConfigV1>(v2)) {
            0x1::vector::push_back<u64>(&mut v1, 0x1::vector::borrow<EdgeConfigV1>(v2, v3).valid_from_ms);
            v3 = v3 + 1;
        };
        *0x1::vector::borrow<EdgeConfigV1>(&v0, live_index(&v1, arg1))
    }

    public fun edge_config_fields(arg0: &EdgeConfigV1) : (vector<u64>, vector<u64>, u64, u64) {
        (arg0.from_f_bps, arg0.edge_ppm, arg0.delta_global_ppm, arg0.valid_from_ms)
    }

    public fun edge_configs<T0>(arg0: &TapRegistry<T0>) : vector<EdgeConfigV1> {
        let v0 = EdgeConfigKey{dummy_field: false};
        if (!0x2::bag::contains<EdgeConfigKey>(&arg0.extra_fields, v0)) {
            let v1 = 0x1::vector::empty<EdgeConfigV1>();
            0x1::vector::push_back<EdgeConfigV1>(&mut v1, default_edge_config());
            return v1
        };
        let v2 = EdgeConfigKey{dummy_field: false};
        0x2::bag::borrow<EdgeConfigKey, EdgeConfigsV1>(&arg0.extra_fields, v2).configs
    }

    fun emit_pause_transitions<T0>(arg0: &TapRegistry<T0>, arg1: bool, arg2: bool) {
        let v0 = requests_paused<T0>(arg0);
        let v1 = accepts_paused<T0>(arg0);
        if (arg1 != v0) {
            let v2 = if (v0) {
                1
            } else {
                0
            };
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 15, v2, false, 0);
        };
        if (arg2 != v1) {
            let v3 = if (v1) {
                1
            } else {
                0
            };
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 14, v3, false, 0);
        };
    }

    public fun exchange_id<T0>(arg0: &TapRegistry<T0>) : 0x2::object::ID {
        arg0.exchange_id
    }

    public fun exposure_cap<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = ExposureKey{dummy_field: false};
        if (0x2::bag::contains<ExposureKey>(&arg0.extra_fields, v0)) {
            let v2 = ExposureKey{dummy_field: false};
            0x2::bag::borrow<ExposureKey, ExposureV1>(&arg0.extra_fields, v2).cap
        } else {
            0
        }
    }

    fun exposure_mut<T0>(arg0: &mut TapRegistry<T0>) : &mut ExposureV1 {
        let v0 = ExposureKey{dummy_field: false};
        if (!0x2::bag::contains<ExposureKey>(&arg0.extra_fields, v0)) {
            let v1 = ExposureKey{dummy_field: false};
            let v2 = ExposureV1{
                cap        : 0,
                funded_bps : 0,
            };
            0x2::bag::add<ExposureKey, ExposureV1>(&mut arg0.extra_fields, v1, v2);
        };
        let v3 = ExposureKey{dummy_field: false};
        0x2::bag::borrow_mut<ExposureKey, ExposureV1>(&mut arg0.extra_fields, v3)
    }

    public(friend) fun extra_fields<T0>(arg0: &TapRegistry<T0>) : &0x2::bag::Bag {
        &arg0.extra_fields
    }

    public(friend) fun extra_fields_mut<T0>(arg0: &mut TapRegistry<T0>) : &mut 0x2::bag::Bag {
        &mut arg0.extra_fields
    }

    public fun fill_tol_bps<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.fill_tol_bps
    }

    public fun finality_hold<T0>(arg0: &TapRegistry<T0>) : bool {
        arg0.flags.finality_hold
    }

    public fun free_cash<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let v0 = &arg0.budget;
        let v1 = committed<T0>(arg1);
        let v2 = v1 + v1 * (v0.haircut_bps as u128) / 10000 + (v0.r_floor as u128);
        let v3 = (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T0>(arg1) as u128);
        if (v2 >= v3) {
            0
        } else {
            let v5 = v3 - v2;
            if (v5 > 18446744073709551615) {
                18446744073709551615
            } else {
                (v5 as u64)
            }
        }
    }

    public fun funded_bps<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = ExposureKey{dummy_field: false};
        let v1 = if (0x2::bag::contains<ExposureKey>(&arg0.extra_fields, v0)) {
            let v2 = ExposureKey{dummy_field: false};
            0x2::bag::borrow<ExposureKey, ExposureV1>(&arg0.extra_fields, v2).funded_bps
        } else {
            0
        };
        if (v1 == 0) {
            arg0.caps.total_bps
        } else {
            v1
        }
    }

    public fun funded_room<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let (_, v1, _, _, _, _) = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::ledger<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg1);
        let v6 = ((free_cash<T0>(arg0, arg1) as u128) + (v1 as u128)) * (arg0.budget.share_bps as u128) / 10000;
        let v7 = if (v6 > (arg0.budget.cap as u128)) {
            arg0.budget.cap
        } else {
            (v6 as u64)
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v7, funded_bps<T0>(arg0)), v1)
    }

    public fun gas_due<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.route.gas_due
    }

    public fun gas_per_bet<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.econ.gas_per_bet
    }

    public fun guard_acct_day_queue_cap(arg0: &QueueGuardV1) : u64 {
        arg0.acct_day_queue_cap
    }

    public fun guard_acct_open_cap(arg0: &QueueGuardV1) : u64 {
        arg0.acct_open_cap
    }

    public fun guard_busy_mult_bps(arg0: &QueueGuardV1) : u64 {
        arg0.busy_mult_bps
    }

    public fun guard_busy_owed(arg0: &QueueGuardV1) : u64 {
        arg0.busy_owed
    }

    public fun guard_cover_bps(arg0: &QueueGuardV1) : u64 {
        arg0.cover_bps
    }

    public fun guard_day_queue_cap(arg0: &QueueGuardV1) : u64 {
        arg0.day_queue_cap
    }

    public fun guard_gate_nodes(arg0: &QueueGuardV1) : u64 {
        arg0.gate_nodes
    }

    public fun guard_gate_owed(arg0: &QueueGuardV1) : u64 {
        arg0.gate_owed
    }

    public fun guard_min_unfunded(arg0: &QueueGuardV1) : u64 {
        arg0.min_unfunded
    }

    public fun guardian_finality_hold<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg3: bool, arg4: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg1, arg2);
        if (arg0.flags.finality_hold && !arg3) {
            arg0.flags.resume_ms = 0x2::clock::timestamp_ms(arg4);
        };
        arg0.flags.finality_hold = arg3;
        let v0 = if (arg3) {
            1
        } else {
            0
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 16, v0, false, 0);
    }

    public fun guardian_pause<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg3: bool, arg4: bool) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg1, arg2);
        if (arg3) {
            arg0.flags.guardian_requests = true;
        };
        if (arg4) {
            arg0.flags.guardian_accepts = true;
        };
        emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
    }

    public fun guardian_resume<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg3: bool, arg4: bool, arg5: bool, arg6: bool, arg7: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg1, arg2);
        let v0 = requests_paused<T0>(arg0);
        let v1 = accepts_paused<T0>(arg0);
        if (arg6 && arg0.breaker.latched) {
            advance_ring<T0>(arg0, 0x2::clock::timestamp_ms(arg7));
            let (v2, v3) = trailing_losses<T0>(arg0);
            let v4 = *0x1::vector::borrow<Level>(&arg0.breaker.levels, 2);
            let v5 = arg0.breaker.ref_b;
            assert!(v5 == 0 || v2 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v5, v4.loss_1h_bps) && v3 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v5, v4.loss_24h_bps), 13837597244243443727);
            arg0.breaker.latched = false;
            arg0.breaker.last_level = 0;
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 17, 3, false, 0);
        };
        if (arg3) {
            arg0.flags.guardian_requests = false;
        };
        if (arg4) {
            arg0.flags.guardian_accepts = false;
        };
        if (arg5) {
            arg0.flags.dispute = false;
        };
        emit_pause_transitions<T0>(arg0, v0, v1);
    }

    public fun guardian_resume_rereferenced<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg4: bool, arg5: bool, arg6: bool, arg7: bool, arg8: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg2, arg3);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835627031074963461);
        if (arg7 && arg0.breaker.latched) {
            rereference<T0>(arg0, arg1, 0x2::clock::timestamp_ms(arg8));
        };
        guardian_resume<T0>(arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun guardian_zero_budget<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg1, arg2);
        arg0.budget.cap = 0;
        let v0 = ExposureKey{dummy_field: false};
        if (0x2::bag::contains<ExposureKey>(&arg0.extra_fields, v0)) {
            let v1 = ExposureKey{dummy_field: false};
            0x2::bag::borrow_mut<ExposureKey, ExposureV1>(&mut arg0.extra_fields, v1).cap = 0;
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 18, 0, false, 0);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 1, 0, false, 0);
    }

    public fun guardian_zero_unfunded<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg1, arg2);
        let v0 = QueueGuardKey{dummy_field: false};
        if (!0x2::bag::contains<QueueGuardKey>(&arg0.extra_fields, v0)) {
            let v1 = QueueGuardKey{dummy_field: false};
            0x2::bag::add<QueueGuardKey, QueueGuardV1>(&mut arg0.extra_fields, v1, default_guard());
        };
        let v2 = QueueGuardKey{dummy_field: false};
        let v3 = 0x2::bag::borrow_mut<QueueGuardKey, QueueGuardV1>(&mut arg0.extra_fields, v2);
        v3.day_queue_cap = 0;
        v3.acct_day_queue_cap = 0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 20, 0, false, 0);
    }

    public fun has_account_caps<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : bool {
        let v0 = AcctCapKey{account_id: arg1};
        0x2::bag::contains<AcctCapKey>(&arg0.extra_fields, v0)
    }

    public fun has_account_row<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)
    }

    public fun hwm<T0>(arg0: &TapRegistry<T0>) : u128 {
        arg0.route.hwm
    }

    public(friend) fun in_band_allowed<T0>(arg0: &TapRegistry<T0>, arg1: u64) : bool {
        let v0 = in_band_min_lead_ms<T0>(arg0);
        v0 > 0 && arg1 >= v0
    }

    public fun in_band_min_lead_ms<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = InBandKey{dummy_field: false};
        if (0x2::bag::contains<InBandKey>(&arg0.extra_fields, v0)) {
            let v2 = InBandKey{dummy_field: false};
            *0x2::bag::borrow<InBandKey, u64>(&arg0.extra_fields, v2)
        } else {
            0
        }
    }

    fun install_owed_queue_defaults<T0>(arg0: &mut TapRegistry<T0>) {
        let v0 = ExposureKey{dummy_field: false};
        if (!0x2::bag::contains<ExposureKey>(&arg0.extra_fields, v0)) {
            let v1 = ExposureKey{dummy_field: false};
            let v2 = ExposureV1{
                cap        : 0,
                funded_bps : 0,
            };
            0x2::bag::add<ExposureKey, ExposureV1>(&mut arg0.extra_fields, v1, v2);
        };
        let v3 = QueueGuardKey{dummy_field: false};
        if (!0x2::bag::contains<QueueGuardKey>(&arg0.extra_fields, v3)) {
            let v4 = QueueGuardKey{dummy_field: false};
            0x2::bag::add<QueueGuardKey, QueueGuardV1>(&mut arg0.extra_fields, v4, default_guard());
        };
        queue_state_mut<T0>(arg0);
    }

    public fun is_keeper<T0>(arg0: &TapRegistry<T0>, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg1)
    }

    public fun is_watcher<T0>(arg0: &TapRegistry<T0>, arg1: address) : bool {
        0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg1)
    }

    public fun launch_caps() : Caps {
        Caps{
            bet_bps            : 30,
            cell_bps           : 80,
            column_bps         : 200,
            account_column_bps : 100,
            account_open_bps   : 200,
            account_dir_bps    : 150,
            dir_bps            : 500,
            pre_bps            : 1000,
            total_bps          : 2500,
        }
    }

    public fun launch_levels() : vector<Level> {
        let v0 = Level{
            loss_1h_bps  : 800,
            loss_24h_bps : 2000,
            cap_mult_bps : 5000,
        };
        let v1 = Level{
            loss_1h_bps  : 1500,
            loss_24h_bps : 3000,
            cap_mult_bps : 2500,
        };
        let v2 = Level{
            loss_1h_bps  : 2500,
            loss_24h_bps : 4000,
            cap_mult_bps : 0,
        };
        let v3 = 0x1::vector::empty<Level>();
        let v4 = &mut v3;
        0x1::vector::push_back<Level>(v4, v0);
        0x1::vector::push_back<Level>(v4, v1);
        0x1::vector::push_back<Level>(v4, v2);
        v3
    }

    public(friend) fun live_index(arg0: &vector<u64>, arg1: u64) : u64 {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(arg0)) {
            v0 = v0 + 1;
        };
        0
    }

    public fun max_exposure_cap() : u64 {
        18446744073709551615
    }

    public fun migrate<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        assert_admin<T0>(arg0, arg1);
        assert!(arg0.version == 4 - 1, 13838161027420782611);
        arg0.version = 4;
        install_owed_queue_defaults<T0>(arg0);
    }

    public(friend) fun min_schedule_lead_ms() : u64 {
        10000
    }

    public(friend) fun move_to_fin<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = &mut arg0.counters;
        v0.pre = v0.pre - arg1;
        v0.fin = v0.fin + arg1;
        *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 0) = *0x1::vector::borrow<u64>(&v0.dir_pre, 0) - arg2;
        *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 1) = *0x1::vector::borrow<u64>(&v0.dir_pre, 1) - arg3;
    }

    public fun mult_bounds<T0>(arg0: &TapRegistry<T0>) : (u64, u64, u64) {
        let v0 = mult_bounds_set<T0>(arg0);
        let v1 = *0x1::vector::borrow<MultBoundsV1>(&v0, 0x1::vector::length<MultBoundsV1>(&v0) - 1);
        (v1.min_mult_bps, v1.max_mult_bps, v1.clamp_limit_bps)
    }

    public fun mult_bounds_at<T0>(arg0: &TapRegistry<T0>, arg1: u64) : (u64, u64, u64) {
        let v0 = mult_bounds_set<T0>(arg0);
        let v1 = vector[];
        let v2 = &v0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<MultBoundsV1>(v2)) {
            0x1::vector::push_back<u64>(&mut v1, 0x1::vector::borrow<MultBoundsV1>(v2, v3).valid_from_ms);
            v3 = v3 + 1;
        };
        let v4 = *0x1::vector::borrow<MultBoundsV1>(&v0, live_index(&v1, arg1));
        (v4.min_mult_bps, v4.max_mult_bps, v4.clamp_limit_bps)
    }

    public fun mult_bounds_fields(arg0: &MultBoundsV1) : (u64, u64, u64, u64) {
        (arg0.min_mult_bps, arg0.max_mult_bps, arg0.clamp_limit_bps, arg0.valid_from_ms)
    }

    public fun mult_bounds_set<T0>(arg0: &TapRegistry<T0>) : vector<MultBoundsV1> {
        let v0 = MultBoundsKey{dummy_field: false};
        if (!0x2::bag::contains<MultBoundsKey>(&arg0.extra_fields, v0)) {
            let v1 = MultBoundsV1{
                min_mult_bps    : 11000,
                max_mult_bps    : 1000000,
                clamp_limit_bps : 1250000,
                valid_from_ms   : 0,
            };
            let v2 = 0x1::vector::empty<MultBoundsV1>();
            0x1::vector::push_back<MultBoundsV1>(&mut v2, v1);
            return v2
        };
        let v3 = MultBoundsKey{dummy_field: false};
        0x2::bag::borrow<MultBoundsKey, MultBoundsSetV1>(&arg0.extra_fields, v3).configs
    }

    public fun mult_tiers<T0>(arg0: &TapRegistry<T0>) : (vector<u64>, vector<u64>) {
        let v0 = MultTiersKey{dummy_field: false};
        if (!0x2::bag::contains<MultTiersKey>(&arg0.extra_fields, v0)) {
            return (vector[], vector[])
        };
        let v1 = MultTiersKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<MultTiersKey, MultTiersV1>(&arg0.extra_fields, v1);
        (v2.from_mult_bps, v2.scale_bps)
    }

    public fun new_caps(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) : Caps {
        Caps{
            bet_bps            : arg0,
            cell_bps           : arg1,
            column_bps         : arg2,
            account_column_bps : arg3,
            account_open_bps   : arg4,
            account_dir_bps    : arg5,
            dir_bps            : arg6,
            pre_bps            : arg7,
            total_bps          : arg8,
        }
    }

    public fun new_level(arg0: u64, arg1: u64, arg2: u64) : Level {
        Level{
            loss_1h_bps  : arg0,
            loss_24h_bps : arg1,
            cap_mult_bps : arg2,
        }
    }

    public(friend) fun next_bet_id<T0>(arg0: &mut TapRegistry<T0>) : u64 {
        let v0 = arg0.counters.next_bet_id;
        arg0.counters.next_bet_id = v0 + 1;
        v0
    }

    public(friend) fun note_open_unfunded<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u64) {
        if (arg2 == 0) {
            return
        };
        let v0 = queue_state_mut<T0>(arg0);
        v0.open_unfunded = v0.open_unfunded + arg2;
        v0.open_count = v0.open_count + 1;
        let v1 = AcctQueueKey{account_id: arg1};
        if (!0x2::bag::contains<AcctQueueKey>(&arg0.extra_fields, v1)) {
            let v2 = AcctQueueV1{
                day           : 0,
                queued        : 0,
                open_unfunded : 0,
                open_count    : 0,
            };
            0x2::bag::add<AcctQueueKey, AcctQueueV1>(&mut arg0.extra_fields, v1, v2);
        };
        let v3 = 0x2::bag::borrow_mut<AcctQueueKey, AcctQueueV1>(&mut arg0.extra_fields, v1);
        v3.open_unfunded = v3.open_unfunded + arg2;
        v3.open_count = v3.open_count + 1;
    }

    public(friend) fun note_resolved<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: bool, arg5: u64) {
        if (arg2 == 0) {
            return
        };
        let v0 = arg5 / 86400000;
        let v1 = queue_state_mut<T0>(arg0);
        v1.open_unfunded = v1.open_unfunded - arg2;
        v1.open_count = v1.open_count - 1;
        if (v1.day != v0) {
            v1.day = v0;
            v1.queued_today = 0;
        };
        v1.queued_today = v1.queued_today + arg3;
        v1.total_queued = v1.total_queued + (arg3 as u128);
        if (arg4) {
            v1.total_paid_now = v1.total_paid_now + ((arg2 - arg3) as u128);
        };
        let v2 = AcctQueueKey{account_id: arg1};
        let v3 = 0x2::bag::borrow_mut<AcctQueueKey, AcctQueueV1>(&mut arg0.extra_fields, v2);
        v3.open_unfunded = v3.open_unfunded - arg2;
        v3.open_count = v3.open_count - 1;
        if (v3.day != v0) {
            v3.day = v0;
            v3.queued = 0;
        };
        v3.queued = v3.queued + arg3;
        if (v3.open_unfunded == 0 && v3.queued == 0) {
            0x2::bag::remove<AcctQueueKey, AcctQueueV1>(&mut arg0.extra_fields, v2);
        };
    }

    public fun open_bets<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.counters.open_bets
    }

    public fun open_unfunded<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = QueueStateKey{dummy_field: false};
        if (!0x2::bag::contains<QueueStateKey>(&arg0.extra_fields, v0)) {
            return 0
        };
        let v1 = QueueStateKey{dummy_field: false};
        0x2::bag::borrow<QueueStateKey, QueueStateV1>(&arg0.extra_fields, v1).open_unfunded
    }

    public fun open_unfunded_count<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = QueueStateKey{dummy_field: false};
        if (!0x2::bag::contains<QueueStateKey>(&arg0.extra_fields, v0)) {
            return 0
        };
        let v1 = QueueStateKey{dummy_field: false};
        0x2::bag::borrow<QueueStateKey, QueueStateV1>(&arg0.extra_fields, v1).open_count
    }

    public fun outflow(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = arg0 - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg1, 10000));
        v0 - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg2, 10000)), v0)
    }

    public fun owed_mode<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : bool {
        exposure_cap<T0>(arg0) > 0 && 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::unfunded_owner<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap_auth::TapAuth, T0>(arg1) == 0x1::option::some<0x2::object::ID>(0x2::object::id<TapRegistry<T0>>(arg0))
    }

    public fun partial_accept_on_cap<T0>(arg0: &TapRegistry<T0>) : bool {
        let v0 = PartialAcceptKey{dummy_field: false};
        if (!0x2::bag::contains<PartialAcceptKey>(&arg0.extra_fields, v0)) {
            true
        } else {
            let v2 = PartialAcceptKey{dummy_field: false};
            *0x2::bag::borrow<PartialAcceptKey, bool>(&arg0.extra_fields, v2)
        }
    }

    public(friend) fun pause_accepts_for_dispute<T0>(arg0: &mut TapRegistry<T0>) {
        arg0.flags.dispute = true;
        emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
    }

    public fun pause_sources<T0>(arg0: &TapRegistry<T0>) : (bool, bool, bool, bool, bool, bool) {
        let v0 = &arg0.flags;
        (v0.admin_requests, v0.admin_accepts, v0.guardian_requests, v0.guardian_accepts, v0.dispute, arg0.breaker.latched)
    }

    public fun queue_guard<T0>(arg0: &TapRegistry<T0>) : QueueGuardV1 {
        let v0 = QueueGuardKey{dummy_field: false};
        if (!0x2::bag::contains<QueueGuardKey>(&arg0.extra_fields, v0)) {
            return default_guard()
        };
        let v1 = QueueGuardKey{dummy_field: false};
        *0x2::bag::borrow<QueueGuardKey, QueueGuardV1>(&arg0.extra_fields, v1)
    }

    fun queue_state_mut<T0>(arg0: &mut TapRegistry<T0>) : &mut QueueStateV1 {
        let v0 = QueueStateKey{dummy_field: false};
        if (!0x2::bag::contains<QueueStateKey>(&arg0.extra_fields, v0)) {
            let v1 = QueueStateKey{dummy_field: false};
            let v2 = QueueStateV1{
                day            : 0,
                queued_today   : 0,
                open_unfunded  : 0,
                open_count     : 0,
                total_queued   : 0,
                total_paid_now : 0,
            };
            0x2::bag::add<QueueStateKey, QueueStateV1>(&mut arg0.extra_fields, v1, v2);
        };
        let v3 = QueueStateKey{dummy_field: false};
        0x2::bag::borrow_mut<QueueStateKey, QueueStateV1>(&mut arg0.extra_fields, v3)
    }

    public fun queue_totals<T0>(arg0: &TapRegistry<T0>) : (u128, u128) {
        let v0 = QueueStateKey{dummy_field: false};
        if (!0x2::bag::contains<QueueStateKey>(&arg0.extra_fields, v0)) {
            return (0, 0)
        };
        let v1 = QueueStateKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<QueueStateKey, QueueStateV1>(&arg0.extra_fields, v1);
        (v2.total_queued, v2.total_paid_now)
    }

    public fun queued_today<T0>(arg0: &TapRegistry<T0>, arg1: u64) : u64 {
        let v0 = QueueStateKey{dummy_field: false};
        if (!0x2::bag::contains<QueueStateKey>(&arg0.extra_fields, v0)) {
            return 0
        };
        let v1 = QueueStateKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<QueueStateKey, QueueStateV1>(&arg0.extra_fields, v1);
        if (v2.day == arg1 / 86400000) {
            v2.queued_today
        } else {
            0
        }
    }

    public fun ref_b<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.breaker.ref_b
    }

    public fun registry_edge_ppm<T0>(arg0: &TapRegistry<T0>, arg1: u64, arg2: u64) : u64 {
        let v0 = edge_config_at<T0>(arg0, arg2);
        let (_, v2, _) = mult_bounds_at<T0>(arg0, arg2);
        let v4 = if (arg1 == 0) {
            18446744073709551615
        } else {
            ((10000000000 / (arg1 as u128)) as u64)
        };
        let v5 = *0x1::vector::borrow<u64>(&v0.edge_ppm, 0);
        let v6 = 1;
        while (v6 < 0x1::vector::length<u64>(&v0.from_f_bps)) {
            let v7 = *0x1::vector::borrow<u64>(&v0.from_f_bps, v6);
            if (v4 >= v7 && (v7 < 1000000 || v2 > 1000000)) {
                v5 = *0x1::vector::borrow<u64>(&v0.edge_ppm, v6);
            };
            v6 = v6 + 1;
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(sat_add(v5, v0.delta_global_ppm), 1000000)
    }

    public(friend) fun release<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: u64, arg4: u64, arg5: bool) {
        let v0 = &mut arg0.counters;
        if (arg5) {
            v0.fin = v0.fin - arg4;
        } else {
            v0.pre = v0.pre - arg4;
            if (arg2 != 1) {
                *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 0) = *0x1::vector::borrow<u64>(&v0.dir_pre, 0) - arg3;
            };
            if (arg2 != 0) {
                *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 1) = *0x1::vector::borrow<u64>(&v0.dir_pre, 1) - arg3;
            };
        };
        v0.open_bets = v0.open_bets - 1;
        let v1 = row_mut<T0>(arg0, arg1);
        v1.open_payout = v1.open_payout - arg3;
        if (arg2 != 1) {
            *0x1::vector::borrow_mut<u64>(&mut v1.dir_payout, 0) = *0x1::vector::borrow<u64>(&v1.dir_payout, 0) - arg3;
        };
        if (arg2 != 0) {
            *0x1::vector::borrow_mut<u64>(&mut v1.dir_payout, 1) = *0x1::vector::borrow<u64>(&v1.dir_payout, 1) - arg3;
        };
        drop_row_if_empty<T0>(arg0, arg1);
    }

    public fun remove_account_caps<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: 0x2::object::ID) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = AcctCapKey{account_id: arg2};
        if (0x2::bag::contains<AcctCapKey>(&arg0.extra_fields, v0)) {
            0x2::bag::remove<AcctCapKey, AcctCapV1>(&mut arg0.extra_fields, v0);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_account_caps_event(0x2::object::id<TapRegistry<T0>>(arg0), arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 0, true);
    }

    public fun remove_keeper<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: address) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        if (0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg0.roles.keepers, &arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 11, 0, false, 0);
    }

    public fun remove_watcher<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: address) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        if (0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg2)) {
            0x2::vec_set::remove<address>(&mut arg0.roles.watchers, &arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 13, 0, false, 0);
    }

    public fun requests_paused<T0>(arg0: &TapRegistry<T0>) : bool {
        arg0.flags.admin_requests || arg0.flags.guardian_requests
    }

    fun rereference<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: u64) {
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835627125564243973);
        let v0 = cap_base<T0>(arg0, arg1);
        if (v0 == 0) {
            return
        };
        arg0.breaker.ref_b = v0;
        arg0.breaker.ref_b_ms = arg2;
        let v1 = owed_mode<T0>(arg0, arg1);
        set_cap_mode<T0>(arg0, v1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 21, v0, false, 0);
    }

    fun reset_ring<T0>(arg0: &mut TapRegistry<T0>) {
        let v0 = &mut arg0.ring;
        let v1 = vector[];
        let v2 = 0;
        while (v2 < 288) {
            0x1::vector::push_back<u64>(&mut v1, 0);
            v2 = v2 + 1;
        };
        v0.gain = v1;
        let v3 = vector[];
        let v4 = 0;
        while (v4 < 288) {
            0x1::vector::push_back<u64>(&mut v3, 0);
            v4 = v4 + 1;
        };
        v0.loss = v3;
        v0.gain_24h = 0;
        v0.loss_24h = 0;
    }

    public fun resume_ms<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.flags.resume_ms
    }

    public fun reward_edge_ppm(arg0: u64) : u64 {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg0, 80000)
    }

    fun ring_add<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: bool, arg3: u64) {
        advance_ring<T0>(arg0, arg3);
        let v0 = &mut arg0.ring;
        let v1 = v0.head % 288;
        if (arg2) {
            *0x1::vector::borrow_mut<u64>(&mut v0.gain, v1) = *0x1::vector::borrow<u64>(&v0.gain, v1) + arg1;
            v0.gain_24h = v0.gain_24h + arg1;
        } else {
            *0x1::vector::borrow_mut<u64>(&mut v0.loss, v1) = *0x1::vector::borrow<u64>(&v0.loss, v1) + arg1;
            v0.loss_24h = v0.loss_24h + arg1;
        };
    }

    public fun route_due<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.route.due
    }

    fun row_mut<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID) : &mut AcctRisk {
        if (!0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)) {
            let v0 = AcctRisk{
                open_payout : 0,
                dir_payout  : vector[0, 0],
            };
            0x2::table::add<0x2::object::ID, AcctRisk>(&mut arg0.accounts, arg1, v0);
        };
        0x2::table::borrow_mut<0x2::object::ID, AcctRisk>(&mut arg0.accounts, arg1)
    }

    fun sat_add(arg0: u64, arg1: u64) : u64 {
        let v0 = (arg0 as u128) + (arg1 as u128);
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    fun schedule_edge_config<T0>(arg0: &mut TapRegistry<T0>, arg1: EdgeConfigV1, arg2: u64) {
        let v0 = edge_configs<T0>(arg0);
        let v1 = vector[];
        let v2 = &v0;
        let v3 = 0;
        while (v3 < 0x1::vector::length<EdgeConfigV1>(v2)) {
            0x1::vector::push_back<u64>(&mut v1, 0x1::vector::borrow<EdgeConfigV1>(v2, v3).valid_from_ms);
            v3 = v3 + 1;
        };
        let (v4, v5) = versions_to_keep(&v1, arg2);
        let v6 = 0x1::vector::empty<EdgeConfigV1>();
        let v7 = v4;
        while (v7 < v5) {
            0x1::vector::push_back<EdgeConfigV1>(&mut v6, *0x1::vector::borrow<EdgeConfigV1>(&v0, v7));
            v7 = v7 + 1;
        };
        0x1::vector::push_back<EdgeConfigV1>(&mut v6, arg1);
        let v8 = EdgeConfigKey{dummy_field: false};
        let v9 = EdgeConfigsV1{configs: v6};
        upsert<T0, EdgeConfigKey, EdgeConfigsV1>(arg0, v8, v9);
    }

    public fun set_account_caps<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: 0x2::object::ID, arg3: u64, arg4: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = AcctCapKey{account_id: arg2};
        let v1 = AcctCapV1{
            scale_bps  : arg3,
            max_payout : arg4,
        };
        if (0x2::bag::contains<AcctCapKey>(&arg0.extra_fields, v0)) {
            *0x2::bag::borrow_mut<AcctCapKey, AcctCapV1>(&mut arg0.extra_fields, v0) = v1;
        } else {
            0x2::bag::add<AcctCapKey, AcctCapV1>(&mut arg0.extra_fields, v0, v1);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_account_caps_event(0x2::object::id<TapRegistry<T0>>(arg0), arg2, arg3, arg4, false);
    }

    public fun set_bet_ceiling<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = BetCeilingKey{dummy_field: false};
        if (0x2::bag::contains<BetCeilingKey>(&arg0.extra_fields, v0)) {
            0x2::bag::remove<BetCeilingKey, u64>(&mut arg0.extra_fields, v0);
        };
        if (arg2 > 0) {
            0x2::bag::add<BetCeilingKey, u64>(&mut arg0.extra_fields, v0, arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 24, arg2, false, 0);
    }

    public fun set_breaker_levels<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: vector<Level>) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(0x1::vector::length<Level>(&arg2) == 3, 13837315288230264845);
        let v0 = *0x1::vector::borrow<Level>(&arg2, 2);
        let v1 = *0x1::vector::borrow<Level>(&arg2, 1);
        let v2 = *0x1::vector::borrow<Level>(&arg2, 0);
        assert!(v2.loss_1h_bps > 0 && v2.loss_24h_bps > 0, 13837315296820199437);
        assert!(v2.loss_1h_bps < v1.loss_1h_bps && v1.loss_1h_bps < v0.loss_1h_bps, 13837315301115166733);
        assert!(v2.loss_24h_bps < v1.loss_24h_bps && v1.loss_24h_bps < v0.loss_24h_bps, 13837315305410134029);
        let v3 = if (v2.cap_mult_bps <= 10000) {
            if (v1.cap_mult_bps < v2.cap_mult_bps) {
                if (v1.cap_mult_bps > 0) {
                    v0.cap_mult_bps == 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13837315309705101325);
        arg0.breaker.levels = arg2;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 5, v0.loss_24h_bps, false, 0);
    }

    public fun set_breaker_timing<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = BreakerTimingKey{dummy_field: false};
        let v1 = BreakerTimingV1{
            level_hold_ms    : arg2,
            ref_b_refresh_ms : arg3,
        };
        upsert<T0, BreakerTimingKey, BreakerTimingV1>(arg0, v0, v1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 31, arg2, false, 0);
        let v2 = 0x1::vector::empty<u64>();
        let v3 = &mut v2;
        0x1::vector::push_back<u64>(v3, arg2);
        0x1::vector::push_back<u64>(v3, arg3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<TapRegistry<T0>>(arg0), 31, v2);
    }

    public fun set_budget<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg3 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 13836470511112683531);
        let v0 = BudgetParams{
            cap         : arg2,
            share_bps   : arg3,
            haircut_bps : arg4,
            r_floor     : arg5,
        };
        arg0.budget = v0;
        arg0.breaker.ref_b_ms = 0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 1, arg2, false, 0);
    }

    fun set_cap_mode<T0>(arg0: &mut TapRegistry<T0>, arg1: bool) {
        let v0 = CapModeKey{dummy_field: false};
        if (0x2::bag::contains<CapModeKey>(&arg0.extra_fields, v0)) {
            *0x2::bag::borrow_mut<CapModeKey, bool>(&mut arg0.extra_fields, v0) = arg1;
        } else {
            0x2::bag::add<CapModeKey, bool>(&mut arg0.extra_fields, v0, arg1);
        };
    }

    public fun set_caps<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: Caps) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = &arg2;
        let v1 = 0x1::vector::empty<u64>();
        let v2 = &mut v1;
        0x1::vector::push_back<u64>(v2, v0.bet_bps);
        0x1::vector::push_back<u64>(v2, v0.cell_bps);
        0x1::vector::push_back<u64>(v2, v0.column_bps);
        0x1::vector::push_back<u64>(v2, v0.account_column_bps);
        0x1::vector::push_back<u64>(v2, v0.account_open_bps);
        0x1::vector::push_back<u64>(v2, v0.account_dir_bps);
        0x1::vector::push_back<u64>(v2, v0.dir_bps);
        0x1::vector::push_back<u64>(v2, v0.pre_bps);
        0x1::vector::push_back<u64>(v2, v0.total_bps);
        let v3 = &v1;
        let v4 = 0;
        let v5;
        while (v4 < 0x1::vector::length<u64>(v3)) {
            let v6 = 0x1::vector::borrow<u64>(v3, v4);
            let v7 = *v6 > 0 && *v6 <= 10000;
            if (!v7) {
                v5 = false;
                /* label 10 */
                assert!(v5, 13837878190939308049);
                arg0.caps = arg2;
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 4, arg2.bet_bps, false, 0);
                return
            };
            v4 = v4 + 1;
        };
        v5 = true;
        /* goto 10 */
    }

    public fun set_coverage<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = CoverageKey{dummy_field: false};
        if (arg2 == 0) {
            assert!(arg3 == 0, 13839283448404508697);
            if (0x2::bag::contains<CoverageKey>(&arg0.extra_fields, v0)) {
                0x2::bag::remove<CoverageKey, CoverageV1>(&mut arg0.extra_fields, v0);
            };
        } else {
            assert!(arg2 >= 8000 && arg2 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 13839283461289410585);
            let v1 = CoverageV1{
                min_bps    : arg2,
                max_missed : arg3,
            };
            if (0x2::bag::contains<CoverageKey>(&arg0.extra_fields, v0)) {
                *0x2::bag::borrow_mut<CoverageKey, CoverageV1>(&mut arg0.extra_fields, v0) = v1;
            } else {
                0x2::bag::add<CoverageKey, CoverageV1>(&mut arg0.extra_fields, v0, v1);
            };
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 23, arg2, false, 0);
    }

    public fun set_econ<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = Econ{
            gas_per_bet     : arg2,
            sponsor_day_cap : arg3,
        };
        arg0.econ = v0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 7, arg2, false, 0);
    }

    public fun set_edge_config<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: vector<u64>, arg3: vector<u64>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert_schedule_lead(arg5, arg6);
        let v0 = 0x1::vector::length<u64>(&arg2);
        let v1 = if (v0 > 0) {
            if (v0 == 0x1::vector::length<u64>(&arg3)) {
                if (v0 <= 32) {
                    *0x1::vector::borrow<u64>(&arg2, 0) == 0
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13840973664064897057);
        assert!(arg4 < 1000000, 13840973668359864353);
        let v2 = 0;
        while (v2 < v0) {
            assert!(*0x1::vector::borrow<u64>(&arg3, v2) < 1000000, 13840973681244766241);
            if (v2 > 0) {
                assert!(*0x1::vector::borrow<u64>(&arg2, v2) > *0x1::vector::borrow<u64>(&arg2, v2 - 1), 13840973685539733537);
            };
            v2 = v2 + 1;
        };
        let v3 = 0x1::vector::empty<u64>();
        let v4 = &mut v3;
        0x1::vector::push_back<u64>(v4, arg5);
        0x1::vector::push_back<u64>(v4, arg4);
        0x1::vector::push_back<u64>(v4, v0);
        0x1::vector::append<u64>(&mut v3, arg2);
        0x1::vector::append<u64>(&mut v3, arg3);
        let v5 = EdgeConfigV1{
            from_f_bps       : arg2,
            edge_ppm         : arg3,
            delta_global_ppm : arg4,
            valid_from_ms    : arg5,
        };
        schedule_edge_config<T0>(arg0, v5, 0x2::clock::timestamp_ms(arg6));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 27, arg4, false, 0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<TapRegistry<T0>>(arg0), 27, v3);
    }

    public fun set_exposure<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg3 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 13836470588422094859);
        let v0 = exposure_mut<T0>(arg0);
        v0.cap = arg2;
        v0.funded_bps = arg3;
        arg0.breaker.ref_b_ms = 0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 18, arg2, false, 0);
    }

    public fun set_fill_tol<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        arg0.fill_tol_bps = arg2;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 3, arg2, false, 0);
    }

    public fun set_in_band_min_lead<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = InBandKey{dummy_field: false};
        if (arg2 == 0) {
            if (0x2::bag::contains<InBandKey>(&arg0.extra_fields, v0)) {
                0x2::bag::remove<InBandKey, u64>(&mut arg0.extra_fields, v0);
            };
        } else if (0x2::bag::contains<InBandKey>(&arg0.extra_fields, v0)) {
            *0x2::bag::borrow_mut<InBandKey, u64>(&mut arg0.extra_fields, v0) = arg2;
        } else {
            0x2::bag::add<InBandKey, u64>(&mut arg0.extra_fields, v0, arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 22, arg2, false, 0);
    }

    public fun set_mult_bounds<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = if (arg2 > 10000) {
            if (arg2 <= arg3) {
                arg3 <= arg4
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13840692390951518239);
        assert_schedule_lead(arg5, arg6);
        let v1 = mult_bounds_set<T0>(arg0);
        let v2 = vector[];
        let v3 = &v1;
        let v4 = 0;
        while (v4 < 0x1::vector::length<MultBoundsV1>(v3)) {
            0x1::vector::push_back<u64>(&mut v2, 0x1::vector::borrow<MultBoundsV1>(v3, v4).valid_from_ms);
            v4 = v4 + 1;
        };
        let (v5, v6) = versions_to_keep(&v2, 0x2::clock::timestamp_ms(arg6));
        let v7 = 0x1::vector::empty<MultBoundsV1>();
        let v8 = v5;
        while (v8 < v6) {
            0x1::vector::push_back<MultBoundsV1>(&mut v7, *0x1::vector::borrow<MultBoundsV1>(&v1, v8));
            v8 = v8 + 1;
        };
        let v9 = MultBoundsV1{
            min_mult_bps    : arg2,
            max_mult_bps    : arg3,
            clamp_limit_bps : arg4,
            valid_from_ms   : arg5,
        };
        0x1::vector::push_back<MultBoundsV1>(&mut v7, v9);
        let v10 = MultBoundsKey{dummy_field: false};
        let v11 = MultBoundsSetV1{configs: v7};
        upsert<T0, MultBoundsKey, MultBoundsSetV1>(arg0, v10, v11);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 26, arg3, false, 0);
        let v12 = 0x1::vector::empty<u64>();
        let v13 = &mut v12;
        0x1::vector::push_back<u64>(v13, arg5);
        0x1::vector::push_back<u64>(v13, arg2);
        0x1::vector::push_back<u64>(v13, arg3);
        0x1::vector::push_back<u64>(v13, arg4);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<TapRegistry<T0>>(arg0), 26, v12);
    }

    public fun set_mult_tiers<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: vector<u64>, arg3: vector<u64>) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = 0x1::vector::length<u64>(&arg2);
        assert!(v0 == 0x1::vector::length<u64>(&arg3) && v0 <= 32, 13840128397320912925);
        let v1 = 0;
        while (v1 < v0) {
            let v2 = *0x1::vector::borrow<u64>(&arg2, v1);
            assert!(v2 > 10000 && *0x1::vector::borrow<u64>(&arg3, v1) <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 13840128414500782109);
            if (v1 > 0) {
                assert!(v2 > *0x1::vector::borrow<u64>(&arg2, v1 - 1), 13840128418795749405);
            };
            v1 = v1 + 1;
        };
        let v3 = MultTiersKey{dummy_field: false};
        if (0x2::bag::contains<MultTiersKey>(&arg0.extra_fields, v3)) {
            0x2::bag::remove<MultTiersKey, MultTiersV1>(&mut arg0.extra_fields, v3);
        };
        let v4 = 0x1::vector::empty<u64>();
        0x1::vector::push_back<u64>(&mut v4, v0);
        0x1::vector::append<u64>(&mut v4, arg2);
        0x1::vector::append<u64>(&mut v4, arg3);
        if (v0 > 0) {
            let v5 = MultTiersV1{
                from_mult_bps : arg2,
                scale_bps     : arg3,
            };
            0x2::bag::add<MultTiersKey, MultTiersV1>(&mut arg0.extra_fields, v3, v5);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 25, v0, false, 0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<TapRegistry<T0>>(arg0), 25, v4);
    }

    public fun set_partial_accept_on_cap<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: bool) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = PartialAcceptKey{dummy_field: false};
        upsert<T0, PartialAcceptKey, bool>(arg0, v0, arg2);
        let v1 = if (arg2) {
            1
        } else {
            0
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 29, v1, false, 0);
    }

    public fun set_paused<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: bool, arg3: bool) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        arg0.flags.admin_requests = arg2;
        arg0.flags.admin_accepts = arg3;
        emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
    }

    public fun set_queue_guard<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg5 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps(), 13838722469840945175);
        let v0 = QueueGuardV1{
            gate_owed          : arg2,
            gate_nodes         : arg3,
            busy_owed          : arg4,
            busy_mult_bps      : arg5,
            cover_bps          : arg6,
            min_unfunded       : arg7,
            day_queue_cap      : arg8,
            acct_day_queue_cap : arg9,
            acct_open_cap      : arg10,
        };
        let v1 = QueueGuardKey{dummy_field: false};
        if (0x2::bag::contains<QueueGuardKey>(&arg0.extra_fields, v1)) {
            let v2 = QueueGuardKey{dummy_field: false};
            *0x2::bag::borrow_mut<QueueGuardKey, QueueGuardV1>(&mut arg0.extra_fields, v2) = v0;
        } else {
            let v3 = QueueGuardKey{dummy_field: false};
            0x2::bag::add<QueueGuardKey, QueueGuardV1>(&mut arg0.extra_fields, v3, v0);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 19, arg2, false, 0);
    }

    public fun set_signer_valid_until<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        arg0.signer_valid_until_ms = arg2;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 9, arg2, false, 0);
    }

    public fun set_stake_limit<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg2 > 0, 13841536906076356645);
        let v0 = StakeLimitKey{dummy_field: false};
        upsert<T0, StakeLimitKey, u64>(arg0, v0, arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 28, arg2, false, 0);
    }

    public fun signer_valid_until_ms<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.signer_valid_until_ms
    }

    public fun sponsor_day_cap<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.econ.sponsor_day_cap
    }

    public fun stake_limit<T0>(arg0: &TapRegistry<T0>) : u64 {
        let v0 = StakeLimitKey{dummy_field: false};
        if (0x2::bag::contains<StakeLimitKey>(&arg0.extra_fields, v0)) {
            let v2 = StakeLimitKey{dummy_field: false};
            *0x2::bag::borrow<StakeLimitKey, u64>(&arg0.extra_fields, v2)
        } else {
            10000000000
        }
    }

    public(friend) fun sync_cap_mode<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) {
        let v0 = owed_mode<T0>(arg0, arg1);
        let v1 = CapModeKey{dummy_field: false};
        let v2 = 0x2::bag::contains<CapModeKey>(&arg0.extra_fields, v1) && *0x2::bag::borrow<CapModeKey, bool>(&arg0.extra_fields, v1);
        if (v0 == v2) {
            return
        };
        arg0.breaker.ref_b_ms = 0;
        set_cap_mode<T0>(arg0, v0);
    }

    public(friend) fun take_due<T0>(arg0: &mut TapRegistry<T0>, arg1: u64) {
        arg0.route.due = arg0.route.due - arg1;
    }

    public(friend) fun take_gas_due<T0>(arg0: &mut TapRegistry<T0>, arg1: u64) {
        arg0.route.gas_due = arg0.route.gas_due - arg1;
    }

    public fun tier_scale_bps<T0>(arg0: &TapRegistry<T0>, arg1: u64) : u64 {
        let v0 = MultTiersKey{dummy_field: false};
        if (!0x2::bag::contains<MultTiersKey>(&arg0.extra_fields, v0)) {
            return 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps()
        };
        let v1 = MultTiersKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<MultTiersKey, MultTiersV1>(&arg0.extra_fields, v1);
        let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps();
        let v4 = 0;
        while (v4 < 0x1::vector::length<u64>(&v2.from_mult_bps)) {
            if (arg1 >= *0x1::vector::borrow<u64>(&v2.from_mult_bps, v4)) {
                v3 = *0x1::vector::borrow<u64>(&v2.scale_bps, v4);
            };
            v4 = v4 + 1;
        };
        v3
    }

    public fun trailing_losses<T0>(arg0: &TapRegistry<T0>) : (u64, u64) {
        let v0 = &arg0.ring;
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        while (v3 < 12) {
            let v4 = (v0.head + 288 - v3) % 288;
            v1 = v1 + *0x1::vector::borrow<u64>(&v0.gain, v4);
            v2 = v2 + *0x1::vector::borrow<u64>(&v0.loss, v4);
            v3 = v3 + 1;
        };
        (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(v2, v1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(v0.loss_24h, v0.gain_24h))
    }

    fun upsert<T0, T1: copy + drop + store, T2: drop + store>(arg0: &mut TapRegistry<T0>, arg1: T1, arg2: T2) {
        if (0x2::bag::contains<T1>(&arg0.extra_fields, arg1)) {
            *0x2::bag::borrow_mut<T1, T2>(&mut arg0.extra_fields, arg1) = arg2;
        } else {
            0x2::bag::add<T1, T2>(&mut arg0.extra_fields, arg1, arg2);
        };
    }

    public(friend) fun versions_to_keep(arg0: &vector<u64>, arg1: u64) : (u64, u64) {
        let v0 = 0;
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(arg0)) {
            let v2 = 0x1::vector::borrow<u64>(arg0, v1);
            if (*v2 <= arg1) {
                v0 = v0 + 1;
            } else {
                assert!((*v2 as u128) >= (arg1 as u128) + (10000 as u128), 13841817668088627239);
            };
            v1 = v1 + 1;
        };
        let v3 = if (v0 > 3 - 1) {
            v0 - 3 - 1
        } else {
            0
        };
        (v3, v0)
    }

    // decompiled from Move bytecode v7
}

