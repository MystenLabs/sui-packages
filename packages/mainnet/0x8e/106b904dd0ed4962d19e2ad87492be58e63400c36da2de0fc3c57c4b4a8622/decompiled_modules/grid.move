module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid {
    struct GridCapsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GridCapsV1 has copy, drop, store {
        bet_scale_bps: u64,
        cell_scale_bps: u64,
        column_scale_bps: u64,
        max_payout: u64,
    }

    struct GridEdgeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct GridEdgeV1 has copy, drop, store {
        delta_ppm: vector<u64>,
        valid_from_ms: vector<u64>,
    }

    struct LivenessKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LivenessV1 has copy, drop, store {
        attest_lag_ms: u64,
        max_sparse_per_day: u64,
    }

    struct Geometry has copy, drop, store {
        step_wad: u128,
        version: u64,
    }

    struct ProofPolicy has copy, drop, store {
        version: u64,
        feed_id: u32,
        channel_ms: u64,
        confirm_ms: u64,
        min_publishers: u64,
        lazer_state_id: 0x2::object::ID,
        slot_ms: u64,
        finality_ms: u64,
        seal_grace_ms: u64,
        max_hold_ms: u64,
    }

    struct Timing has copy, drop, store {
        delay_ms: u64,
        fill_window_ms: u64,
        accept_window_ms: u64,
        inclusion_margin_ms: u64,
        lead_ms: u64,
        max_tick_age_ms: u64,
        max_carry_ms: u64,
        horizon_ms: u64,
        root_post_ms: u64,
        min_stake: u64,
        max_stake: u64,
    }

    struct PricerCommit has copy, drop, store {
        version: u64,
        tables_hash: vector<u8>,
        state_hash: vector<u8>,
        valid_from_ms: u64,
    }

    struct SheetRoot has copy, drop, store {
        root: vector<u8>,
        n_leaves: u64,
        pricer_version: u64,
        posted_ms: u64,
    }

    struct RootSlotKey has copy, drop, store {
        slot: u64,
    }

    struct RootSlot has copy, drop, store {
        epoch_ms: u64,
        sheet: SheetRoot,
    }

    struct Live has store {
        last_beat_ms: u64,
        last_watch_ms: u64,
        resume_ms: u64,
        finality_hold: bool,
        sparse_day: u64,
        sparse_today: u64,
        sparse_hold: bool,
        attest_ext_ms: u64,
        unattested: 0x2::vec_map::VecMap<u64, Track>,
    }

    struct Track has copy, drop, store {
        seal_deadline_ms: u64,
        first_seal_ms: u64,
    }

    struct Voids has copy, drop, store {
        day: u64,
        count: u64,
        payout: u64,
    }

    struct Grid<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        registry_id: 0x2::object::ID,
        enabled: bool,
        geometry: Geometry,
        policy: ProofPolicy,
        timing: Timing,
        pricer: PricerCommit,
        prev_pricer: PricerCommit,
        sheet_roots: 0x2::table::Table<u64, SheetRoot>,
        envelope_default: u64,
        envelope: 0x2::table::Table<u16, u64>,
        ceilings: 0x2::table::Table<u16, u64>,
        live: Live,
        voids: Voids,
        extra_fields: 0x2::bag::Bag,
    }

    fun new<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: u32, arg2: u128, arg3: u64, arg4: u64, arg5: 0x2::object::ID, arg6: &mut 0x2::tx_context::TxContext) : Grid<T0> {
        let v0 = if (arg2 > 0) {
            if (arg3 >= 1000) {
                arg3 % 1000 == 0
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13835622160581984257);
        assert!(arg4 <= 65535, 13835903639853727745);
        let v1 = PricerCommit{
            version       : 0,
            tables_hash   : b"",
            state_hash    : b"",
            valid_from_ms : 18446744073709551615,
        };
        let v2 = Geometry{
            step_wad : arg2,
            version  : 1,
        };
        let v3 = ProofPolicy{
            version        : 1,
            feed_id        : arg1,
            channel_ms     : 200,
            confirm_ms     : 0,
            min_publishers : arg4,
            lazer_state_id : arg5,
            slot_ms        : arg3,
            finality_ms    : 120000,
            seal_grace_ms  : 15000,
            max_hold_ms    : 86400000,
        };
        let v4 = Timing{
            delay_ms            : 2000,
            fill_window_ms      : 200,
            accept_window_ms    : 3500,
            inclusion_margin_ms : 500,
            lead_ms             : 2000,
            max_tick_age_ms     : 1500,
            max_carry_ms        : 1000,
            horizon_ms          : 300000,
            root_post_ms        : 1000,
            min_stake           : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(1000000, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::stake_limit<T0>(arg0)),
            max_stake           : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(50000000, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::stake_limit<T0>(arg0)),
        };
        let (_, v6, _) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::mult_bounds<T0>(arg0);
        let v8 = Live{
            last_beat_ms  : 0,
            last_watch_ms : 0,
            resume_ms     : 0,
            finality_hold : false,
            sparse_day    : 0,
            sparse_today  : 0,
            sparse_hold   : false,
            attest_ext_ms : 0,
            unattested    : 0x2::vec_map::empty<u64, Track>(),
        };
        let v9 = Voids{
            day    : 0,
            count  : 0,
            payout : 0,
        };
        Grid<T0>{
            id               : 0x2::object::new(arg6),
            version          : 2,
            registry_id      : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0),
            enabled          : true,
            geometry         : v2,
            policy           : v3,
            timing           : v4,
            pricer           : v1,
            prev_pricer      : v1,
            sheet_roots      : 0x2::table::new<u64, SheetRoot>(arg6),
            envelope_default : v6,
            envelope         : 0x2::table::new<u16, u64>(arg6),
            ceilings         : 0x2::table::new<u16, u64>(arg6),
            live             : v8,
            voids            : v9,
            extra_fields     : 0x2::bag::new(arg6),
        }
    }

    public fun id<T0>(arg0: &Grid<T0>) : 0x2::object::ID {
        0x2::object::id<Grid<T0>>(arg0)
    }

    public fun accept_window_ms(arg0: &Timing) : u64 {
        arg0.accept_window_ms
    }

    public fun accepts_blocked<T0>(arg0: &Grid<T0>, arg1: u64) : bool {
        if (arg0.live.sparse_hold) {
            return true
        };
        let (v0, _) = liveness<T0>(arg0);
        let (_, v3) = 0x2::vec_map::into_keys_values<u64, Track>(arg0.live.unattested);
        let v4 = v3;
        let v5 = &v4;
        let v6 = 0;
        let v7;
        while (v6 < 0x1::vector::length<Track>(v5)) {
            let v8 = 0x1::vector::borrow<Track>(v5, v6);
            if (v8.first_seal_ms == 0 && arg1 > v8.seal_deadline_ms || (arg1 as u128) > (v8.first_seal_ms as u128) + (v0 as u128) + (arg0.live.attest_ext_ms as u128)) {
                v7 = true;
                return v7
            };
            v6 = v6 + 1;
        };
        v7 = false;
        v7
    }

    public fun assert_registry<T0>(arg0: &Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>) {
        assert_version<T0>(arg0);
        assert!(arg0.registry_id == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg1), 13835340960483115009);
    }

    public fun assert_version<T0>(arg0: &Grid<T0>) {
        assert!(arg0.version == 2, 13835059464031436801);
    }

    public fun ceiling<T0>(arg0: &Grid<T0>, arg1: u16) : u64 {
        let v0 = if (0x2::table::contains<u16, u64>(&arg0.envelope, arg1)) {
            *0x2::table::borrow<u16, u64>(&arg0.envelope, arg1)
        } else {
            arg0.envelope_default
        };
        if (0x2::table::contains<u16, u64>(&arg0.ceilings, arg1)) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(*0x2::table::borrow<u16, u64>(&arg0.ceilings, arg1), v0)
        } else {
            v0
        }
    }

    public fun channel_ms(arg0: &ProofPolicy) : u64 {
        arg0.channel_ms
    }

    public fun commit_pricer<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: u64, arg3: vector<u8>, arg4: vector<u8>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg1, 0x2::tx_context::sender(arg7));
        assert!(arg2 > arg0.pricer.version && arg5 >= 0x2::clock::timestamp_ms(arg6), 13837031506855854081);
        if (arg0.pricer.version > 0 && 0x2::clock::timestamp_ms(arg6) >= arg0.pricer.valid_from_ms) {
            arg0.prev_pricer = arg0.pricer;
        };
        let v0 = PricerCommit{
            version       : arg2,
            tables_hash   : arg3,
            state_hash    : arg4,
            valid_from_ms : arg5,
        };
        arg0.pricer = v0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_commit_pricer_event(0x2::object::id<Grid<T0>>(arg0), arg2, arg3, arg4, arg5);
    }

    public fun confirm_ms(arg0: &ProofPolicy) : u64 {
        arg0.confirm_ms
    }

    public fun create_and_share<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg2: u32, arg3: u128, arg4: u64, arg5: u64, arg6: 0x2::object::ID, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg0, arg1);
        let (_, v1, _) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::mult_bounds<T0>(arg0);
        assert!(arg7 <= v1, 13837310954608066561);
        let v3 = new<T0>(arg0, arg2, arg3, arg4, arg5, arg6, arg8);
        v3.envelope_default = arg7;
        let v4 = 0x2::object::id<Grid<T0>>(&v3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_create_grid_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0), v4, arg2, arg4, arg3);
        0x2::transfer::share_object<Grid<T0>>(v3);
        v4
    }

    public fun delay_ms(arg0: &Timing) : u64 {
        arg0.delay_ms
    }

    public fun edge_delta_at<T0>(arg0: &Grid<T0>, arg1: u64) : u64 {
        let v0 = GridEdgeKey{dummy_field: false};
        if (!0x2::bag::contains<GridEdgeKey>(&arg0.extra_fields, v0)) {
            return 0
        };
        let v1 = GridEdgeKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<GridEdgeKey, GridEdgeV1>(&arg0.extra_fields, v1);
        *0x1::vector::borrow<u64>(&v2.delta_ppm, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::live_index(&v2.valid_from_ms, arg1))
    }

    public fun edge_deltas<T0>(arg0: &Grid<T0>) : (vector<u64>, vector<u64>) {
        let v0 = GridEdgeKey{dummy_field: false};
        if (!0x2::bag::contains<GridEdgeKey>(&arg0.extra_fields, v0)) {
            return (vector[0], vector[0])
        };
        let v1 = GridEdgeKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<GridEdgeKey, GridEdgeV1>(&arg0.extra_fields, v1);
        (v2.delta_ppm, v2.valid_from_ms)
    }

    public fun enabled<T0>(arg0: &Grid<T0>) : bool {
        arg0.enabled
    }

    public fun envelope<T0>(arg0: &Grid<T0>, arg1: u16) : u64 {
        if (0x2::table::contains<u16, u64>(&arg0.envelope, arg1)) {
            *0x2::table::borrow<u16, u64>(&arg0.envelope, arg1)
        } else {
            arg0.envelope_default
        }
    }

    public fun expected_ticks(arg0: &ProofPolicy) : u64 {
        if (arg0.channel_ms == 0) {
            0
        } else {
            arg0.slot_ms / arg0.channel_ms
        }
    }

    public fun feed_id(arg0: &ProofPolicy) : u32 {
        arg0.feed_id
    }

    public fun fill_window_ms(arg0: &Timing) : u64 {
        arg0.fill_window_ms
    }

    public fun finality_ms(arg0: &ProofPolicy) : u64 {
        arg0.finality_ms
    }

    public fun geometry<T0>(arg0: &Grid<T0>) : Geometry {
        arg0.geometry
    }

    public fun geometry_version(arg0: &Geometry) : u64 {
        arg0.version
    }

    public fun grid_caps<T0>(arg0: &Grid<T0>) : (u64, u64, u64, u64) {
        let v0 = GridCapsKey{dummy_field: false};
        if (!0x2::bag::contains<GridCapsKey>(&arg0.extra_fields, v0)) {
            return (10000, 10000, 10000, 0)
        };
        let v1 = GridCapsKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<GridCapsKey, GridCapsV1>(&arg0.extra_fields, v1);
        (v2.bet_scale_bps, v2.cell_scale_bps, v2.column_scale_bps, v2.max_payout)
    }

    public fun grid_finality_hold<T0>(arg0: &Grid<T0>) : bool {
        arg0.live.finality_hold || arg0.live.sparse_hold
    }

    public fun guardian_clear_sparse_hold<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg4: &0x2::clock::Clock) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_guardian<T0>(arg1, arg2, arg3);
        arg0.live.sparse_hold = false;
        arg0.live.resume_ms = 0x2::clock::timestamp_ms(arg4);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 36, 0);
    }

    public fun guardian_extend_attest<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg4: u64) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_guardian<T0>(arg1, arg2, arg3);
        assert!(arg4 <= 86400000, 13837875811527098369);
        arg0.live.attest_ext_ms = arg4;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 37, arg4);
    }

    public fun has_envelope_row<T0>(arg0: &Grid<T0>, arg1: u16) : bool {
        0x2::table::contains<u16, u64>(&arg0.envelope, arg1)
    }

    public fun heartbeat<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg1, 0x2::tx_context::sender(arg3));
        let v0 = 0x2::clock::timestamp_ms(arg2);
        let v1 = arg0.live.last_beat_ms == 0 || v0 > arg0.live.last_beat_ms + 30000;
        if (v1) {
            arg0.live.resume_ms = v0;
        };
        arg0.live.last_beat_ms = v0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_beat_grid_event(0x2::object::id<Grid<T0>>(arg0), 0, v0, v1);
    }

    public fun horizon_ms(arg0: &Timing) : u64 {
        arg0.horizon_ms
    }

    public fun inclusion_margin_ms(arg0: &Timing) : u64 {
        arg0.inclusion_margin_ms
    }

    public fun is_live<T0>(arg0: &Grid<T0>, arg1: u64) : bool {
        if (arg0.live.last_beat_ms > 0) {
            if (arg0.live.last_watch_ms > 0) {
                if (arg1 <= arg0.live.last_beat_ms + 30000) {
                    arg1 <= arg0.live.last_watch_ms + 30000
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

    public fun last_beat_ms<T0>(arg0: &Grid<T0>) : u64 {
        arg0.live.last_beat_ms
    }

    public fun last_watch_ms<T0>(arg0: &Grid<T0>) : u64 {
        arg0.live.last_watch_ms
    }

    public fun lazer_state_id(arg0: &ProofPolicy) : 0x2::object::ID {
        arg0.lazer_state_id
    }

    public fun lead_ms(arg0: &Timing) : u64 {
        arg0.lead_ms
    }

    public fun liveness<T0>(arg0: &Grid<T0>) : (u64, u64) {
        let v0 = LivenessKey{dummy_field: false};
        if (!0x2::bag::contains<LivenessKey>(&arg0.extra_fields, v0)) {
            return (60000, 3)
        };
        let v1 = LivenessKey{dummy_field: false};
        let v2 = 0x2::bag::borrow<LivenessKey, LivenessV1>(&arg0.extra_fields, v1);
        (v2.attest_lag_ms, v2.max_sparse_per_day)
    }

    public fun max_carry_ms(arg0: &Timing) : u64 {
        arg0.max_carry_ms
    }

    public fun max_hold_ms(arg0: &ProofPolicy) : u64 {
        arg0.max_hold_ms
    }

    public fun max_stake(arg0: &Timing) : u64 {
        arg0.max_stake
    }

    public fun max_tick_age_ms(arg0: &Timing) : u64 {
        arg0.max_tick_age_ms
    }

    public fun max_tracked_books() : u64 {
        1024
    }

    public fun migrate<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>) {
        assert!(arg0.registry_id == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg1), 13835342369232388097);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        assert!(arg0.version + 1 == 2, 13839001556815249409);
        arg0.version = 2;
    }

    public fun min_publishers(arg0: &ProofPolicy) : u64 {
        arg0.min_publishers
    }

    public fun min_stake(arg0: &Timing) : u64 {
        arg0.min_stake
    }

    public fun new_timing(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64) : Timing {
        Timing{
            delay_ms            : arg0,
            fill_window_ms      : arg1,
            accept_window_ms    : arg2,
            inclusion_margin_ms : arg3,
            lead_ms             : arg4,
            max_tick_age_ms     : arg5,
            max_carry_ms        : arg6,
            horizon_ms          : arg7,
            root_post_ms        : arg8,
            min_stake           : arg9,
            max_stake           : arg10,
        }
    }

    public(friend) fun note_late_seal<T0>(arg0: &mut Grid<T0>, arg1: u64) {
        arg0.live.resume_ms = arg1;
    }

    public(friend) fun note_sealed<T0>(arg0: &mut Grid<T0>, arg1: u64, arg2: u64) {
        if (0x2::vec_map::contains<u64, Track>(&arg0.live.unattested, &arg1)) {
            let v0 = 0x2::vec_map::get_mut<u64, Track>(&mut arg0.live.unattested, &arg1);
            if (v0.first_seal_ms == 0) {
                v0.first_seal_ms = arg2;
            };
        };
    }

    public(friend) fun note_sparse<T0>(arg0: &mut Grid<T0>, arg1: u64) {
        let v0 = arg1 / 86400000;
        if (arg0.live.sparse_day != v0) {
            arg0.live.sparse_day = v0;
            arg0.live.sparse_today = 0;
        };
        arg0.live.sparse_today = arg0.live.sparse_today + 1;
        let (_, v2) = liveness<T0>(arg0);
        if (arg0.live.sparse_today > v2 && !arg0.live.sparse_hold) {
            arg0.live.sparse_hold = true;
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 36, 1);
        };
    }

    public(friend) fun note_watch<T0>(arg0: &mut Grid<T0>, arg1: u64) {
        let v0 = arg0.live.last_watch_ms == 0 || arg1 > arg0.live.last_watch_ms + 30000;
        if (v0) {
            arg0.live.resume_ms = arg1;
        };
        arg0.live.last_watch_ms = arg1;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_beat_grid_event(0x2::object::id<Grid<T0>>(arg0), 1, arg1, v0);
    }

    public fun policy<T0>(arg0: &Grid<T0>) : ProofPolicy {
        arg0.policy
    }

    public fun policy_version(arg0: &ProofPolicy) : u64 {
        arg0.version
    }

    public fun post_sheet_root<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: u64, arg3: vector<u8>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg1, 0x2::tx_context::sender(arg7));
        let v0 = 0x2::clock::timestamp_ms(arg6);
        let v1 = if (arg2 % 1000 == 0) {
            if (arg2 <= v0) {
                if (v0 <= arg2 + 1000 + 10000) {
                    if (!0x2::table::contains<u64, SheetRoot>(&arg0.sheet_roots, arg2)) {
                        let v2 = sheet_root<T0>(arg0, arg2);
                        0x1::option::is_none<SheetRoot>(&v2)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13836187172119838721);
        assert!(0x1::vector::length<u8>(&arg3) == 32 && arg4 > 0, 13836468655686549505);
        assert!(pricer_live_at<T0>(arg0, arg2) == 0x1::option::some<u64>(arg5), 13836750134958292993);
        let v3 = SheetRoot{
            root           : arg3,
            n_leaves       : arg4,
            pricer_version : arg5,
            posted_ms      : v0,
        };
        let v4 = RootSlot{
            epoch_ms : arg2,
            sheet    : v3,
        };
        let v5 = root_slot_key(arg2);
        if (0x2::dynamic_field::exists_with_type<RootSlotKey, RootSlot>(&arg0.id, v5)) {
            *0x2::dynamic_field::borrow_mut<RootSlotKey, RootSlot>(&mut arg0.id, v5) = v4;
        } else {
            0x2::dynamic_field::add<RootSlotKey, RootSlot>(&mut arg0.id, v5, v4);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_post_sheet_root_event(0x2::object::id<Grid<T0>>(arg0), arg2, arg3, arg4, arg5);
    }

    public fun pricer_live_at<T0>(arg0: &Grid<T0>, arg1: u64) : 0x1::option::Option<u64> {
        if (arg0.pricer.version > 0 && arg1 >= arg0.pricer.valid_from_ms) {
            return 0x1::option::some<u64>(arg0.pricer.version)
        };
        if (arg0.prev_pricer.version > 0 && arg1 >= arg0.prev_pricer.valid_from_ms) {
            return 0x1::option::some<u64>(arg0.prev_pricer.version)
        };
        0x1::option::none<u64>()
    }

    public fun pricer_version<T0>(arg0: &Grid<T0>) : u64 {
        arg0.pricer.version
    }

    public fun prune_sheet_roots<T0>(arg0: &mut Grid<T0>, arg1: vector<u64>, arg2: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        0x1::vector::reverse<u64>(&mut arg1);
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg1)) {
            let v1 = 0x1::vector::pop_back<u64>(&mut arg1);
            assert!(v1 + 120000 < 0x2::clock::timestamp_ms(arg2), 13837594645787967489);
            if (0x2::table::contains<u64, SheetRoot>(&arg0.sheet_roots, v1)) {
                0x2::table::remove<u64, SheetRoot>(&mut arg0.sheet_roots, v1);
            };
            v0 = v0 + 1;
        };
        0x1::vector::destroy_empty<u64>(arg1);
    }

    public fun registry_id<T0>(arg0: &Grid<T0>) : 0x2::object::ID {
        arg0.registry_id
    }

    public fun resume_ms<T0>(arg0: &Grid<T0>) : u64 {
        arg0.live.resume_ms
    }

    public fun root_hash(arg0: &SheetRoot) : vector<u8> {
        arg0.root
    }

    public fun root_n_leaves(arg0: &SheetRoot) : u64 {
        arg0.n_leaves
    }

    public fun root_post_ms(arg0: &Timing) : u64 {
        arg0.root_post_ms
    }

    public fun root_posted_ms(arg0: &SheetRoot) : u64 {
        arg0.posted_ms
    }

    public fun root_pricer_version(arg0: &SheetRoot) : u64 {
        arg0.pricer_version
    }

    fun root_slot_key(arg0: u64) : RootSlotKey {
        RootSlotKey{slot: arg0 / 1000 % 64}
    }

    public fun seal_grace_ms(arg0: &ProofPolicy) : u64 {
        arg0.seal_grace_ms
    }

    public fun set_ceilings<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: vector<u16>, arg3: vector<u64>, arg4: &0x2::tx_context::TxContext) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg1, 0x2::tx_context::sender(arg4));
        assert!(0x1::vector::length<u16>(&arg2) == 0x1::vector::length<u64>(&arg3), 13838157638691192833);
        let v0 = 0;
        while (v0 < 0x1::vector::length<u16>(&arg2)) {
            let v1 = *0x1::vector::borrow<u16>(&arg2, v0);
            let v2 = *0x1::vector::borrow<u64>(&arg3, v0);
            assert!(v2 <= envelope<T0>(arg0, v1), 13837313230940733441);
            if (0x2::table::contains<u16, u64>(&arg0.ceilings, v1)) {
                *0x2::table::borrow_mut<u16, u64>(&mut arg0.ceilings, v1) = v2;
            } else {
                0x2::table::add<u16, u64>(&mut arg0.ceilings, v1, v2);
            };
            v0 = v0 + 1;
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 34, 0x1::vector::length<u16>(&arg2));
    }

    public fun set_enabled<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: bool) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        arg0.enabled = arg3;
        let v0 = if (arg3) {
            1
        } else {
            0
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 38, v0);
    }

    public fun set_envelope<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: vector<u16>, arg4: vector<u64>) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        assert!(0x1::vector::length<u16>(&arg3) == 0x1::vector::length<u64>(&arg4), 13838156998741065729);
        let (_, v1, _) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::mult_bounds<T0>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u16>(&arg3)) {
            let v4 = *0x1::vector::borrow<u64>(&arg4, v3);
            assert!(v4 <= v1, 13837312599580540929);
            write_envelope<T0>(arg0, *0x1::vector::borrow<u16>(&arg3, v3), v4);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 33, v4);
            v3 = v3 + 1;
        };
    }

    public fun set_grid_caps<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        let v0 = 0x1::vector::empty<u64>();
        let v1 = &mut v0;
        0x1::vector::push_back<u64>(v1, arg3);
        0x1::vector::push_back<u64>(v1, arg4);
        0x1::vector::push_back<u64>(v1, arg5);
        let v2 = &v0;
        let v3 = 0;
        let v4;
        while (v3 < 0x1::vector::length<u64>(v2)) {
            if (!(*0x1::vector::borrow<u64>(v2, v3) <= 10000)) {
                v4 = false;
                /* label 6 */
                assert!(v4, 13839282009589809153);
                let v5 = GridCapsKey{dummy_field: false};
                if (0x2::bag::contains<GridCapsKey>(&arg0.extra_fields, v5)) {
                    0x2::bag::remove<GridCapsKey, GridCapsV1>(&mut arg0.extra_fields, v5);
                };
                let v6 = &v0;
                let v7 = 0;
                let v8;
                while (v7 < 0x1::vector::length<u64>(v6)) {
                    if (*0x1::vector::borrow<u64>(v6, v7) < 10000) {
                        v8 = true;
                        /* label 16 */
                        if (v8 || arg6 > 0) {
                            let v9 = GridCapsV1{
                                bet_scale_bps    : arg3,
                                cell_scale_bps   : arg4,
                                column_scale_bps : arg5,
                                max_payout       : arg6,
                            };
                            0x2::bag::add<GridCapsKey, GridCapsV1>(&mut arg0.extra_fields, v5, v9);
                        };
                        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 39, arg3);
                        let v10 = 0x1::vector::empty<u64>();
                        let v11 = &mut v10;
                        0x1::vector::push_back<u64>(v11, arg3);
                        0x1::vector::push_back<u64>(v11, arg4);
                        0x1::vector::push_back<u64>(v11, arg5);
                        0x1::vector::push_back<u64>(v11, arg6);
                        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<Grid<T0>>(arg0), 39, v10);
                        return
                    };
                    v7 = v7 + 1;
                };
                v8 = false;
                /* goto 16 */
            } else {
                v3 = v3 + 1;
            };
        };
        v4 = true;
        /* goto 6 */
    }

    public fun set_grid_edge_delta<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_schedule_lead(arg4, arg5);
        assert!(arg3 < 1000000, 13839563746559590401);
        let (v0, v1) = edge_deltas<T0>(arg0);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::versions_to_keep(&v2, 0x2::clock::timestamp_ms(arg5));
        let v6 = vector[];
        let v7 = vector[];
        let v8 = v4;
        while (v8 < v5) {
            0x1::vector::push_back<u64>(&mut v7, *0x1::vector::borrow<u64>(&v3, v8));
            0x1::vector::push_back<u64>(&mut v6, *0x1::vector::borrow<u64>(&v2, v8));
            v8 = v8 + 1;
        };
        0x1::vector::push_back<u64>(&mut v7, arg3);
        0x1::vector::push_back<u64>(&mut v6, arg4);
        let v9 = GridEdgeKey{dummy_field: false};
        let v10 = GridEdgeV1{
            delta_ppm     : v7,
            valid_from_ms : v6,
        };
        if (0x2::bag::contains<GridEdgeKey>(&arg0.extra_fields, v9)) {
            *0x2::bag::borrow_mut<GridEdgeKey, GridEdgeV1>(&mut arg0.extra_fields, v9) = v10;
        } else {
            0x2::bag::add<GridEdgeKey, GridEdgeV1>(&mut arg0.extra_fields, v9, v10);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 40, arg3);
        let v11 = 0x1::vector::empty<u64>();
        let v12 = &mut v11;
        0x1::vector::push_back<u64>(v12, arg4);
        0x1::vector::push_back<u64>(v12, arg3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<Grid<T0>>(arg0), 40, v11);
    }

    public fun set_grid_finality_hold<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::MARKET_KEEPER>, arg4: bool, arg5: &0x2::clock::Clock) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_config<T0>(arg1, arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_role<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::MARKET_KEEPER>(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::uid(arg2), 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg2), arg3);
        if (arg0.live.finality_hold && !arg4) {
            arg0.live.resume_ms = 0x2::clock::timestamp_ms(arg5);
        };
        arg0.live.finality_hold = arg4;
        let v0 = if (arg4) {
            1
        } else {
            0
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 35, v0);
    }

    public fun set_grid_liveness<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        let v0 = LivenessKey{dummy_field: false};
        let v1 = LivenessV1{
            attest_lag_ms      : arg3,
            max_sparse_per_day : arg4,
        };
        if (0x2::bag::contains<LivenessKey>(&arg0.extra_fields, v0)) {
            *0x2::bag::borrow_mut<LivenessKey, LivenessV1>(&mut arg0.extra_fields, v0) = v1;
        } else {
            0x2::bag::add<LivenessKey, LivenessV1>(&mut arg0.extra_fields, v0, v1);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 41, arg3);
        let v2 = 0x1::vector::empty<u64>();
        let v3 = &mut v2;
        0x1::vector::push_back<u64>(v3, arg3);
        0x1::vector::push_back<u64>(v3, arg4);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_values_event(0x2::object::id<Grid<T0>>(arg0), 41, v2);
    }

    public fun set_policy<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: u64, arg6: 0x2::object::ID, arg7: u64, arg8: u64, arg9: u64) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        assert!(arg7 >= 120000 && arg7 <= 31536000000, 13835904881099276289);
        let v0 = if (arg9 <= 31536000000) {
            if (arg8 > 0) {
                arg8 < arg9
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13835904885394243585);
        assert!(arg5 <= 65535, 13835904889689210881);
        let v1 = vector[50, 200, 1000];
        assert!(0x1::vector::contains<u64>(&v1, &arg3) && arg0.policy.slot_ms % arg3 == 0, 13835904906869080065);
        assert!(arg4 <= arg0.policy.slot_ms - arg3, 13835904915459014657);
        let v2 = &mut arg0.policy;
        v2.version = v2.version + 1;
        v2.channel_ms = arg3;
        v2.confirm_ms = arg4;
        v2.min_publishers = arg5;
        v2.lazer_state_id = arg6;
        v2.finality_ms = arg7;
        v2.seal_grace_ms = arg8;
        v2.max_hold_ms = arg9;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 31, arg0.policy.version);
    }

    public fun set_step<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: u128, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg1, 0x2::tx_context::sender(arg4));
        assert!(arg2 > 0, 13835624067547463681);
        let v0 = Geometry{
            step_wad : arg2,
            version  : arg0.geometry.version + 1,
        };
        arg0.geometry = v0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_step_event(0x2::object::id<Grid<T0>>(arg0), arg2, arg0.geometry.step_wad, arg0.geometry.version, 0x2::clock::timestamp_ms(arg3));
    }

    public fun set_timing<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: Timing) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg1, arg2);
        let v0 = &arg3;
        assert!(v0.fill_window_ms > 0 && v0.delay_ms + v0.fill_window_ms <= v0.accept_window_ms, 13837875339080695809);
        assert!(v0.lead_ms >= v0.inclusion_margin_ms && v0.horizon_ms <= 31536000000, 13837875343375663105);
        assert!(((v0.delay_ms + v0.fill_window_ms) as u128) + (v0.lead_ms as u128) <= (v0.horizon_ms as u128), 13837875351965597697);
        let v1 = if (v0.min_stake > 0) {
            if (v0.min_stake <= v0.max_stake) {
                if (v0.max_stake <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::stake_limit<T0>(arg1)) {
                    v0.root_post_ms <= 10000
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13837875356260564993);
        assert!(v0.accept_window_ms + v0.root_post_ms <= 60000, 13837875360555532289);
        assert!(1000 + v0.accept_window_ms + v0.root_post_ms < 64 * 1000, 13837875373440434177);
        assert!(v0.max_tick_age_ms + v0.accept_window_ms <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::min_schedule_lead_ms(), 13837875390620303361);
        arg0.timing = arg3;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_set_param_event(0x2::object::id<Grid<T0>>(arg0), 32, arg3.delay_ms);
    }

    public fun sheet_root<T0>(arg0: &Grid<T0>, arg1: u64) : 0x1::option::Option<SheetRoot> {
        let v0 = root_slot_key(arg1);
        if (0x2::dynamic_field::exists_with_type<RootSlotKey, RootSlot>(&arg0.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow<RootSlotKey, RootSlot>(&arg0.id, v0);
            if (v1.epoch_ms == arg1 && 0x1::vector::length<u8>(&v1.sheet.root) == 32) {
                return 0x1::option::some<SheetRoot>(v1.sheet)
            };
        };
        if (0x2::table::contains<u64, SheetRoot>(&arg0.sheet_roots, arg1)) {
            0x1::option::some<SheetRoot>(*0x2::table::borrow<u64, SheetRoot>(&arg0.sheet_roots, arg1))
        } else {
            0x1::option::none<SheetRoot>()
        }
    }

    public fun slot_ms(arg0: &ProofPolicy) : u64 {
        arg0.slot_ms
    }

    public fun sparse_hold<T0>(arg0: &Grid<T0>) : bool {
        arg0.live.sparse_hold
    }

    public fun step_wad(arg0: &Geometry) : u128 {
        arg0.step_wad
    }

    public(friend) fun take_void<T0>(arg0: &mut Grid<T0>, arg1: u64, arg2: u64, arg3: u64) : bool {
        let v0 = arg3 / 86400000;
        if (arg0.voids.day != v0) {
            let v1 = Voids{
                day    : v0,
                count  : 0,
                payout : 0,
            };
            arg0.voids = v1;
        };
        if (arg0.voids.count >= 3 || arg0.voids.payout + arg1 > arg2) {
            return false
        };
        arg0.voids.count = arg0.voids.count + 1;
        arg0.voids.payout = arg0.voids.payout + arg1;
        true
    }

    public fun timing<T0>(arg0: &Grid<T0>) : Timing {
        arg0.timing
    }

    public(friend) fun track_book<T0>(arg0: &mut Grid<T0>, arg1: u64, arg2: u64) {
        if (!0x2::vec_map::contains<u64, Track>(&arg0.live.unattested, &arg1)) {
            let v0 = Track{
                seal_deadline_ms : arg2,
                first_seal_ms    : 0,
            };
            0x2::vec_map::insert<u64, Track>(&mut arg0.live.unattested, arg1, v0);
        };
    }

    public fun tracking_full<T0>(arg0: &Grid<T0>, arg1: u64) : bool {
        tracking_full_at<T0>(arg0, arg1, 1024)
    }

    fun tracking_full_at<T0>(arg0: &Grid<T0>, arg1: u64, arg2: u64) : bool {
        !0x2::vec_map::contains<u64, Track>(&arg0.live.unattested, &arg1) && 0x2::vec_map::length<u64, Track>(&arg0.live.unattested) >= arg2
    }

    public(friend) fun uid_mut_pkg<T0>(arg0: &mut Grid<T0>) : &mut 0x2::object::UID {
        &mut arg0.id
    }

    public fun unattested_count<T0>(arg0: &Grid<T0>) : u64 {
        0x2::vec_map::length<u64, Track>(&arg0.live.unattested)
    }

    public(friend) fun untrack_book<T0>(arg0: &mut Grid<T0>, arg1: u64) {
        if (0x2::vec_map::contains<u64, Track>(&arg0.live.unattested, &arg1)) {
            let (_, _) = 0x2::vec_map::remove<u64, Track>(&mut arg0.live.unattested, &arg1);
        };
    }

    public fun watcher_beat<T0>(arg0: &mut Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        assert_registry<T0>(arg0, arg1);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_watcher<T0>(arg1, 0x2::tx_context::sender(arg3));
        note_watch<T0>(arg0, 0x2::clock::timestamp_ms(arg2));
    }

    fun write_envelope<T0>(arg0: &mut Grid<T0>, arg1: u16, arg2: u64) {
        if (arg1 == 65535) {
            arg0.envelope_default = arg2;
        } else if (0x2::table::contains<u16, u64>(&arg0.envelope, arg1)) {
            *0x2::table::borrow_mut<u16, u64>(&mut arg0.envelope, arg1) = arg2;
        } else {
            0x2::table::add<u16, u64>(&mut arg0.envelope, arg1, arg2);
        };
    }

    // decompiled from Move bytecode v7
}

