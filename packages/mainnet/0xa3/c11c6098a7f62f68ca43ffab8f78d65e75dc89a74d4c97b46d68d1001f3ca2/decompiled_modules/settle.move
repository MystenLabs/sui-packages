module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::settle {
    fun settle_mint_net<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::Bound, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: 0x2::object::ID, arg5: address, arg6: u64, arg7: u64, arg8: u64, arg9: u64) {
        let (v0, v1, v2, v3) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::settle_mint_net(arg1, arg4, arg6, arg7, arg8);
        if (!v0) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::accrue_mint<T0>(arg0, arg3, arg2, arg5, arg9);
            return
        };
        if (!v1) {
            return
        };
        let v4 = if (v2 > v3) {
            v2 - v3
        } else {
            0
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::accrue_mint<T0>(arg0, arg3, arg2, arg5, v4);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_mint_net_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg1), arg4, arg5, v2, v3, v4);
    }

    fun bind<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::Bound {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::assert_grid(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1));
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::registry_id(arg2) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0), 13835060881370644481);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::bind<T0>(arg0, arg3, arg4)
    }

    fun assert_coverage<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Seal, arg3: u64) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg1);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::expected_ticks(&v0);
        let v2 = if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sparse(arg2)) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(v1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_n_updates(arg2))
        } else {
            v1
        };
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::coverage_ok<T0>(arg0, v1, v2, arg3), 13838157423942828033);
    }

    fun assert_in_window(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::channel_ms(arg0) == arg1) {
            if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::publishers(arg0) >= arg2) {
                if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(arg0) >= arg3) {
                    0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(arg0) < arg4
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13835342450836766721);
    }

    fun assert_keeper_or_watcher<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg1);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::is_keeper<T0>(arg0, v0) || 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::is_watcher<T0>(arg0, v0), 13840127388003008513);
    }

    public fun attest_slot<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: u64, arg4: vector<u8>, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::assert_grid(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1));
        let v0 = 0x2::tx_context::sender(arg7);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836466851800285185);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_attested(arg2), 13837311281025581057);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2), 13838718660204429313);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::is_watcher<T0>(arg0, v0);
        assert!(v0 != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sealer(&v1), 13837592777477193729);
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_by_watcher(&v1)) {
            assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::is_keeper<T0>(arg0, v0), 13837592786067128321);
        } else {
            assert!(v2, 13837592794657062913);
        };
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_n_updates(&v1) == arg3 && 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_archive_root(&v1) == arg4, 13837874278223773697);
        assert_coverage<T0>(arg0, arg2, &v1, arg5);
        let v3 = 0x2::clock::timestamp_ms(arg6);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_attested(arg2, v3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
        if (v2) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::note_watch<T0>(arg1, v3);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_attest_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), v0, arg5, false);
    }

    public fun close_slot<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x2::clock::Clock) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(&arg2);
        assert!(0x2::clock::timestamp_ms(arg3) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(&arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_hold_ms(&v0) + 120000, 13841253159061094401);
        do_close<T0>(arg0, arg1, arg2, arg3);
    }

    public fun close_slot_keeper<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        assert_keeper_or_watcher<T0>(arg0, arg4);
        do_close<T0>(arg0, arg1, arg2, arg3);
    }

    fun do_close<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x2::clock::Clock) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::assert_grid(&arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1));
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_bets(&arg2) == 0, 13839845852896690177);
        if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(&arg2)) {
            assert!(0x2::clock::timestamp_ms(arg3) >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(&arg2), 13839845861486624769);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_final(&mut arg2);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(&arg2));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_close_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(&arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(&arg2));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::destroy(arg2);
    }

    fun do_expire<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        assert!(finality_reached<T0>(arg0, arg1, arg2, 0x2::clock::timestamp_ms(arg6)), 13839000654872248321);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        let v2 = 0;
        while (v2 < arg5) {
            let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::pop_any_bet(arg2);
            if (0x1::option::is_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(&v3)) {
                0x1::option::destroy_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v3);
                break
            };
            let v4 = 0x1::option::destroy_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v3);
            if (proven_win(arg2, &v1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::bet_band(&v4))) {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::won(), 0, arg6);
            } else if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sparse(&v1)) {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::refunded(), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::sparse(), arg6);
            } else {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::lost(), 0, arg6);
            };
            v2 = v2 + 1;
        };
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_bets(arg2) == 0 && 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state(arg2) != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state_final()) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_final(arg2);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_expire_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
        };
    }

    fun do_pay_touched<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836466757311004673);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        pay_range<T0>(&v0, arg0, arg2, arg3, arg4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_lo(&v1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_hi(&v1), 1, arg5, arg6);
        untrack_if_empty<T0>(arg1, arg2);
    }

    fun do_refund_unsealed<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state(arg2) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state_recovered();
        let v2 = if (v1) {
            true
        } else if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_attested(arg2)) {
            if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2)) {
                let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
                0x2::clock::timestamp_ms(arg6) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_hold_ms(&v3)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v2, 13839282426201767937);
        if (!v1) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_recovered(arg2);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_recover_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
        };
        let v4 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        let v5 = 0;
        while (v5 < arg5) {
            let v6 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::pop_any_bet(arg2);
            if (0x1::option::is_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(&v6)) {
                0x1::option::destroy_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v6);
                break
            };
            let v7 = 0x1::option::destroy_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v6);
            if (proven_win(arg2, &v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::bet_band(&v7))) {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v7, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::won(), 0, arg6);
            } else {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v7, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::refunded(), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::unsealed(), arg6);
            };
            v5 = v5 + 1;
        };
    }

    fun do_seal<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: vector<vector<u8>>, arg7: u64, arg8: vector<u8>, arg9: u64, arg10: bool, arg11: address, arg12: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        let v1 = 0x2::clock::timestamp_ms(arg12);
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2);
        assert!(v1 >= v2, 13835903416515428353);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836184895787171841);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2), 13838718174873124865);
        let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        assert!(v1 <= v2 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_hold_ms(&v3), 13837029329307435009);
        let v4 = verify_all(arg2, arg5, arg6, arg12);
        let (v5, v6, v7, v8, v9, v10) = range_of(arg2, &v4);
        let v11 = is_sparse(arg2, arg7);
        let v12 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_bets(arg2) > 0;
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_seal(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::new_seal(v5, v6, v7, v8, v9, v10, arg7, arg8, v1, arg10, arg11, v11, 1));
        let (v13, v14) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_dir_payout(arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::move_to_fin<T0>(arg0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_net(arg2), v13, v14);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_in_fin(arg2);
        if (v11) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::note_sparse<T0>(arg1, v1);
        };
        let v15 = v12 && v1 > v2 + 30000;
        if (v15) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::note_late_seal<T0>(arg1, v1);
        };
        if (v12) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::note_sealed<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), v1);
        } else {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_seal_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), v5, v6, v9, v10, arg7, arg8, v11, arg10, false, v15);
        pay_range<T0>(&v0, arg0, arg2, arg3, arg4, v8, v7, 1, arg9, arg12);
        untrack_if_empty<T0>(arg1, arg2);
    }

    fun do_touch<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: u64, arg7: vector<vector<u8>>, arg8: u64, arg9: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        assert!(0x2::clock::timestamp_ms(arg9) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), 13840969755644002305);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state(arg2) != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state_final() && 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state(arg2) != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state_recovered(), 13838717960124760065);
        let v1 = verify_all(arg2, arg5, arg7, arg9);
        let (_, _, v4, v5, _, _) = range_of(arg2, &v1);
        let (v8, v9) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::band_bounds(arg2, arg6);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::range_touches(v5, v4, v8, v9), 13835621752560091137);
        pay_band<T0>(&v0, arg0, arg2, arg3, arg4, arg6, 0, arg8, arg9);
        untrack_if_empty<T0>(arg1, arg2);
    }

    public fun expire_slot<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg6);
        assert!(finality_reached<T0>(arg0, arg1, arg2, v0), 13839000564677935105);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        assert!(v0 >= finality_start<T0>(arg0, arg1, arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::finality_ms(&v1) + 120000, 13841252368787111937);
        do_expire<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun expire_slot_keeper<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_keeper_or_watcher<T0>(arg0, arg7);
        do_expire<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun extend_seal<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: vector<vector<u8>>, arg7: u64, arg8: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836467122383224833);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state(arg2) != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state_final() && 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state(arg2) != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::state_recovered(), 13838718926492401665);
        let v1 = verify_all(arg2, arg5, arg6, arg8);
        let (v2, v3, v4, v5, v6, v7) = range_of(arg2, &v1);
        let v8 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        let v9 = if (v4 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_hi(&v8)) {
            true
        } else if (v5 < 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_lo(&v8)) {
            true
        } else if (v2 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi(&v8)) {
            true
        } else {
            v3 < 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo(&v8)
        };
        assert!(v9, 13838437472990461953);
        let (v10, v11) = if (v2 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi(&v8)) {
            (v2, v6)
        } else {
            (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi_ts(&v8))
        };
        let (v12, v13) = if (v3 < 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo(&v8)) {
            (v3, v7)
        } else {
            (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo_ts(&v8))
        };
        let v14 = math_max_u128(v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_hi(&v8));
        let v15 = math_min_u128(v5, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_lo(&v8));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_seal(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::new_seal(v10, v12, v14, v15, v11, v13, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_n_updates(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_archive_root(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_ms(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_by_watcher(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sealer(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sparse(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_count(&v8)));
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_attested(arg2)) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_attested(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::attest_ms(arg2));
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_disputed(arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::pause_accepts_for_dispute<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_dispute_seal_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi(&v8), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo(&v8), v10, v12);
        pay_range<T0>(&v0, arg0, arg2, arg3, arg4, v15, v14, 2, arg7, arg8);
        untrack_if_empty<T0>(arg1, arg2);
    }

    public fun finality_reached<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: u64) : bool {
        if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_attested(arg2) || 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2)) {
            return false
        };
        let v0 = if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::finality_hold<T0>(arg0)) {
            true
        } else if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::grid_finality_hold<T0>(arg1)) {
            true
        } else {
            !0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::is_live<T0>(arg1, arg3)
        };
        if (v0) {
            return false
        };
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        arg3 >= finality_start<T0>(arg0, arg1, arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::finality_ms(&v1)
    }

    fun finality_start<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook) : u64 {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::attest_ms(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::resume_ms<T0>(arg1)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::resume_ms<T0>(arg0))
    }

    public fun flag_held<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x2::clock::Clock) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::assert_grid(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1));
        let v0 = if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2)) {
            if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::held_emitted(arg2)) {
                if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_bets(arg2) > 0) {
                    let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
                    0x2::clock::timestamp_ms(arg3) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::seal_grace_ms(&v1)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 13840690157567934465);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_held_emitted(arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_hold_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
    }

    public fun guardian_attest<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PAUSE_GUARDIAN>, arg5: u64, arg6: vector<u8>, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::assert_grid(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_guardian<T0>(arg0, arg3, arg4);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836466997829173249);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_attested(arg2), 13837311427054469121);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2), 13838718806233317377);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_by_watcher(&v0), 13837592914916147201);
        assert!(0x2::tx_context::sender(arg10) != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sealer(&v0), 13837592923506081793);
        let v1 = if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_n_updates(&v0) == arg5) {
            if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_archive_root(&v0) == arg6) {
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_count(&v0) == arg7
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13837874411367759873);
        assert_coverage<T0>(arg0, arg2, &v0, arg8);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_attested(arg2, 0x2::clock::timestamp_ms(arg9));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_attest_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), 0x2::tx_context::sender(arg10), arg8, true);
    }

    fun is_sparse(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg1: u64) : bool {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg0);
        (arg1 as u128) * 10000 < (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::expected_ticks(&v0) as u128) * (5000 as u128)
    }

    fun math_max_u128(arg0: u128, arg1: u128) : u128 {
        if (arg0 > arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun math_min_u128(arg0: u128, arg1: u128) : u128 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun mint_weight_ppm(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = (arg2 as u128);
        let v1 = (arg0 as u128) * (1000000 - v0);
        let v2 = (arg1 as u128) * 1000000;
        if (v2 <= v1) {
            return 1000000
        };
        let v3 = 15 * v0 * v2 / (v2 - v1);
        if (v3 > 1000000) {
            1000000
        } else {
            (v3 as u64)
        }
    }

    fun pay_band<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::Bound, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: u8, arg7: u64, arg8: &0x2::clock::Clock) : u64 {
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::mark_touched(arg2, arg5)) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_touch_cell_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::grid_id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), arg5, arg6);
        };
        let v0 = 0;
        while (v0 < arg7) {
            let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::pop_cell_bet(arg2, arg5);
            if (0x1::option::is_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(&v1)) {
                0x1::option::destroy_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v1);
                break
            };
            settle_bet<T0>(arg0, arg1, arg2, arg3, arg4, 0x1::option::destroy_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::won(), 0, arg8);
            v0 = v0 + 1;
        };
        v0
    }

    fun pay_range<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::Bound, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u128, arg6: u128, arg7: u8, arg8: u64, arg9: &0x2::clock::Clock) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::touched_bands(arg2, arg5, arg6);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&v0) && arg8 > 0) {
            let v2 = pay_band<T0>(arg0, arg1, arg2, arg3, arg4, *0x1::vector::borrow<u64>(&v0, v1), arg7, arg8, arg9);
            arg8 = arg8 - v2;
            v1 = v1 + 1;
        };
    }

    public fun pay_touched<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836466671411658753);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        assert!(0x2::clock::timestamp_ms(arg6) >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_ms(&v0) + 120000, 13841251750311821313);
        do_pay_touched<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun pay_touched_keeper<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_keeper_or_watcher<T0>(arg0, arg7);
        do_pay_touched<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun proven_win(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Seal, arg2: u64) : bool {
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::cell_touched(arg0, arg2)) {
            return true
        };
        if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg0)) {
            return false
        };
        let (v0, v1) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::band_bounds(arg0, arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::range_touches(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_lo(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_hi(arg1), v0, v1)
    }

    fun range_of(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg1: &vector<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>) : (u128, u128, u128, u128, u64, u64) {
        let v0 = 0x1::vector::length<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, 0));
        let v2 = v1;
        let v3 = v1;
        let v4 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, 0));
        let v5 = v4;
        let v6 = v4;
        let v7 = 1;
        while (v7 < v0) {
            let v8 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, v7));
            if (v8 > v1) {
                v2 = v8;
                v5 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, v7));
            };
            if (v8 < v1) {
                v3 = v8;
                v6 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, v7));
            };
            v7 = v7 + 1;
        };
        let v9 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg0);
        let v10 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::confirm_ms(&v9);
        if (v10 == 0) {
            return (v2, v3, v2, v3, v5, v6)
        };
        let v11 = 0;
        let v12 = v11;
        let v13 = 340282366920938463463374607431768211455;
        let v14 = v13;
        let v15 = 0;
        while (v15 < v0) {
            let v16 = v15 + 1;
            while (v16 < v0) {
                let v17 = 0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, v15);
                let v18 = 0x1::vector::borrow<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(arg1, v16);
                let v19 = if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(v17) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(v18)) {
                    0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(v17) - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(v18)
                } else {
                    0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(v18) - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(v17)
                };
                if (v19 >= v10) {
                    let v20 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(v17);
                    let v21 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(v18);
                    let v22 = if (v20 < v21) {
                        v20
                    } else {
                        v21
                    };
                    let v23 = if (v20 > v21) {
                        v20
                    } else {
                        v21
                    };
                    if (v22 > v11) {
                        v12 = v22;
                    };
                    if (v23 < v13) {
                        v14 = v23;
                    };
                };
                v16 = v16 + 1;
            };
            v15 = v15 + 1;
        };
        if (v12 == 0) {
            v14 = 340282366920938463463374607431768211455;
        };
        (v2, v3, v12, v14, v5, v6)
    }

    public fun refund_unsealed<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        assert!(0x2::clock::timestamp_ms(arg6) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_hold_ms(&v0) + 120000, 13841252647959986177);
        do_refund_unsealed<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun refund_unsealed_keeper<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_keeper_or_watcher<T0>(arg0, arg7);
        do_refund_unsealed<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    public fun refund_void<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: u64, arg6: &0x2::clock::Clock) {
        let v0 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_void(arg2), 13838719703881482241);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        let v2 = 0;
        while (v2 < arg5) {
            let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::pop_any_bet(arg2);
            if (0x1::option::is_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(&v3)) {
                0x1::option::destroy_none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v3);
                break
            };
            let v4 = 0x1::option::destroy_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet>(v3);
            if (proven_win(arg2, &v1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::bet_band(&v4))) {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::won(), 0, arg6);
            } else {
                settle_bet<T0>(&v0, arg0, arg2, arg3, arg4, v4, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::refunded(), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::voided(), arg6);
            };
            v2 = v2 + 1;
        };
    }

    public fun reseal<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: vector<vector<u8>>, arg7: u64, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg11);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::is_watcher<T0>(arg0, v0);
        assert!(v1 || 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::is_keeper<T0>(arg0, v0), 13840125695785893889);
        let v2 = bind<T0>(arg0, arg1, arg2, arg4, arg3);
        let v3 = 0x2::clock::timestamp_ms(arg10);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_sealed(arg2), 13836466533972705281);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_attested(arg2), 13837310963198001153);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2), 13838718342376849409);
        let v4 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        assert!(v3 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_hold_ms(&v4), 13837029496811159553);
        let v5 = verify_all(arg2, arg5, arg6, arg10);
        let (v6, v7, v8, v9, v10, v11) = range_of(arg2, &v5);
        let v12 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal(arg2);
        let (v13, v14) = if (v6 >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi(&v12)) {
            (v6, v10)
        } else {
            (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi(&v12), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_hi_ts(&v12))
        };
        let (v15, v16) = if (v7 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo(&v12)) {
            (v7, v11)
        } else {
            (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo(&v12), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_lo_ts(&v12))
        };
        let v17 = math_max_u128(v8, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_hi(&v12));
        let v18 = math_min_u128(v9, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_touch_lo(&v12));
        let v19 = is_sparse(arg2, arg7);
        if (v19 && !0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_sparse(&v12)) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::note_sparse<T0>(arg1, v3);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_seal(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::new_seal(v13, v15, v17, v18, v14, v16, arg7, arg8, v3, v1, v0, v19, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::seal_count(&v12) + 1));
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_bets(arg2) > 0) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::note_sealed<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), v3);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_seal_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), v13, v15, v14, v16, arg7, arg8, v19, v1, true, false);
        pay_range<T0>(&v2, arg0, arg2, arg3, arg4, v18, v17, 1, arg9, arg10);
        untrack_if_empty<T0>(arg1, arg2);
    }

    public fun seal_slot<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: vector<vector<u8>>, arg7: u64, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg0, 0x2::tx_context::sender(arg11));
        do_seal<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, false, 0x2::tx_context::sender(arg11), arg10);
    }

    fun settle_bet<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::Bound, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::Bet, arg6: u8, arg7: u8, arg8: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg8);
        let (v1, v2, v3, v4, v5, v6, v7, v8, v9, v10) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::destroy_bet(arg5);
        let (v11, v12) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::take_unfunded(arg2, v1);
        let v13 = 0xfbca715d01aa8698251ea1fd8452cb5a8a4d919f1733dc705acd57b53331193c::holder_book::owner_of(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::uid<T0>(arg3), v2, v3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::release<T0>(arg1, v2, v5, v8, v9, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::in_fin(arg2));
        if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::refunded()) {
            if (v12 > 0) {
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::release_unfunded<T0>(arg0, arg4, arg3, v11);
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::note_resolved<T0>(arg1, v2, v12, 0, false, v0);
            };
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::settle_refund<T0>(arg0, arg4, arg3, v2, v6, v9 - v12, v10);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_settle_bet_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::grid_id(arg2), v1, v2, v13, arg6, v6, v6, 0, 0, arg7);
            settle_mint_net<T0>(arg0, arg2, arg3, arg4, v2, v13, v1, 0, 0, 0);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::release_rows(arg2, v4, v2, v8);
            return
        };
        let v14 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::edge_paid(v6, v7);
        let v15 = arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::won();
        if (v15) {
            let (_, v17) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::settle_win_queued<T0>(arg0, arg4, arg3, v2, v13, v6, v9 - v12, v11, arg8);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::book_loss<T0>(arg1, v9, v0);
            if (v12 > 0) {
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::note_resolved<T0>(arg1, v2, v12, v17, true, v0);
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_split_win_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg1), v1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::grid_id(arg2), v2, v13, v11, v8, v8 - v17, v17);
            };
        } else {
            if (v12 > 0) {
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::release_unfunded<T0>(arg0, arg4, arg3, v11);
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::note_resolved<T0>(arg1, v2, v12, 0, false, v0);
            };
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::settle_loss<T0>(arg0, arg4, arg3, v6, v9 - v12, v10, arg8);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::book_gain<T0>(arg1, v6, v0);
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::accrue_gas<T0>(arg1, v14, v0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::book_loss<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::stage_referral<T0>(arg0, arg4, arg3, v13, v14), v0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::accrue_xp<T0>(arg0, arg4, arg3, v13, v14);
        let (v18, v19) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::outflow_params<T0>(arg3, arg4, v0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::accrue_route<T0>(arg1, v18, v19, v0);
        let v20 = if (v15) {
            v8
        } else {
            0
        };
        let v21 = if (v15) {
            v9
        } else {
            0
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_settle_bet_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::grid_id(arg2), v1, v2, v13, arg6, v6, v20, v21, v14, 0);
        let v22 = mint_weight_ppm(v6, v8, v7);
        let v23 = if (v15) {
            0
        } else {
            v14
        };
        settle_mint_net<T0>(arg0, arg2, arg3, arg4, v2, v13, v1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::mul_div(v6, v22, 1000000), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::mul_div(v20, v22, 1000000), v23);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::release_rows(arg2, v4, v2, v8);
    }

    public fun settle_touch<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: u64, arg7: vector<vector<u8>>, arg8: u64, arg9: &0x2::clock::Clock) {
        let v0 = if (0x2::clock::timestamp_ms(arg9) < 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 120000) {
            0
        } else {
            arg8
        };
        do_touch<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, v0, arg9);
    }

    public fun settle_touch_keeper<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: u64, arg7: vector<vector<u8>>, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        assert_keeper_or_watcher<T0>(arg0, arg10);
        do_touch<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    fun untrack_if_empty<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook) {
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_bets(arg1) == 0) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg1));
        };
    }

    fun verify_all(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg1: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg2: vector<vector<u8>>, arg3: &0x2::clock::Clock) : vector<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame> {
        assert!(!0x1::vector::is_empty<vector<u8>>(&arg2), 13840408935994228737);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg0);
        assert!(0x2::object::id<0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State>(arg1) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::lazer_state_id(&v0), 13835342403592126465);
        let v1 = 0x1::vector::empty<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>();
        0x1::vector::reverse<vector<u8>>(&mut arg2);
        let v2 = 0;
        while (v2 < 0x1::vector::length<vector<u8>>(&arg2)) {
            let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::verify(arg1, 0x1::vector::pop_back<vector<u8>>(&mut arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::feed_id(&v0), arg3);
            assert_in_window(&v3, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::channel_ms(&v0), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::min_publishers(&v0), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg0), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg0));
            0x1::vector::push_back<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame>(&mut v1, v3);
            v2 = v2 + 1;
        };
        0x1::vector::destroy_empty<vector<u8>>(arg2);
        v1
    }

    public fun void_slot<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::AuthorityCap<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::PACKAGE, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::authority::ADMIN>, arg6: u8, arg7: u64, arg8: &0x2::clock::Clock) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_admin<T0>(arg0, arg5);
        bind<T0>(arg0, arg1, arg2, arg4, arg3);
        assert!(!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_terminal(arg2), 13838719630867038209);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_payout(arg2);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::take_void<T0>(arg1, v0, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::cap_base<T0>(arg0, arg3), 200), 0x2::clock::timestamp_ms(arg8)), 13839564072977235969);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_void(arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::untrack_book<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_void_slot_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2), arg6, v0);
        refund_void<T0>(arg0, arg1, arg2, arg3, arg4, arg7, arg8);
    }

    public fun watcher_seal<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: vector<vector<u8>>, arg7: u64, arg8: vector<u8>, arg9: u64, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_watcher<T0>(arg0, 0x2::tx_context::sender(arg11));
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        assert!(0x2::clock::timestamp_ms(arg10) > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::seal_grace_ms(&v0), 13836747789906149377);
        do_seal<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, true, 0x2::tx_context::sender(arg11), arg10);
    }

    // decompiled from Move bytecode v7
}

