module 0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::sniper {
    struct SnipeExecutedEvent has copy, drop {
        market_id: 0x2::object::ID,
        taker_account_id: u64,
        seq: u64,
        is_sell: bool,
        fair_px: u64,
        limit_px: u64,
        exec_size: u64,
        best_gross_tenth_bp: u64,
        levels_matched: u64,
    }

    struct SnipeSkippedEvent has copy, drop {
        market_id: 0x2::object::ID,
        taker_account_id: u64,
        seq: u64,
        fair_px: u64,
        req_tenth_bp: u64,
        reason: u8,
    }

    fun compute_side_caps<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: u64, arg2: u64, arg3: u64) : (u64, u64, bool) {
        if (arg2 == 0) {
            return (arg3, arg3, false)
        };
        if (!0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::exists_position<T0>(arg0, arg1)) {
            let v0 = if (arg3 < arg2) {
                arg3
            } else {
                arg2
            };
            return (v0, v0, v0 < arg3)
        };
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, arg1);
        let (v2, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(v1);
        let v4 = v2 == 0;
        let v5 = !v4 && 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::is_long_or_flat(v1);
        let v6 = !v4 && !0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::is_long_or_flat(v1);
        let v7 = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::abs_net_base(v1) / 1000000000;
        let v8 = (arg2 as u256);
        let v9 = if (v7 >= v8) {
            0
        } else {
            let v10 = ((v8 - v7) as u64);
            if (v10 < arg3) {
                v10
            } else {
                arg3
            }
        };
        let v11 = v7 + v8;
        let v12 = if (v11 >= (arg3 as u256)) {
            arg3
        } else {
            (v11 as u64)
        };
        let v13 = if (v6) {
            v12
        } else {
            v9
        };
        let v14 = if (v5) {
            v12
        } else {
            v9
        };
        let v15 = v13 < arg3 || v14 < arg3;
        (v13, v14, v15)
    }

    fun contains_u64(arg0: &vector<u64>, arg1: u64) : bool {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(arg0)) {
            if (*0x1::vector::borrow<u64>(arg0, v0) == arg1) {
                return true
            };
            v0 = v0 + 1;
        };
        false
    }

    public fun reason_below_min_size() : u8 {
        1
    }

    public fun reason_no_edge() : u8 {
        0
    }

    public fun reason_own_blocked() : u8 {
        2
    }

    public fun reason_pos_cap() : u8 {
        3
    }

    fun scan_fifo_prefix(arg0: &vector<u128>, arg1: &vector<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: bool, arg8: u64, arg9: &vector<u64>) : (u64, u64, u64, u64, bool) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        let v4 = false;
        let v5 = 0;
        while (v5 < 0x1::vector::length<u128>(arg0) && v0 < arg5) {
            let v6 = *0x1::vector::borrow<u128>(arg0, v5);
            let (v7, v8, _, v10, _, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::as_parts(0x1::vector::borrow<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::Order>(arg1, v5));
            let v13 = v10;
            if (0x1::option::is_some<u64>(&v13) && *0x1::option::borrow<u64>(&v13) <= arg4) {
                v5 = v5 + 1;
                continue
            };
            if (v7 == arg6 || contains_u64(arg9, v7)) {
                v4 = true;
                break
            };
            if (arg7 && v7 != arg8) {
                break
            };
            let v14 = if (arg2) {
                ((v6 >> 64) as u64)
            } else {
                ((v6 >> 64) as u64) ^ 18446744073709551615
            };
            if (v3 == 0) {
                let v15 = if (arg2 && arg3 > v14) {
                    ((((arg3 - v14) as u128) * 100000 / (arg3 as u128)) as u64)
                } else if (!arg2 && v14 > arg3) {
                    ((((v14 - arg3) as u128) * 100000 / (arg3 as u128)) as u64)
                } else {
                    0
                };
                v2 = v15;
            };
            let v16 = arg5 - v0;
            let v17 = if (v8 < v16) {
                v8
            } else {
                v16
            };
            v0 = v0 + v17;
            v1 = v14;
            v3 = v3 + 1;
            v5 = v5 + 1;
        };
        (v0, v1, v2, v3, v4)
    }

    public fun side_both() : u8 {
        3
    }

    public fun side_buy() : u8 {
        1
    }

    public fun side_sell() : u8 {
        2
    }

    public fun snipe_book<T0>(arg0: &mut 0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::seq_gate::SeqGate, arg1: &0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::cap_vault::AssistantVault, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u8, arg17: bool, arg18: u64, arg19: vector<u64>, arg20: u64, arg21: bool, arg22: u64, arg23: &0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        assert!(arg9 > 0, 400);
        let v0 = (arg10 as u128) + (arg11 as u128);
        assert!(v0 < 100000, 401);
        let v1 = if (arg16 == 1) {
            true
        } else if (arg16 == 2) {
            true
        } else {
            arg16 == 3
        };
        assert!(v1, 402);
        assert!(arg14 > 0, 403);
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg3);
        let v3 = 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(&arg2);
        0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::seq_gate::check_and_advance_strict(arg0, arg6, v2, v3, arg7, arg8, arg23);
        let v4 = 0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::cap_vault::borrow_cap(arg1, 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg3), v2, arg23);
        snipe_book_inner<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg2, v4, arg3, arg4, arg5, arg6, v2, v3, 0x2::clock::timestamp_ms(arg6), arg7, arg9, (v0 as u64), v0, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23)
    }

    public fun snipe_book_and_share<T0>(arg0: &mut 0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::seq_gate::SeqGate, arg1: &0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::cap_vault::AssistantVault, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u8, arg17: bool, arg18: u64, arg19: vector<u64>, arg20: u64, arg21: bool, arg22: u64, arg23: &0x2::tx_context::TxContext) {
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(snipe_book<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23));
    }

    fun snipe_book_inner<T0, T1>(arg0: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x2::clock::Clock, arg6: u64, arg7: 0x2::object::ID, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u128, arg13: u64, arg14: u64, arg15: u64, arg16: u64, arg17: u8, arg18: bool, arg19: u64, arg20: vector<u64>, arg21: u64, arg22: bool, arg23: u64, arg24: &0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        if (arg13 > 0) {
            let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::book_price(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(&arg0));
            if (0x1::option::is_some<u64>(&v0)) {
                let v1 = 0x1::option::destroy_some<u64>(v0);
                if (v1 > 0) {
                    let v2 = if (arg10 >= v1) {
                        arg10 - v1
                    } else {
                        v1 - arg10
                    };
                    assert!((v2 as u128) * 10000 / (v1 as u128) <= (arg13 as u128), 404);
                };
            };
        };
        let (v3, v4, v5) = compute_side_caps<T0>(&arg0, arg6, arg14, arg15);
        let v6 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(&arg0);
        let v7 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::tick_size(v6);
        let v8 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v6);
        let v9 = if (arg21 == 0) {
            16
        } else if (arg21 > 50) {
            50
        } else {
            arg21
        };
        let v10 = 0;
        let v11 = 0;
        let v12 = 0;
        let v13 = 0;
        let v14 = false;
        if (arg17 & 1 != 0 && v3 > 0) {
            let v15 = (((arg10 as u128) * (100000 - arg12) / 100000) as u64) / v7 * v7;
            if (v15 > 0) {
                let v16 = if (v15 < 18446744073709551615) {
                    v15 + 1
                } else {
                    18446744073709551615
                };
                let (v17, v18) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::inspect_orders(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(&arg0), true, 0, v16, v9);
                let v19 = v18;
                let v20 = v17;
                let (v21, v22, v23, v24, v25) = scan_fifo_prefix(&v20, &v19, true, arg10, arg8, v3, arg6, arg18, arg19, &arg20);
                v10 = v21;
                v11 = v22;
                v12 = v23;
                v13 = v24;
                v14 = v25;
            };
        };
        let v26 = 0;
        let v27 = 0;
        let v28 = 0;
        let v29 = 0;
        let v30 = false;
        if (arg17 & 2 != 0 && v4 > 0) {
            let v31 = (((arg10 as u128) * (100000 + arg12) + 100000 - 1) / 100000 + (v7 as u128) - 1) / (v7 as u128) * (v7 as u128);
            if (v31 < (18446744073709551615 as u128)) {
                let v32 = (v31 as u64);
                let v33 = if (v32 > 0) {
                    v32 - 1
                } else {
                    0
                };
                let (v34, v35) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::orderbook::inspect_orders(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::orderbook<T0>(&arg0), false, 18446744073709551615, v33, v9);
                let v36 = v35;
                let v37 = v34;
                let (v38, v39, v40, v41, v42) = scan_fifo_prefix(&v37, &v36, false, arg10, arg8, v4, arg6, arg18, arg19, &arg20);
                v26 = v38;
                v27 = v39;
                v28 = v40;
                v29 = v41;
                v30 = v42;
            };
        };
        let v43 = if (arg16 > v8) {
            arg16
        } else {
            v8
        };
        let v44 = v10 / v8 * v8;
        let v45 = v26 / v8 * v8;
        let v46 = v44 >= v43 && v11 > 0;
        let v47 = v45 >= v43 && v27 > 0;
        if (!v46 && !v47) {
            let v48 = if ((arg17 == 1 && v3 == 0 || arg17 == 2 && v4 == 0) && v5) {
                3
            } else if (v14 && v10 == 0 || v30 && v26 == 0) {
                2
            } else if (v10 > 0 || v26 > 0) {
                1
            } else {
                0
            };
            let v49 = SnipeSkippedEvent{
                market_id        : arg7,
                taker_account_id : arg6,
                seq              : arg9,
                fair_px          : arg10,
                req_tenth_bp     : arg11,
                reason           : v48,
            };
            0x2::event::emit<SnipeSkippedEvent>(v49);
            return arg0
        };
        let (v50, v51, v52, v53, v54) = if (v46 && (!v47 || v12 >= v28)) {
            (false, v11, v44, v12, v13)
        } else {
            (true, v27, v45, v28, v29)
        };
        let v55 = if (arg23 > 0) {
            0x1::option::some<u64>(arg23)
        } else {
            0x1::option::none<u64>()
        };
        let v56 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg5, arg24);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v56, v50, v52, v51, 3, 0x1::option::none<u64>(), arg22, v55);
        let (v57, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, T1>(v56, arg1, arg2, true, false);
        let v59 = SnipeExecutedEvent{
            market_id           : arg7,
            taker_account_id    : arg6,
            seq                 : arg9,
            is_sell             : v50,
            fair_px             : arg10,
            limit_px            : v51,
            exec_size           : v52,
            best_gross_tenth_bp : v53,
            levels_matched      : v54,
        };
        0x2::event::emit<SnipeExecutedEvent>(v59);
        v57
    }

    public fun snipe_book_with_cap<T0, T1>(arg0: &mut 0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::seq_gate::SeqGate, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u8, arg17: bool, arg18: u64, arg19: vector<u64>, arg20: u64, arg21: bool, arg22: u64, arg23: &0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        assert!(arg9 > 0, 400);
        let v0 = (arg10 as u128) + (arg11 as u128);
        assert!(v0 < 100000, 401);
        let v1 = if (arg16 == 1) {
            true
        } else if (arg16 == 2) {
            true
        } else {
            arg16 == 3
        };
        assert!(v1, 402);
        assert!(arg14 > 0, 403);
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg3);
        let v3 = 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(&arg2);
        0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::seq_gate::check_and_advance_strict(arg0, arg6, v2, v3, arg7, arg8, arg23);
        snipe_book_inner<T0, T1>(arg2, arg1, arg3, arg4, arg5, arg6, v2, v3, 0x2::clock::timestamp_ms(arg6), arg7, arg9, (v0 as u64), v0, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23)
    }

    public fun snipe_book_with_cap_and_share<T0, T1>(arg0: &mut 0x26e66694ba8a69172fdd6e1f556cb5be08bd0d052f930491663547e49fc0d47e::seq_gate::SeqGate, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u8, arg17: bool, arg18: u64, arg19: vector<u64>, arg20: u64, arg21: bool, arg22: u64, arg23: &0x2::tx_context::TxContext) {
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(snipe_book_with_cap<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23));
    }

    // decompiled from Move bytecode v7
}

