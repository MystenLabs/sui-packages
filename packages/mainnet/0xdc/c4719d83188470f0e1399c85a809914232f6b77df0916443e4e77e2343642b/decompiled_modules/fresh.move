module 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::fresh {
    struct FreshLimitsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FreshLimitsV1 has copy, drop, store {
        max_age_ms: u64,
        max_note_age_ms: u64,
        short_gap_ms: u64,
        long_gap_ms: u64,
        short_margin_bps: u64,
        long_margin_bps: u64,
    }

    struct FreshCheck {
        exchange_id: 0x2::object::ID,
        epoch: u64,
        limits: FreshLimitsV1,
        seen: 0x2::vec_set::VecSet<0x2::object::ID>,
        extra: u128,
    }

    struct CushionHold {
        exchange_id: 0x2::object::ID,
        extra: u128,
    }

    public fun fresh_limits<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : (u64, u64, u64, u64, u64, u64) {
        let v0 = limits_of<T0>(arg0);
        (v0.max_age_ms, v0.max_note_age_ms, v0.short_gap_ms, v0.long_gap_ms, v0.short_margin_bps, v0.long_margin_bps)
    }

    fun assert_cushion<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: u128) {
        assert!((0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::free_cash<T0>(arg0) as u128) >= arg1, 13865739652378525715);
    }

    public fun begin_fresh_check<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config) : FreshCheck {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::assert_live<T0>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_version<T0>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_unpaused(arg1, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_lp());
        FreshCheck{
            exchange_id : 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg0),
            epoch       : 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve_epoch<T0>(arg0),
            limits      : limits_of<T0>(arg0),
            seen        : 0x2::vec_set::empty<0x2::object::ID>(),
            extra       : 0,
        }
    }

    fun closed_cushion<T0>(arg0: &FreshLimitsV1, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::Market<T0>, arg2: u64) : u128 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::closed_seen_ts_ms<T0>(arg1);
        let v1 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::last_oracle_ts_ms<T0>(arg1);
        assert!(v0 > 0, 13864613825485602827);
        assert!(v0 >= v1, 13864895309052379149);
        assert!(v0 + arg0.max_note_age_ms >= arg2, 13865176788324188175);
        let v2 = v0 - v1;
        assert!(v2 <= arg0.long_gap_ms, 13865458271890964497);
        let v3 = if (v2 <= arg0.short_gap_ms) {
            arg0.short_margin_bps
        } else {
            arg0.long_margin_bps
        };
        (((0x1::u64::max(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::long_oi<T0>(arg1), 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::short_oi<T0>(arg1)) as u128) + (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::snap_upnl<T0>(arg1) as u128)) * (v3 as u128) + 9999) / 10000
    }

    public fun extra(arg0: &FreshCheck) : u128 {
        arg0.extra
    }

    public fun finish_fresh_check<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: FreshCheck) : (0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, CushionHold) {
        let FreshCheck {
            exchange_id : v0,
            epoch       : v1,
            limits      : _,
            seen        : v3,
            extra       : v4,
        } = arg1;
        assert!(v0 == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg0), 13863206270212767745);
        assert!(v1 == 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::reserve_epoch<T0>(arg0), 13863487749484576771);
        let v5 = 0x1::vector::empty<0x2::object::ID>();
        let v6 = 0x2::vec_set::into_keys<0x2::object::ID>(v3);
        0x1::vector::reverse<0x2::object::ID>(&mut v6);
        let v7 = 0;
        while (v7 < 0x1::vector::length<0x2::object::ID>(&v6)) {
            let v8 = 0x1::vector::pop_back<0x2::object::ID>(&mut v6);
            if (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::in_oi_set<T0>(arg0, v8)) {
                0x1::vector::push_back<0x2::object::ID>(&mut v5, v8);
            };
            v7 = v7 + 1;
        };
        0x1::vector::destroy_empty<0x2::object::ID>(v6);
        assert!(0x1::vector::length<0x2::object::ID>(&v5) == 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::oi_markets<T0>(arg0), 13863769237346320389);
        assert_cushion<T0>(arg0, v4);
        let v9 = CushionHold{
            exchange_id : v0,
            extra       : v4,
        };
        (0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::new_finished_check(v0, v1, v5), v9)
    }

    public fun held(arg0: &CushionHold) : u128 {
        arg0.extra
    }

    fun limits_of<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : FreshLimitsV1 {
        let v0 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg0);
        let v1 = FreshLimitsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<FreshLimitsKey>(v0, v1)) {
            let v2 = FreshLimitsKey{dummy_field: false};
            return *0x2::dynamic_field::borrow<FreshLimitsKey, FreshLimitsV1>(v0, v2)
        };
        FreshLimitsV1{
            max_age_ms       : 10000,
            max_note_age_ms  : 60000,
            short_gap_ms     : 4500000,
            long_gap_ms      : 288000000,
            short_margin_bps : 500,
            long_margin_bps  : 1000,
        }
    }

    public fun note_fresh<T0>(arg0: &mut FreshCheck, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::Market<T0>, arg3: &0x2::clock::Clock) {
        assert!(arg0.exchange_id == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg1), 13863206158543618049);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::assert_version<T0>(arg2);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::assert_exchange<T0>(arg2, arg0.exchange_id);
        let v0 = 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::Market<T0>>(arg2);
        if (!0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::in_oi_set<T0>(arg1, v0)) {
            return
        };
        assert!(!0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::oracle_killed<T0>(arg2), 13864050604948979719);
        assert!(!0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::session_pending<T0>(arg2), 13864332084220788745);
        if (0x2::vec_set::contains<0x2::object::ID>(&arg0.seen, &v0)) {
            return
        };
        let v1 = 0x2::clock::timestamp_ms(arg3);
        let v2 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::last_oracle_ts_ms<T0>(arg2);
        let v3 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::oracle<T0>(arg2);
        assert!(v2 <= v1 + 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::max_future_ms(&v3), 13866302430533517335);
        let v4 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::market::closed_seen_ts_ms<T0>(arg2);
        if (v4 > 0 && v4 >= v2 || v2 + arg0.limits.max_age_ms < v1) {
            arg0.extra = arg0.extra + closed_cushion<T0>(&arg0.limits, arg2, v1);
        };
        0x2::vec_set::insert<0x2::object::ID>(&mut arg0.seen, v0);
    }

    public fun noted(arg0: &FreshCheck) : u64 {
        0x2::vec_set::length<0x2::object::ID>(&arg0.seen)
    }

    public fun release_cushion<T0>(arg0: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: CushionHold, arg2: 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck) {
        let CushionHold {
            exchange_id : v0,
            extra       : v1,
        } = arg1;
        assert!(v0 == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg0), 13863206347522179073);
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::assert_check<T0>(arg0, &arg2);
        assert_cushion<T0>(arg0, v1);
    }

    public fun set_fresh_limits<T0>(arg0: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64) {
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::assert_live<T0>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::assert_version(arg1);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::assert_version<T0>(arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::assert_admin(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config>(arg1), arg2);
        assert!(arg3 >= 10000 && arg3 <= 30000, 13866021307743993877);
        assert!(arg4 >= arg3 && arg4 <= 600000, 13866021316333928469);
        assert!(arg5 >= 60000 && arg5 <= 14400000, 13866021320628895765);
        assert!(arg6 >= arg5 && arg6 <= 345600000, 13866021324923863061);
        assert!(arg7 >= 100 && arg7 <= arg8, 13866021329218830357);
        assert!(arg8 <= 10000, 13866021333513797653);
        let v0 = FreshLimitsV1{
            max_age_ms       : arg3,
            max_note_age_ms  : arg4,
            short_gap_ms     : arg5,
            long_gap_ms      : arg6,
            short_margin_bps : arg7,
            long_margin_bps  : arg8,
        };
        let v1 = 0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::hub::uid_mut<T0>(arg0);
        let v2 = FreshLimitsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<FreshLimitsKey>(v1, v2)) {
            let v3 = FreshLimitsKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<FreshLimitsKey, FreshLimitsV1>(v1, v3) = v0;
        } else {
            let v4 = FreshLimitsKey{dummy_field: false};
            0x2::dynamic_field::add<FreshLimitsKey, FreshLimitsV1>(v1, v4, v0);
        };
        0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::events::fresh_limits(0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg0), arg3, arg4, arg5, arg6, arg7, arg8);
    }

    // decompiled from Move bytecode v7
}

