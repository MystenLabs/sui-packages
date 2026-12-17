module 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::tap {
    struct TapRequest<phantom T0> has key {
        id: 0x2::object::UID,
        registry_id: 0x2::object::ID,
        exchange_id: 0x2::object::ID,
        grid_id: 0x2::object::ID,
        account_id: 0x2::object::ID,
        owner: address,
        requester: address,
        via_delegate: bool,
        slot_start_ms: u64,
        band: u64,
        band_lo_wad: u128,
        band_hi_wad: u128,
        geometry_version: u64,
        policy_version: u64,
        stake: u64,
        requested_ms: u64,
        accept_by_ms: u64,
        timing: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Timing,
        escrow: 0x2::balance::Balance<T0>,
        permit: 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::PendingPermit,
    }

    struct Quote has copy, drop {
        pricer_version: u64,
        p_fill_ppm: u64,
        edge_ppm: u64,
        mult_bps: u64,
        sheet_mult_bps: u64,
        leaf_index: u64,
        proof: vector<vector<u8>>,
    }

    struct OfferV1 has copy, drop, store {
        epoch_ms: u64,
        sheet_mult_bps: u64,
        pricer_version: u64,
        key_id: u64,
    }

    struct OfferKey has copy, drop, store {
        dummy_field: bool,
    }

    struct EffectiveCaps has copy, drop {
        bet: u64,
        cell: u64,
        column: u64,
        dir: u64,
        pre: u64,
        total: u64,
        account_bet: u64,
        account_column: u64,
        account_open: u64,
        account_dir: u64,
    }

    struct Headroom has copy, drop {
        cell: u64,
        column: u64,
        dir: u64,
        pre: u64,
        total: u64,
        free_cash: u64,
        account_column: u64,
        account_open: u64,
        account_dir: u64,
    }

    fun assert_delegate<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg2: &0x2::clock::Clock, arg3: &0x2::tx_context::TxContext) {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::assert_delegate<T0>(arg1, 0x2::tx_context::sender(arg3), 0x2::clock::timestamp_ms(arg2));
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::timing<T0>(arg0);
        assert!(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::is_live_delegate<T0>(arg1, 0x2::tx_context::sender(arg3), 0x2::clock::timestamp_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::accept_window_ms(&v0)), 13839562651343126529);
    }

    fun account_cap(arg0: u64, arg1: u64, arg2: u64) : u64 {
        if (arg1 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps()) {
            return 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg0, arg1)
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg0, arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::max(arg0, arg2))
    }

    public fun account_caps(arg0: &EffectiveCaps) : (u64, u64, u64, u64) {
        (arg0.account_bet, arg0.account_column, arg0.account_open, arg0.account_dir)
    }

    fun owed_mode<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>) : bool {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::owed_mode<T0>(arg0, arg1)
    }

    public fun accept<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg6: TapRequest<T0>, arg7: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame, arg8: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg9: Quote, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u8 {
        accept_inner<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, false, arg10, arg11)
    }

    fun accept_inner<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg6: TapRequest<T0>, arg7: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame, arg8: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg9: Quote, arg10: bool, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u8 {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::bind<T0>(arg0, arg4, arg3);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::assert_grid(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1));
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg0, 0x2::tx_context::sender(arg12));
        assert_request<T0>(&arg6, arg0, arg1, arg3, arg5);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_start_ms(arg2) == arg6.slot_start_ms, 13839000362814537729);
        let v1 = 0x2::clock::timestamp_ms(arg11);
        assert!(v1 <= arg6.accept_by_ms, 13836748571590262785);
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::policy<T0>(arg1);
        let v4 = if (arg6.policy_version != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::policy_version(&v3)) {
            true
        } else if (arg6.policy_version != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::policy_version(&v2)) {
            true
        } else {
            let v5 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::geometry(arg2);
            if (arg6.geometry_version != 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::geometry_version(&v5)) {
                true
            } else {
                !0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::is_open_state(arg2)
            }
        };
        if (v4) {
            refund<T0>(&v0, arg4, arg3, arg5, arg6, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::geometry_changed());
            return 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::geometry_changed()
        };
        if (paused_now<T0>(arg0, arg1, arg4, v1)) {
            refund<T0>(&v0, arg4, arg3, arg5, arg6, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::paused());
            return 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::paused()
        };
        let v6 = arg6.timing;
        let v7 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::payload_ts_ms(arg7);
        let v8 = if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::state_id(arg7) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::lazer_state_id(&v2)) {
            if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_id(arg7) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::feed_id(&v2)) {
                if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::channel_ms(arg7) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::channel_ms(&v2)) {
                    if (v7 >= arg6.requested_ms + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::delay_ms(&v6)) {
                        if (v7 < arg6.requested_ms + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::delay_ms(&v6) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::fill_window_ms(&v6)) {
                            if (v7 <= v1) {
                                if (v1 <= v7 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_tick_age_ms(&v6)) {
                                    if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(arg7) <= v7) {
                                        if (v7 - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::feed_ts_ms(arg7) <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_carry_ms(&v6)) {
                                            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::publishers(arg7) >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::min_publishers(&v2)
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
                            }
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
            }
        } else {
            false
        };
        assert!(v8, 13837311646097866753);
        let v9 = if (arg10) {
            true
        } else {
            let v10 = OfferKey{dummy_field: false};
            0x2::dynamic_field::exists<OfferKey>(&arg6.id, v10)
        };
        let v11 = if (v9) {
            let v12 = request_offer<T0>(&arg6);
            assert!(0x1::option::is_some<OfferV1>(&v12), 13840689375883952129);
            let v13 = 0x1::option::destroy_some<OfferV1>(v12);
            assert!(arg9.sheet_mult_bps == v13.sheet_mult_bps, 13840970859450662913);
            v13.epoch_ms
        } else {
            let v14 = arg6.requested_ms - arg6.requested_ms % 1000;
            let v15 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::sheet_root<T0>(arg1, v14);
            assert!(0x1::option::is_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::SheetRoot>(&v15), 13837593181204185089);
            let v16 = 0x1::option::destroy_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::SheetRoot>(v15);
            assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::root_posted_ms(&v16) <= arg6.requested_ms + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::root_post_ms(&v6), 13837593189794119681);
            let v17 = if (arg9.sheet_mult_bps > 0) {
                let v18 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::root_hash(&v16);
                0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet::verify(&v18, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::root_n_leaves(&v16), arg9.leaf_index, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet::leaf(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), v14, arg6.slot_start_ms, arg6.band, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet::status_offered(), (arg9.sheet_mult_bps as u32)), &arg9.proof)
            } else {
                false
            };
            assert!(v17, 13837874673360830465);
            v14
        };
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::pricer_live_at<T0>(arg1, v7) == 0x1::option::some<u64>(arg9.pricer_version), 13838156165517475841);
        assert!(arg9.edge_ppm == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::registry_edge_ppm<T0>(arg0, arg9.p_fill_ppm, v7) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::edge_delta_at<T0>(arg1, v7), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::ppm()), 13838437683443924993);
        let v19 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::fill_mult_raw(arg9.p_fill_ppm, arg9.edge_ppm);
        let (v20, v21, v22) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::mult_bounds_at<T0>(arg0, v7);
        let v23 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::geometry(arg2);
        let v24 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::envelope<T0>(arg1, ceiling_key_of<T0>(&arg6, &v23, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(arg7), v7)), v21);
        let v25 = if (v24 >= v20) {
            v24
        } else {
            v21
        };
        let (v26, v27, v28) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::protocol_fill_capped(v19, v20, v25, v22);
        let v29 = if (v26) {
            if (arg9.mult_bps != v27) {
                if (arg9.mult_bps >= v20) {
                    if (arg9.mult_bps <= v19) {
                        arg9.mult_bps < v19 || v27 < v19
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
        if (v29) {
            let v30 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::guard();
            refund<T0>(&v0, arg4, arg3, arg5, arg6, v30);
            return v30
        };
        assert!(!v26 || arg9.mult_bps == v27, 13838719248615014401);
        let v31 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::reward_edge_ppm(arg9.edge_ppm);
        let (v32, v33) = decide<T0>(arg0, arg1, arg2, arg3, arg4, &arg6, arg7, &arg9, v26, v27, v1);
        let v34 = v32;
        if (0x1::option::is_some<u8>(&v34)) {
            let v35 = 0x1::option::destroy_some<u8>(v34);
            refund<T0>(&v0, arg4, arg3, arg5, arg6, v35);
            return v35
        };
        let v36 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(arg7);
        let v37 = fill_dir(arg6.band_lo_wad, arg6.band_hi_wad, v36);
        let v38 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::payout(v33, v27);
        let v39 = v38 - v33;
        let (v40, v41) = split_net<T0>(arg0, arg3, v39);
        let v42 = &mut arg6;
        drop_offer<T0>(v42);
        let TapRequest {
            id               : v43,
            registry_id      : _,
            exchange_id      : _,
            grid_id          : _,
            account_id       : v47,
            owner            : v48,
            requester        : _,
            via_delegate     : _,
            slot_start_ms    : v51,
            band             : v52,
            band_lo_wad      : _,
            band_hi_wad      : _,
            geometry_version : _,
            policy_version   : _,
            stake            : v57,
            requested_ms     : _,
            accept_by_ms     : _,
            timing           : _,
            escrow           : v61,
            permit           : v62,
        } = arg6;
        let v63 = v61;
        let v64 = v43;
        let v65 = 0x2::object::uid_to_inner(&v64);
        0x2::object::delete(v64);
        if (v33 < v57) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::return_excess<T0>(&v0, arg4, arg3, v47, 0x2::balance::split<T0>(&mut v63, v57 - v33));
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_partial_accept_event(v65, v47, v57, v33, v57 - v33);
        };
        let (v66, v67) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::lock_and_reserve<T0>(&v0, arg4, arg3, arg5, v63, v62, arg8, v40, v41, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0));
        let v68 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::track_book<T0>(arg1, v51, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::slot_end_ms(arg2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::seal_grace_ms(&v68));
        let v69 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::next_bet_id<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::admit<T0>(arg0, v47, v37, v38, v39);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::add_bet(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::new_bet(v69, v47, v48, v52, v37, v33, v27, arg9.sheet_mult_bps, v31, v38, v39, v1, v66));
        if (v31 != arg9.edge_ppm) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_reward_edge_event(v65, v69, v31);
        };
        if (v41 > 0) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::set_unfunded(arg2, v69, v67, v41);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::note_open_unfunded<T0>(arg0, v47, v41);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_fund_bet_event(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0), v69, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), v47, v67, v39, v40, v41, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::b_exposure<T0>(arg0, arg3), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::funded_room<T0>(arg0, arg3));
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_accept_bet_event(v65, v69, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::id(arg2), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), v47, v48, v51, v52, v37, v33, v27, arg9.sheet_mult_bps, v28, v38, v39, arg9.p_fill_ppm, arg9.edge_ppm, arg9.pricer_version, v11, v7, v36, v66, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::breaker_level<T0>(arg0), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::b_tap<T0>(arg0, arg3));
        0
    }

    public fun accept_offered<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg6: TapRequest<T0>, arg7: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame, arg8: &0x2e48a9b056269c57edb4ca6c3824c472adce121226fab12910245dd73db2ff08::ext::FinishedReserveCheck, arg9: Quote, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u8 {
        accept_inner<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, true, arg10, arg11)
    }

    fun assert_offered<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet, arg3: u64, arg4: u64, arg5: &vector<vector<u8>>, arg6: u64, arg7: u64) {
        let (v0, v1, v2, _, v4, v5, _) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::sheet_fields(arg2);
        let v7 = v5;
        assert!(v0 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0) && v1 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 13841533019130232833);
        assert!(arg4 > 0 && arg4 <= 4294967295, 13841251548448423937);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet::verify(&v7, v4, arg3, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet::leaf(v1, v2, arg6, arg7, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::sheet::status_offered(), (arg4 as u32)), arg5), 13841251557038358529);
    }

    fun assert_request<T0>(arg0: &TapRequest<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>) {
        let v0 = if (arg0.registry_id == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg1)) {
            if (arg0.grid_id == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg2)) {
                if (arg0.exchange_id == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg3)) {
                    if (arg0.account_id == 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>>(arg4)) {
                        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::registry_id<T0>(arg2) == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg1)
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
        assert!(v0, 13836469304226676737);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::assert_exchange<T0>(arg4, 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg3));
    }

    fun cap_refusal(arg0: &EffectiveCaps, arg1: &Headroom, arg2: u64, arg3: u64) : 0x1::option::Option<u8> {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::payout(arg2, arg3);
        let v1 = v0 - arg2;
        if (v0 > arg0.bet) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::over_max_payout())
        };
        let v2 = if ((arg1.cell as u128) + (v0 as u128) > (arg0.cell as u128)) {
            true
        } else if ((arg1.column as u128) + (v0 as u128) > (arg0.column as u128)) {
            true
        } else {
            (arg1.dir as u128) + (v0 as u128) > (arg0.dir as u128)
        };
        if (v2) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::cell_full())
        };
        let v3 = if ((arg1.pre as u128) + (v1 as u128) > (arg0.pre as u128)) {
            true
        } else if ((arg1.total as u128) + (v1 as u128) > (arg0.total as u128)) {
            true
        } else {
            v1 > arg1.free_cash
        };
        if (v3) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::pool_limit())
        };
        let v4 = if (v0 > arg0.account_bet) {
            true
        } else if ((arg1.account_column as u128) + (v0 as u128) > (arg0.account_column as u128)) {
            true
        } else if ((arg1.account_open as u128) + (v0 as u128) > (arg0.account_open as u128)) {
            true
        } else {
            (arg1.account_dir as u128) + (v0 as u128) > (arg0.account_dir as u128)
        };
        if (v4) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::account_cap())
        };
        0x1::option::none<u8>()
    }

    fun ceiling_key_of<T0>(arg0: &TapRequest<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Geometry, arg2: u128, arg3: u64) : u16 {
        let v0 = if (arg2 >= arg0.band_lo_wad && arg2 < arg0.band_hi_wad) {
            0
        } else if (arg0.band_lo_wad > arg2) {
            arg0.band_lo_wad - arg2
        } else {
            arg2 - arg0.band_hi_wad
        };
        let v1 = v0 * 2 / 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::step_wad(arg1);
        let v2 = if (v1 > 1000000) {
            1000000
        } else {
            (v1 as u64)
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::ceiling_key(v2, arg0.slot_start_ms - arg3)
    }

    fun decide<T0>(arg0: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg4: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg5: &TapRequest<T0>, arg6: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::Frame, arg7: &Quote, arg8: bool, arg9: u64, arg10: u64) : (0x1::option::Option<u8>, u64) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::policy(arg2);
        let v1 = arg5.timing;
        if (paused_now<T0>(arg0, arg1, arg4, arg10)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::paused()), 0)
        };
        if (arg5.slot_start_ms + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::slot_ms(&v0) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_hold_ms(&v0) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::finality_ms(&v0) + 3600000 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::signer_valid_until_ms<T0>(arg0)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::paused()), 0)
        };
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::payload_ts_ms(arg6);
        if (arg5.slot_start_ms < v2 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::lead_ms(&v1) || arg10 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::inclusion_margin_ms(&v1) > arg5.slot_start_ms) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::expired()), 0)
        };
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::cell_touched(arg2, arg5.band)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::price_moved()), 0)
        };
        let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::lazer::price_wad(arg6);
        let v4 = v3 >= arg5.band_lo_wad && v3 < arg5.band_hi_wad;
        if (v4 && !0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::in_band_allowed<T0>(arg0, arg5.slot_start_ms - v2)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::price_moved()), 0)
        };
        if (!arg8) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::price_moved()), 0)
        };
        if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::within_tolerance(arg9, arg7.sheet_mult_bps, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::fill_tol_bps<T0>(arg0))) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::price_moved()), 0)
        };
        let v5 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::geometry(arg2);
        let v6 = ceiling_key_of<T0>(arg5, &v5, v3, v2);
        if (arg9 > 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::ceiling<T0>(arg1, v6)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::guard()), 0)
        };
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::tracking_full<T0>(arg1, arg5.slot_start_ms)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::guard()), 0)
        };
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::cell_open_bets(arg2, arg5.band) >= 256) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::cell_full()), 0)
        };
        if (v4 && !0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::has_envelope_row<T0>(arg1, v6)) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::guard()), 0)
        };
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::sync_cap_mode<T0>(arg0, arg3);
        let v7 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::cap_base<T0>(arg0, arg3);
        let (v8, v9) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::breaker_eval<T0>(arg0, v7, arg10);
        if (v9 == 3) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::paused()), 0)
        };
        let v10 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::queue_guard<T0>(arg0);
        let v11 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::owed_total<T0>(arg3);
        let v12 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_gate_owed(&v10);
        let v13 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_gate_nodes(&v10);
        if (v12 > 0 && v11 >= (v12 as u128) || v13 > 0 && 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::queue_length<T0>(arg3) >= v13) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_full()), 0)
        };
        let v14 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v7, v8);
        let v15 = v14;
        if (v11 > 0 && v11 >= (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_busy_owed(&v10) as u128)) {
            v15 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v14, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_busy_mult_bps(&v10));
        };
        if (v15 == 0) {
            return (0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::pool_limit()), 0)
        };
        let v16 = fill_dir(arg5.band_lo_wad, arg5.band_hi_wad, v3);
        let v17 = effective_caps<T0>(arg0, arg1, v15, arg9, arg5.account_id);
        let v18 = if (owed_mode<T0>(arg0, arg3)) {
            18446744073709551615
        } else {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::hub_free_cash<T0>(arg3)
        };
        let v19 = Headroom{
            cell           : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::cell_payout(arg2, arg5.band),
            column         : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open_payout(arg2),
            dir            : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::dir_pre<T0>(arg0, v16),
            pre            : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::counters_pre<T0>(arg0),
            total          : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::counters_pre<T0>(arg0) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::counters_fin<T0>(arg0),
            free_cash      : v18,
            account_column : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::account_payout(arg2, arg5.account_id),
            account_open   : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_open<T0>(arg0, arg5.account_id),
            account_dir    : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_dir<T0>(arg0, arg5.account_id, v16),
        };
        let v20 = arg5.stake;
        let v21 = v20;
        let v22 = cap_refusal(&v17, &v19, v20, arg9);
        if (0x1::option::is_none<u8>(&v22)) {
            v22 = unfunded_refusal<T0>(arg0, arg3, &v10, arg5.account_id, v20, arg9, v11, arg10);
        };
        if (0x1::option::is_some<u8>(&v22)) {
            if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::partial_accept_on_cap<T0>(arg0)) {
                return (v22, 0)
            };
            let v23 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(fitting_stake(&v17, &v19, arg9, owed_net_room<T0>(arg0, arg3, &v10, arg5.account_id, v11, arg10)), v20);
            let v24 = v23;
            let v25 = if (v23 >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::min_stake(&arg5.timing)) {
                let v26 = unfunded_refusal<T0>(arg0, arg3, &v10, arg5.account_id, v23, arg9, v11, arg10);
                0x1::option::is_some<u8>(&v26)
            } else {
                false
            };
            if (v25) {
                v24 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(fitting_stake(&v17, &v19, arg9, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::funded_room<T0>(arg0, arg3), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::hub_free_cash<T0>(arg3))), v20);
            };
            let v27 = if (v24 < 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::min_stake(&arg5.timing)) {
                true
            } else {
                let v28 = cap_refusal(&v17, &v19, v24, arg9);
                if (0x1::option::is_some<u8>(&v28)) {
                    true
                } else {
                    let v29 = unfunded_refusal<T0>(arg0, arg3, &v10, arg5.account_id, v24, arg9, v11, arg10);
                    0x1::option::is_some<u8>(&v29)
                }
            };
            if (v27) {
                return (v22, 0)
            };
            v21 = v24;
        };
        (0x1::option::none<u8>(), v21)
    }

    public fun decline<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: TapRequest<T0>, arg6: u8, arg7: &0x2::tx_context::TxContext) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::bind<T0>(arg0, arg3, arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg0, 0x2::tx_context::sender(arg7));
        assert_request<T0>(&arg5, arg0, arg1, arg2, arg4);
        let v1 = if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::not_offered()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::guard()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::toxic()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::no_fill_tick()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::paused()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::price_moved()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::cap()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::account_cap()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_full()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_day_cap()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::over_max_payout()) {
            true
        } else if (arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::cell_full()) {
            true
        } else {
            arg6 == 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::pool_limit()
        };
        assert!(v1, 13839283882195746817);
        refund<T0>(&v0, arg3, arg2, arg4, arg5, arg6);
    }

    fun drop_offer<T0>(arg0: &mut TapRequest<T0>) {
        let v0 = OfferKey{dummy_field: false};
        0x2::dynamic_field::remove_opt<OfferKey, OfferV1>(&mut arg0.id, v0);
    }

    public fun effective_caps<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: u64, arg3: u64, arg4: 0x2::object::ID) : EffectiveCaps {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps<T0>(arg0);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::tier_scale_bps<T0>(arg0, arg3);
        let (v2, v3, v4, v5) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::grid_caps<T0>(arg1);
        let (v6, v7) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_caps<T0>(arg0, arg4);
        let v8 = min_nonzero(min_nonzero(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_bet_bps(&v0)), v2), v1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::bet_ceiling<T0>(arg0)), v5);
        let v9 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_column_bps(&v0)), v4);
        let v10 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_dir_bps(&v0));
        let v11 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_total_bps(&v0));
        EffectiveCaps{
            bet            : v8,
            cell           : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_cell_bps(&v0)), v3), v1),
            column         : v9,
            dir            : v10,
            pre            : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_pre_bps(&v0)),
            total          : v11,
            account_bet    : min_nonzero(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(v8, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(v6, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps())), v7),
            account_column : account_cap(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_account_column_bps(&v0)), v6, v9),
            account_open   : account_cap(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_account_open_bps(&v0)), v6, v11),
            account_dir    : account_cap(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps_of(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::caps_account_dir_bps(&v0)), v6, v10),
        }
    }

    public fun expire_request<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: TapRequest<T0>, arg6: &0x2::clock::Clock) {
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::bind<T0>(arg0, arg3, arg2);
        assert_request<T0>(&arg5, arg0, arg1, arg2, arg4);
        assert!(0x2::clock::timestamp_ms(arg6) > arg5.accept_by_ms, 13837032142511079425);
        refund<T0>(&v0, arg3, arg2, arg4, arg5, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::expired());
    }

    fun fill_dir(arg0: u128, arg1: u128, arg2: u128) : u8 {
        if (arg0 > arg2) {
            0
        } else if (arg2 < arg1) {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::dir_in_band()
        } else {
            1
        }
    }

    fun fitting_stake(arg0: &EffectiveCaps, arg1: &Headroom, arg2: u64, arg3: u64) : u64 {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(max_under_floor(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg0.bet, arg0.account_bet), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.cell, arg1.cell)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.column, arg1.column)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.dir, arg1.dir)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.account_column, arg1.account_column)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.account_open, arg1.account_open)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.account_dir, arg1.account_dir)), arg2), max_under_floor(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.pre, arg1.pre), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(arg0.total, arg1.total)), arg1.free_cash), arg3), arg2 - 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::bps()))
    }

    fun max_under_floor(arg0: u64, arg1: u64) : u64 {
        let v0 = (((arg0 as u128) + 1) * 10000 - 1) / (arg1 as u128);
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    fun min128(arg0: u128, arg1: u128) : u128 {
        if (arg0 < arg1) {
            arg0
        } else {
            arg1
        }
    }

    fun min_nonzero(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 0) {
            arg0
        } else {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg0, arg1)
        }
    }

    public fun new_quote(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: vector<vector<u8>>) : Quote {
        Quote{
            pricer_version : arg0,
            p_fill_ppm     : arg1,
            edge_ppm       : arg2,
            mult_bps       : arg3,
            sheet_mult_bps : arg4,
            leaf_index     : arg5,
            proof          : arg6,
        }
    }

    public fun offer_fields(arg0: &OfferV1) : (u64, u64, u64, u64) {
        (arg0.epoch_ms, arg0.sheet_mult_bps, arg0.pricer_version, arg0.key_id)
    }

    public fun open_book<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &mut 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_version<T0>(arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::assert_keeper<T0>(arg0, 0x2::tx_context::sender(arg4));
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::policy<T0>(arg1);
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::timing<T0>(arg1);
        let v3 = if (arg2 % 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::slot_ms(&v1) == 0) {
            if (arg2 > v0 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::inclusion_margin_ms(&v2)) {
                arg2 <= v0 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::horizon_ms(&v2) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::accept_window_ms(&v2)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v3, 13839844585881403393);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::open(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::uid_mut_pkg<T0>(arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0), arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::geometry<T0>(arg1), v1, arg4)
    }

    fun owed_net_room<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::QueueGuardV1, arg3: 0x2::object::ID, arg4: u128, arg5: u64) : u64 {
        if (!owed_mode<T0>(arg0, arg1)) {
            return 18446744073709551615
        };
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::funded_room<T0>(arg0, arg1), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::hub_free_cash<T0>(arg1));
        let (_, v2, v3) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::hub_unfunded<T0>(arg1);
        let v4 = ((0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T0>(arg1) - v0) as u128);
        let v5 = if (v4 <= arg4) {
            0
        } else {
            (v4 - arg4) * (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_cover_bps(arg2) as u128) / 10000
        };
        let v6 = if (v5 > (v2 as u128)) {
            min128((0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::sat_sub(v3, v2) as u128), v5 - (v2 as u128))
        } else {
            0
        };
        let v7 = (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::queued_today<T0>(arg0, arg5) as u128) + (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::open_unfunded<T0>(arg0) as u128);
        let v8 = (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_day_queue_cap(arg2) as u128);
        let v9 = if (v8 > v7) {
            min128(v6, v8 - v7)
        } else {
            0
        };
        let v10 = (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_queued_today<T0>(arg0, arg3, arg5) as u128) + (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_open_unfunded<T0>(arg0, arg3) as u128);
        let v11 = (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_acct_day_queue_cap(arg2) as u128);
        let v12 = if (v11 > v10) {
            min128(v9, v11 - v10)
        } else {
            0
        };
        let v13 = (v0 as u128) + v12;
        if (v13 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v13 as u64)
        }
    }

    fun paused_now<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg3: u64) : bool {
        if (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::is_paused(arg2)) {
            true
        } else if (0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::category_paused(arg2, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_opens())) {
            true
        } else if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::accepts_paused<T0>(arg0)) {
            true
        } else if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::enabled<T0>(arg1)) {
            true
        } else {
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::accepts_blocked<T0>(arg1, arg3)
        }
    }

    public fun pool_caps(arg0: &EffectiveCaps) : (u64, u64, u64, u64, u64, u64) {
        (arg0.bet, arg0.cell, arg0.column, arg0.dir, arg0.pre, arg0.total)
    }

    fun refund<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::Bound, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg4: TapRequest<T0>, arg5: u8) {
        let v0 = &mut arg4;
        drop_offer<T0>(v0);
        let TapRequest {
            id               : v1,
            registry_id      : _,
            exchange_id      : _,
            grid_id          : v4,
            account_id       : v5,
            owner            : _,
            requester        : _,
            via_delegate     : _,
            slot_start_ms    : _,
            band             : _,
            band_lo_wad      : _,
            band_hi_wad      : _,
            geometry_version : _,
            policy_version   : _,
            stake            : v15,
            requested_ms     : _,
            accept_by_ms     : _,
            timing           : _,
            escrow           : v19,
            permit           : v20,
        } = arg4;
        let v21 = v1;
        0x2::object::delete(v21);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::refund_request<T0>(arg0, arg1, arg2, arg3, v19, v20);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_refund_request_event(0x2::object::uid_to_inner(&v21), v4, v5, v15, arg5);
    }

    public fun request_accept_by_ms<T0>(arg0: &TapRequest<T0>) : u64 {
        arg0.accept_by_ms
    }

    public fun request_account_id<T0>(arg0: &TapRequest<T0>) : 0x2::object::ID {
        arg0.account_id
    }

    public fun request_band<T0>(arg0: &TapRequest<T0>) : u64 {
        arg0.band
    }

    public fun request_bet<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::AccountCap, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::assert_cap<T0>(arg4, arg5);
        request_inner<T0>(arg0, arg1, arg2, arg3, arg4, 0x1::option::none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(), 0, arg6, arg7, arg8, arg9, arg10, false, arg11, arg12)
    }

    public fun request_bet_as_delegate<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_delegate<T0>(arg1, arg4, arg10, arg11);
        request_inner<T0>(arg0, arg1, arg2, arg3, arg4, 0x1::option::none<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(), 0, arg5, arg6, arg7, arg8, arg9, true, arg10, arg11)
    }

    public fun request_bet_offered<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::AccountCap, arg6: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet, arg7: u64, arg8: u64, arg9: vector<vector<u8>>, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::assert_cap<T0>(arg4, arg5);
        assert_offered<T0>(arg0, arg1, arg6, arg7, arg8, &arg9, arg10, arg11);
        request_inner<T0>(arg0, arg1, arg2, arg3, arg4, 0x1::option::some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(*arg6), arg8, arg10, arg11, arg12, arg13, arg14, false, arg15, arg16)
    }

    public fun request_bet_offered_as_delegate<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet, arg6: u64, arg7: u64, arg8: vector<vector<u8>>, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert_delegate<T0>(arg1, arg4, arg14, arg15);
        assert_offered<T0>(arg0, arg1, arg5, arg6, arg7, &arg8, arg9, arg10);
        request_inner<T0>(arg0, arg1, arg2, arg3, arg4, 0x1::option::some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(*arg5), arg7, arg9, arg10, arg11, arg12, arg13, true, arg14, arg15)
    }

    public fun request_grid_id<T0>(arg0: &TapRequest<T0>) : 0x2::object::ID {
        arg0.grid_id
    }

    fun request_inner<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::Grid<T0>, arg2: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg3: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::Config, arg4: &mut 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>, arg5: 0x1::option::Option<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : 0x2::object::ID {
        assert!(0x1::option::is_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(&arg5) || !0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::offer_required<T0>(arg0), 13840407170762735617);
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::bind<T0>(arg0, arg3, arg2);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::assert_registry<T0>(arg1, arg0);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::assert_version<T0>(arg4);
        0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::assert_exchange<T0>(arg4, 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg2));
        let v1 = if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::requests_paused<T0>(arg0)) {
            if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::enabled<T0>(arg1)) {
                if (!0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::is_paused(arg3)) {
                    !0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::category_paused(arg3, 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::pause_opens())
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v1, 13835059180563595265);
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::geometry<T0>(arg1);
        let v3 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::policy<T0>(arg1);
        let v4 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::timing<T0>(arg1);
        assert!(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::geometry_version(&v2) == arg9 && 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::policy_version(&v3) == arg10, 13835340677015273475);
        let v5 = 0x2::clock::timestamp_ms(arg13);
        let v6 = if (arg7 % 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::slot_ms(&v3) == 0) {
            if (arg7 >= v5 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::delay_ms(&v4) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::fill_window_ms(&v4) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::lead_ms(&v4)) {
                arg7 <= v5 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::horizon_ms(&v4)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v6, 13835622186351853569);
        assert!(arg11 >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::min_stake(&v4) && arg11 <= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::max_stake(&v4), 13835903669918564353);
        assert!(0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::pending_orders<T0>(arg4) < 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::config::max_pending_orders(arg3), 13836185149190307841);
        let v7 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::step_wad(&v2);
        let v8 = (arg8 as u128) * v7;
        assert!(v8 / v7 == (arg8 as u128), 13840125811750076417);
        let v9 = v8 + v7;
        let (v10, v11) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::escrow_stake<T0>(&v0, arg3, arg2, arg4, arg11);
        let v12 = v5 + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::accept_window_ms(&v4);
        let v13 = 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::owner<T0>(arg4);
        let v14 = TapRequest<T0>{
            id               : 0x2::object::new(arg14),
            registry_id      : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0),
            exchange_id      : 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>>(arg2),
            grid_id          : 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1),
            account_id       : 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>>(arg4),
            owner            : v13,
            requester        : 0x2::tx_context::sender(arg14),
            via_delegate     : arg12,
            slot_start_ms    : arg7,
            band             : arg8,
            band_lo_wad      : v8,
            band_hi_wad      : v9,
            geometry_version : arg9,
            policy_version   : arg10,
            stake            : arg11,
            requested_ms     : v5,
            accept_by_ms     : v12,
            timing           : v4,
            escrow           : v10,
            permit           : v11,
        };
        let v15 = 0x2::object::id<TapRequest<T0>>(&v14);
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_request_bet_event(v15, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::grid::id<T0>(arg1), 0x2::object::id<0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::account::Account<T0>>(arg4), v13, 0x2::tx_context::sender(arg14), arg12, arg7, arg8, v8, v9, arg11, v5, v12, arg9, arg10);
        if (0x1::option::is_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(&arg5)) {
            let v16 = 0x1::option::destroy_some<0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::SignedSheet>(arg5);
            let (_, v18, v19, v20, v21, v22, v23) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::offer::sheet_fields(&v16);
            let v24 = OfferKey{dummy_field: false};
            let v25 = OfferV1{
                epoch_ms       : v19,
                sheet_mult_bps : arg6,
                pricer_version : v20,
                key_id         : v23,
            };
            0x2::dynamic_field::add<OfferKey, OfferV1>(&mut v14.id, v24, v25);
            0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::events::emit_use_sheet_offer_event(v15, v18, v19, v20, v21, v22, v23, arg7, arg8, arg6);
        };
        0x2::transfer::share_object<TapRequest<T0>>(v14);
        v15
    }

    public fun request_offer<T0>(arg0: &TapRequest<T0>) : 0x1::option::Option<OfferV1> {
        let v0 = OfferKey{dummy_field: false};
        if (0x2::dynamic_field::exists<OfferKey>(&arg0.id, v0)) {
            let v2 = OfferKey{dummy_field: false};
            0x1::option::some<OfferV1>(*0x2::dynamic_field::borrow<OfferKey, OfferV1>(&arg0.id, v2))
        } else {
            0x1::option::none<OfferV1>()
        }
    }

    public fun request_requested_ms<T0>(arg0: &TapRequest<T0>) : u64 {
        arg0.requested_ms
    }

    public fun request_slot_start_ms<T0>(arg0: &TapRequest<T0>) : u64 {
        arg0.slot_start_ms
    }

    public fun request_stake<T0>(arg0: &TapRequest<T0>) : u64 {
        arg0.stake
    }

    public fun share_book(arg0: 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::SlotBook) {
        0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::book::share(arg0);
    }

    fun split_net<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: u64) : (u64, u64) {
        if (!owed_mode<T0>(arg0, arg1)) {
            return (arg2, 0)
        };
        let v0 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::min(arg2, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::funded_room<T0>(arg0, arg1)), 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::hub_free_cash<T0>(arg1));
        (v0, arg2 - v0)
    }

    fun unfunded_refusal<T0>(arg0: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::TapRegistry<T0>, arg1: &0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::Exchange<T0>, arg2: &0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::QueueGuardV1, arg3: 0x2::object::ID, arg4: u64, arg5: u64, arg6: u128, arg7: u64) : 0x1::option::Option<u8> {
        let (v0, v1) = split_net<T0>(arg0, arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::math::payout(arg4, arg5) - arg4);
        if (v1 == 0) {
            return 0x1::option::none<u8>()
        };
        let v2 = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_gate_nodes(arg2);
        if (v1 < 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_min_unfunded(arg2)) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::pool_limit())
        };
        if (v2 > 0 && 0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::queue_length<T0>(arg1) + 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::open_unfunded_count<T0>(arg0) >= v2) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_full())
        };
        if (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_open_unfunded_count<T0>(arg0, arg3) >= 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_acct_open_cap(arg2)) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::account_cap())
        };
        if (!0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::can_open_unfunded<T0>(arg1, 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::id<T0>(arg0), arg4, v1)) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::pool_limit())
        };
        let v3 = ((0x906b2a117c2178d9269db60d782bec6c9199c2ba73d209bb63307d77083011f8::exchange::lp_cash<T0>(arg1) - v0) as u128);
        if (v3 <= arg6) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_full())
        };
        let (_, v5, _) = 0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::ledger::hub_unfunded<T0>(arg1);
        if ((v5 as u128) + (v1 as u128) > (v3 - arg6) * (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_cover_bps(arg2) as u128) / 10000) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_full())
        };
        if ((0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::queued_today<T0>(arg0, arg7) as u128) + (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::open_unfunded<T0>(arg0) as u128) + (v1 as u128) > (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_day_queue_cap(arg2) as u128)) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::queue_day_cap())
        };
        if ((0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_queued_today<T0>(arg0, arg3, arg7) as u128) + (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::account_open_unfunded<T0>(arg0, arg3) as u128) + (v1 as u128) > (0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::registry::guard_acct_day_queue_cap(arg2) as u128)) {
            return 0x1::option::some<u8>(0xbf54a5968434c6fe46fff0e11cabafea6417b6135ffcf3738c32312445cf3db4::reasons::account_cap())
        };
        0x1::option::none<u8>()
    }

    // decompiled from Move bytecode v7
}

