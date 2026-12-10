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
        TapRegistry<T0>{
            id                    : 0x2::object::new(arg2),
            version               : 1,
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
        }
    }

    public fun id<T0>(arg0: &TapRegistry<T0>) : 0x2::object::ID {
        0x2::object::id<TapRegistry<T0>>(arg0)
    }

    public fun assert_admin<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(arg0.config_id, arg1);
    }

    public fun assert_version<T0>(arg0: &TapRegistry<T0>) {
        assert!(arg0.version == 1, 13835059313707581441);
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

    public fun account_dir<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u8) : u64 {
        if (0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)) {
            *0x1::vector::borrow<u64>(&0x2::table::borrow<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1).dir_payout, (arg2 as u64))
        } else {
            0
        }
    }

    public fun account_open<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : u64 {
        if (0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)) {
            0x2::table::borrow<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1).open_payout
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
        assert!(!0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg2), 13838437799408435221);
        if (!0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg0.roles.keepers, arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 10, 0, false, 0);
    }

    public fun add_watcher<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: address) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(!0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg2), 13838437868127911957);
        if (!0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg2)) {
            0x2::vec_set::insert<address>(&mut arg0.roles.watchers, arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 12, 0, false, 0);
    }

    public fun admin_force_pause<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: bool, arg3: bool, arg4: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg2 || arg3, 13839564455229653015);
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
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835623595101126661);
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
        *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, (arg2 as u64)) = *0x1::vector::borrow<u64>(&v0.dir_pre, (arg2 as u64)) + arg3;
        v0.open_bets = v0.open_bets + 1;
        let v1 = row_mut<T0>(arg0, arg1);
        v1.open_payout = v1.open_payout + arg3;
        *0x1::vector::borrow_mut<u64>(&mut v1.dir_payout, (arg2 as u64)) = *0x1::vector::borrow<u64>(&v1.dir_payout, (arg2 as u64)) + arg3;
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
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1) == arg0.config_id, 13835340814454226947);
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg2) == arg0.exchange_id, 13835622293726035973);
    }

    public fun assert_config<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config) {
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1) == arg0.config_id, 13835340835929063427);
    }

    public fun assert_guardian<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>) {
        assert_config<T0>(arg0, arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_role<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::uid(arg1), arg0.config_id, arg2);
    }

    public fun assert_keeper<T0>(arg0: &TapRegistry<T0>, arg1: address) {
        assert!(0x2::vec_set::contains<address>(&arg0.roles.keepers, &arg1), 13835903798767648775);
    }

    public fun assert_watcher<T0>(arg0: &TapRegistry<T0>, arg1: address) {
        assert!(0x2::vec_set::contains<address>(&arg0.roles.watchers, &arg1), 13836185278039457801);
    }

    public fun b_tap<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let v0 = &arg0.budget;
        let v1 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve<T0>(arg1);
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
        let v0 = if (arg0.breaker.ref_b == 0) {
            true
        } else if (arg0.breaker.ref_b_ms == 0) {
            true
        } else {
            arg2 >= arg0.breaker.ref_b_ms + 3600000
        };
        if (v0) {
            arg0.breaker.ref_b = arg1;
            arg0.breaker.ref_b_ms = arg2;
        };
        let v1 = arg0.breaker.ref_b;
        let v2 = arg0.breaker.levels;
        let v3 = 0;
        while (v3 < 2) {
            if (*0x1::vector::borrow<bool>(&arg0.breaker.active, v3)) {
                let v4 = *0x1::vector::borrow<Level>(&v2, v3);
                let v5 = clearance_ms<T0>(arg0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v1, v4.loss_1h_bps), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v1, v4.loss_24h_bps), arg2);
                if (0x1::option::is_some<u64>(&v5)) {
                    *0x1::vector::borrow_mut<bool>(&mut arg0.breaker.active, v3) = false;
                    *0x1::vector::borrow_mut<u64>(&mut arg0.breaker.on_until_ms, v3) = 0x1::option::destroy_some<u64>(v5) + 3600000;
                };
            };
            v3 = v3 + 1;
        };
        advance_ring<T0>(arg0, arg2);
        arg0.breaker.last_eval_ms = arg2;
        let (v6, v7) = trailing_losses<T0>(arg0);
        let v8 = 0;
        let v9 = 0;
        while (v9 < 3) {
            let v10 = 0x1::vector::borrow<Level>(&v2, v9);
            let v11 = v6 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v1, v10.loss_1h_bps) || v7 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v1, v10.loss_24h_bps);
            if (v9 == 2) {
                if (v11 && !arg0.breaker.latched) {
                    arg0.breaker.latched = true;
                    emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
                };
            } else if (v11) {
                *0x1::vector::borrow_mut<bool>(&mut arg0.breaker.active, v9) = true;
            };
            if (v11 || v9 < 2 && arg2 < *0x1::vector::borrow<u64>(&arg0.breaker.on_until_ms, v9)) {
                v8 = (v9 as u8) + 1;
            };
            v9 = v9 + 1;
        };
        if (v8 != arg0.breaker.last_level) {
            arg0.breaker.last_level = v8;
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_breaker_level_event(0x2::object::id<TapRegistry<T0>>(arg0), v8, v6, v7, v1);
        };
        if (v8 == 3) {
            return (0, 3)
        };
        let v12 = if (v8 == 0) {
            10000
        } else {
            0x1::vector::borrow<Level>(&v2, ((v8 - 1) as u64)).cap_mult_bps
        };
        (v12, v8)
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
        rereference<T0>(arg0, arg1, 0x2::clock::timestamp_ms(arg3));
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

    public fun config_id<T0>(arg0: &TapRegistry<T0>) : 0x2::object::ID {
        arg0.config_id
    }

    public fun counters_fin<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.counters.fin
    }

    public fun counters_pre<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.counters.pre
    }

    public fun create_and_share<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg0), arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg0);
        let v0 = if (arg3 <= 1000000000000) {
            if (arg4 <= 3000) {
                arg5 <= 50000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13836466306339700747);
        let v1 = new<T0>(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg0), 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1), arg6);
        v1.budget.cap = arg3;
        v1.budget.share_bps = arg4;
        v1.econ.gas_per_bet = arg5;
        let v2 = 0x2::object::id<TapRegistry<T0>>(&v1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_create_registry_event(v2, 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1), 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg0));
        0x2::transfer::share_object<TapRegistry<T0>>(v1);
        v2
    }

    public fun cum_gain<T0>(arg0: &TapRegistry<T0>) : u128 {
        arg0.route.cum_gain
    }

    public fun cum_loss<T0>(arg0: &TapRegistry<T0>) : u128 {
        arg0.route.cum_loss
    }

    public fun dir_pre<T0>(arg0: &TapRegistry<T0>, arg1: u8) : u64 {
        *0x1::vector::borrow<u64>(&arg0.counters.dir_pre, (arg1 as u64))
    }

    fun drop_row_if_empty<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID) {
        if (0x2::table::borrow<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1).open_payout == 0) {
            0x2::table::remove<0x2::object::ID, AcctRisk>(&mut arg0.accounts, arg1);
        };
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

    public fun fill_tol_bps<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.fill_tol_bps
    }

    public fun finality_hold<T0>(arg0: &TapRegistry<T0>) : bool {
        arg0.flags.finality_hold
    }

    public fun free_cash<T0>(arg0: &TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : u64 {
        let v0 = &arg0.budget;
        let v1 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve<T0>(arg1);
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

    public fun gas_due<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.route.gas_due
    }

    public fun gas_per_bet<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.econ.gas_per_bet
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
            assert!(v5 == 0 || v2 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v5, v4.loss_1h_bps) && v3 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v5, v4.loss_24h_bps), 13837594285010976783);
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
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835623376057794565);
        if (arg7 && arg0.breaker.latched) {
            rereference<T0>(arg0, arg1, 0x2::clock::timestamp_ms(arg8));
        };
        guardian_resume<T0>(arg0, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun guardian_zero_budget<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>) {
        assert_version<T0>(arg0);
        assert_guardian<T0>(arg0, arg1, arg2);
        arg0.budget.cap = 0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 1, 0, false, 0);
    }

    public fun has_account_row<T0>(arg0: &TapRegistry<T0>, arg1: 0x2::object::ID) : bool {
        0x2::table::contains<0x2::object::ID, AcctRisk>(&arg0.accounts, arg1)
    }

    public fun hwm<T0>(arg0: &TapRegistry<T0>) : u128 {
        arg0.route.hwm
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

    public fun migrate<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        assert_admin<T0>(arg0, arg1);
        assert!(arg0.version < 1, 13838157385288515603);
        arg0.version = 1;
    }

    public(friend) fun move_to_fin<T0>(arg0: &mut TapRegistry<T0>, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = &mut arg0.counters;
        v0.pre = v0.pre - arg1;
        v0.fin = v0.fin + arg1;
        *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 0) = *0x1::vector::borrow<u64>(&v0.dir_pre, 0) - arg2;
        *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, 1) = *0x1::vector::borrow<u64>(&v0.dir_pre, 1) - arg3;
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

    public fun open_bets<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.counters.open_bets
    }

    public fun outflow(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = arg0 - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg1, 10000));
        v0 - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg2, 10000)), v0)
    }

    public(friend) fun pause_accepts_for_dispute<T0>(arg0: &mut TapRegistry<T0>) {
        arg0.flags.dispute = true;
        emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
    }

    public fun pause_sources<T0>(arg0: &TapRegistry<T0>) : (bool, bool, bool, bool, bool, bool) {
        let v0 = &arg0.flags;
        (v0.admin_requests, v0.admin_accepts, v0.guardian_requests, v0.guardian_accepts, v0.dispute, arg0.breaker.latched)
    }

    public fun ref_b<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.breaker.ref_b
    }

    public(friend) fun release<T0>(arg0: &mut TapRegistry<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: u64, arg4: u64, arg5: bool) {
        let v0 = &mut arg0.counters;
        if (arg5) {
            v0.fin = v0.fin - arg4;
        } else {
            v0.pre = v0.pre - arg4;
            *0x1::vector::borrow_mut<u64>(&mut v0.dir_pre, (arg2 as u64)) = *0x1::vector::borrow<u64>(&v0.dir_pre, (arg2 as u64)) - arg3;
        };
        v0.open_bets = v0.open_bets - 1;
        let v1 = row_mut<T0>(arg0, arg1);
        v1.open_payout = v1.open_payout - arg3;
        *0x1::vector::borrow_mut<u64>(&mut v1.dir_payout, (arg2 as u64)) = *0x1::vector::borrow<u64>(&v1.dir_payout, (arg2 as u64)) - arg3;
        drop_row_if_empty<T0>(arg0, arg1);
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
        assert!(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1) == arg0.exchange_id, 13835623466252107781);
        let v0 = b_tap<T0>(arg0, arg1);
        if (v0 == 0) {
            return
        };
        arg0.breaker.ref_b = v0;
        arg0.breaker.ref_b_ms = arg2;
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

    public fun set_breaker_levels<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: vector<Level>) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(0x1::vector::length<Level>(&arg2) == 3, 13837311757767147533);
        let v0 = *0x1::vector::borrow<Level>(&arg2, 2);
        let v1 = *0x1::vector::borrow<Level>(&arg2, 1);
        let v2 = *0x1::vector::borrow<Level>(&arg2, 0);
        assert!(v2.loss_1h_bps > 0 && v2.loss_24h_bps > 0, 13837311766357082125);
        assert!(v2.loss_1h_bps < v1.loss_1h_bps && v1.loss_1h_bps < v0.loss_1h_bps, 13837311770652049421);
        assert!(v2.loss_24h_bps < v1.loss_24h_bps && v1.loss_24h_bps < v0.loss_24h_bps, 13837311774947016717);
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
        assert!(v3, 13837311779241984013);
        assert!(v0.loss_1h_bps <= 5000 && v0.loss_24h_bps <= 6000, 13837311783536951309);
        arg0.breaker.levels = arg2;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 5, v0.loss_24h_bps, false, 0);
    }

    public fun set_budget<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        let v0 = if (arg2 <= 1000000000000) {
            if (arg3 <= 3000) {
                arg4 <= 10000
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13836467191102963723);
        let v1 = BudgetParams{
            cap         : arg2,
            share_bps   : arg3,
            haircut_bps : arg4,
            r_floor     : arg5,
        };
        arg0.budget = v1;
        arg0.breaker.ref_b_ms = 0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 1, arg2, false, 0);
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
                assert!(v5, 13837874660476190737);
                arg0.caps = arg2;
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 4, arg2.bet_bps, false, 0);
                return
            };
            v4 = v4 + 1;
        };
        v5 = true;
        /* goto 10 */
    }

    public fun set_econ<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64, arg3: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        assert!(arg2 <= 50000, 13836467401556361227);
        let v0 = Econ{
            gas_per_bet     : arg2,
            sponsor_day_cap : arg3,
        };
        arg0.econ = v0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 7, arg2, false, 0);
    }

    public fun set_fill_tol<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        arg0.fill_tol_bps = arg2;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 3, arg2, false, 0);
    }

    public fun set_paused<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: bool, arg3: bool) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        arg0.flags.admin_requests = arg2;
        arg0.flags.admin_accepts = arg3;
        emit_pause_transitions<T0>(arg0, requests_paused<T0>(arg0), accepts_paused<T0>(arg0));
    }

    public fun set_signer_valid_until<T0>(arg0: &mut TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u64) {
        assert_version<T0>(arg0);
        assert_admin<T0>(arg0, arg1);
        arg0.signer_valid_until_ms = arg2;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<TapRegistry<T0>>(arg0), 9, arg2, false, 0);
    }

    public fun signer_valid_until_ms<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.signer_valid_until_ms
    }

    public fun sponsor_day_cap<T0>(arg0: &TapRegistry<T0>) : u64 {
        arg0.econ.sponsor_day_cap
    }

    public(friend) fun take_due<T0>(arg0: &mut TapRegistry<T0>, arg1: u64) {
        arg0.route.due = arg0.route.due - arg1;
    }

    public(friend) fun take_gas_due<T0>(arg0: &mut TapRegistry<T0>, arg1: u64) {
        arg0.route.gas_due = arg0.route.gas_due - arg1;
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

    // decompiled from Move bytecode v7
}

