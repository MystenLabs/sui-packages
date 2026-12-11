module 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::order_set {
    struct OrderSet has key {
        id: 0x2::object::UID,
        account_id: u64,
        market_id: 0x2::object::ID,
        gate_id: 0x2::object::ID,
        bid_ids: vector<u128>,
        ask_ids: vector<u128>,
        refresh_count: u64,
    }

    struct OrderSetCreatedEvent has copy, drop {
        order_set_id: 0x2::object::ID,
        account_id: u64,
        market_id: 0x2::object::ID,
    }

    struct RefreshEvent has copy, drop {
        order_set_id: 0x2::object::ID,
        market_id: 0x2::object::ID,
        account_id: u64,
        seq: u64,
        cancelled_count: u64,
        bids_posted: u64,
        asks_posted: u64,
        skipped_levels: u64,
    }

    struct CancelAllEvent has copy, drop {
        order_set_id: 0x2::object::ID,
        market_id: 0x2::object::ID,
        account_id: u64,
        seq: u64,
        attempted_count: u64,
        cancelled_count: u64,
    }

    fun append_ids(arg0: &mut vector<u128>, arg1: &vector<u128>) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u128>(arg1)) {
            0x1::vector::push_back<u128>(arg0, *0x1::vector::borrow<u128>(arg1, v0));
            v0 = v0 + 1;
        };
    }

    public fun ask_ids(arg0: &OrderSet) : &vector<u128> {
        &arg0.ask_ids
    }

    public fun bid_ids(arg0: &OrderSet) : &vector<u128> {
        &arg0.bid_ids
    }

    public fun cancel_all<T0>(arg0: &mut 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::SeqGate, arg1: &mut OrderSet, arg2: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::cap_vault::AssistantVault, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &0x2::clock::Clock, arg6: u64, arg7: u64, arg8: vector<u128>, arg9: &0x2::tx_context::TxContext) : u64 {
        let v0 = 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg3);
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg4);
        assert!(v0 == arg1.market_id, 300);
        assert!(v1 == arg1.account_id, 301);
        assert!(0x2::object::id<0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::SeqGate>(arg0) == arg1.gate_id, 304);
        0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::check_and_advance_for_cancel(arg0, arg5, v1, v0, arg6, arg7, arg9);
        let v2 = 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::cap_vault::borrow_cap(arg2, 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg4), v1, arg9);
        let v3 = vector[];
        let v4 = &mut v3;
        append_ids(v4, &arg1.bid_ids);
        let v5 = &mut v3;
        append_ids(v5, &arg1.ask_ids);
        let v6 = &mut v3;
        append_ids(v6, &arg8);
        let v7 = 0x1::vector::length<u128>(&v3);
        let v8 = 0;
        if (v7 > 0) {
            let v9 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg3, v2, arg4, &v3);
            let v10 = 0;
            while (v10 < 0x1::vector::length<bool>(&v9)) {
                if (*0x1::vector::borrow<bool>(&v9, v10)) {
                    v8 = v8 + 1;
                };
                v10 = v10 + 1;
            };
        };
        arg1.bid_ids = vector[];
        arg1.ask_ids = vector[];
        let v11 = CancelAllEvent{
            order_set_id    : 0x2::object::id<OrderSet>(arg1),
            market_id       : arg1.market_id,
            account_id      : arg1.account_id,
            seq             : arg6,
            attempted_count : v7,
            cancelled_count : v8,
        };
        0x2::event::emit<CancelAllEvent>(v11);
        v8
    }

    public fun clamp_passive() : u8 {
        1
    }

    public fun clamp_skip() : u8 {
        2
    }

    public fun clamp_strict() : u8 {
        0
    }

    public fun create_order_set(arg0: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::AdminCap, arg1: u64, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = OrderSet{
            id            : 0x2::object::new(arg4),
            account_id    : arg1,
            market_id     : arg2,
            gate_id       : arg3,
            bid_ids       : vector[],
            ask_ids       : vector[],
            refresh_count : 0,
        };
        let v1 = OrderSetCreatedEvent{
            order_set_id : 0x2::object::id<OrderSet>(&v0),
            account_id   : arg1,
            market_id    : arg2,
        };
        0x2::event::emit<OrderSetCreatedEvent>(v1);
        0x2::transfer::share_object<OrderSet>(v0);
    }

    fun meets_min_order_usd(arg0: u64, arg1: u64, arg2: u256, arg3: bool) : bool {
        if (arg2 == 0) {
            return true
        };
        arg3 && (arg0 as u256) * (arg1 as u256) >= arg2 || (arg0 as u256) * (arg1 as u256) * 98 / 100 >= arg2
    }

    public fun refresh_count(arg0: &OrderSet) : u64 {
        arg0.refresh_count
    }

    public fun refresh_quotes<T0>(arg0: &mut 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::SeqGate, arg1: &mut OrderSet, arg2: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::cap_vault::AssistantVault, arg3: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg4: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x2::clock::Clock, arg8: u64, arg9: u64, arg10: vector<u64>, arg11: vector<u64>, arg12: vector<bool>, arg13: vector<u64>, arg14: vector<u64>, arg15: vector<bool>, arg16: vector<u128>, arg17: u64, arg18: u8, arg19: &0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(&arg3);
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg4);
        assert!(v0 == arg1.market_id, 300);
        assert!(v1 == arg1.account_id, 301);
        assert!(0x2::object::id<0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::SeqGate>(arg0) == arg1.gate_id, 304);
        assert!(0x1::vector::length<u64>(&arg10) == 0x1::vector::length<u64>(&arg11) && 0x1::vector::length<u64>(&arg10) == 0x1::vector::length<bool>(&arg12), 302);
        assert!(0x1::vector::length<u64>(&arg13) == 0x1::vector::length<u64>(&arg14) && 0x1::vector::length<u64>(&arg13) == 0x1::vector::length<bool>(&arg15), 302);
        let v2 = if (arg18 == 0) {
            true
        } else if (arg18 == 1) {
            true
        } else {
            arg18 == 2
        };
        assert!(v2, 303);
        0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::check_and_advance_strict(arg0, arg7, v1, v0, arg8, arg9, arg19);
        let v3 = 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::cap_vault::borrow_cap(arg2, 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg4), v1, arg19);
        let v4 = vector[];
        let v5 = &mut v4;
        append_ids(v5, &arg1.bid_ids);
        let v6 = &mut v4;
        append_ids(v6, &arg1.ask_ids);
        let v7 = &mut v4;
        append_ids(v7, &arg16);
        let v8 = 0;
        if (!0x1::vector::is_empty<u128>(&v4)) {
            let v9 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(&mut arg3, v3, arg4, &v4);
            let v10 = 0;
            while (v10 < 0x1::vector::length<bool>(&v9)) {
                if (*0x1::vector::borrow<bool>(&v9, v10)) {
                    v8 = v8 + 1;
                };
                v10 = v10 + 1;
            };
        };
        arg1.bid_ids = vector[];
        arg1.ask_ids = vector[];
        let v11 = 0x1::vector::length<u64>(&arg10);
        let v12 = 0x1::vector::length<u64>(&arg13);
        if (v11 == 0 && v12 == 0) {
            arg1.refresh_count = arg1.refresh_count + 1;
            let v13 = RefreshEvent{
                order_set_id    : 0x2::object::id<OrderSet>(arg1),
                market_id       : arg1.market_id,
                account_id      : arg1.account_id,
                seq             : arg8,
                cancelled_count : v8,
                bids_posted     : 0,
                asks_posted     : 0,
                skipped_levels  : 0,
            };
            0x2::event::emit<RefreshEvent>(v13);
            return arg3
        };
        let v14 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(&arg3, true);
        let v15 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(&arg3, false);
        let v16 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(&arg3);
        let v17 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::tick_size(v16);
        let v18 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v16);
        let v19 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::min_order_usd_value(v16);
        let v20 = vector[];
        let v21 = vector[];
        let v22 = vector[];
        let v23 = 0;
        let v24 = v23;
        let v25 = 0;
        let v26 = 0;
        let v27 = 0;
        while (v26 < v11) {
            let v28 = *0x1::vector::borrow<bool>(&arg12, v26);
            let v29 = *0x1::vector::borrow<u64>(&arg10, v26) / v17 * v17;
            let v30 = v29;
            let v31 = *0x1::vector::borrow<u64>(&arg11, v26) / v18 * v18;
            let v32 = v29 > 0 && v31 >= v18;
            let v33 = v32;
            if (v32 && 0x1::option::is_some<u64>(&v14)) {
                let v34 = *0x1::option::borrow<u64>(&v14);
                if (v29 >= v34) {
                    if (arg18 == 2) {
                        v33 = false;
                    } else if (arg18 == 1) {
                        let v35 = (v27 + 1) * v17;
                        if (v34 > v35) {
                            let v36 = (v34 - v35) / v17 * v17;
                            v30 = v36;
                            v27 = v27 + 1;
                            if (v36 == 0) {
                                v33 = false;
                            };
                        } else {
                            v33 = false;
                        };
                    };
                };
            };
            if (v33 && !meets_min_order_usd(v31, v30, v19, v28)) {
                v33 = false;
            };
            if (v33) {
                if (v30 > v23) {
                    v24 = v30;
                };
                0x1::vector::push_back<u64>(&mut v20, v30);
                0x1::vector::push_back<u64>(&mut v21, v31);
                0x1::vector::push_back<bool>(&mut v22, v28);
            } else {
                v25 = v25 + 1;
            };
            v26 = v26 + 1;
        };
        let v37 = if (0x1::option::is_some<u64>(&v15)) {
            let v38 = *0x1::option::borrow<u64>(&v15);
            if (v24 > v38) {
                0x1::option::some<u64>(v24)
            } else {
                0x1::option::some<u64>(v38)
            }
        } else if (v24 > 0) {
            0x1::option::some<u64>(v24)
        } else {
            0x1::option::none<u64>()
        };
        let v39 = v37;
        let v40 = vector[];
        let v41 = vector[];
        let v42 = vector[];
        let v43 = 0;
        let v44 = 0;
        while (v43 < v12) {
            let v45 = *0x1::vector::borrow<bool>(&arg15, v43);
            let v46 = ((((*0x1::vector::borrow<u64>(&arg13, v43) as u128) + (v17 as u128) - 1) / (v17 as u128) * (v17 as u128)) as u64);
            let v47 = v46;
            let v48 = *0x1::vector::borrow<u64>(&arg14, v43) / v18 * v18;
            let v49 = v46 > 0 && v48 >= v18;
            let v50 = v49;
            if (v49 && 0x1::option::is_some<u64>(&v39)) {
                let v51 = *0x1::option::borrow<u64>(&v39);
                if (v46 <= v51) {
                    if (arg18 == 2) {
                        v50 = false;
                    } else if (arg18 == 1) {
                        v47 = ((((v51 as u128) + (((v44 + 1) * v17) as u128) + (v17 as u128) - 1) / (v17 as u128) * (v17 as u128)) as u64);
                        v44 = v44 + 1;
                    };
                };
            };
            if (v50 && !meets_min_order_usd(v48, v47, v19, v45)) {
                v50 = false;
            };
            if (v50) {
                0x1::vector::push_back<u64>(&mut v40, v47);
                0x1::vector::push_back<u64>(&mut v41, v48);
                0x1::vector::push_back<bool>(&mut v42, v45);
            } else {
                v25 = v25 + 1;
            };
            v43 = v43 + 1;
        };
        if (0x1::vector::is_empty<u64>(&v20) && 0x1::vector::is_empty<u64>(&v40)) {
            arg1.refresh_count = arg1.refresh_count + 1;
            let v52 = RefreshEvent{
                order_set_id    : 0x2::object::id<OrderSet>(arg1),
                market_id       : arg1.market_id,
                account_id      : arg1.account_id,
                seq             : arg8,
                cancelled_count : v8,
                bids_posted     : 0,
                asks_posted     : 0,
                skipped_levels  : v25,
            };
            0x2::event::emit<RefreshEvent>(v52);
            return arg3
        };
        let v53 = if (arg17 > 0) {
            0x1::option::some<u64>(arg17)
        } else {
            0x1::option::none<u64>()
        };
        let v54 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(arg3, v3, arg4, arg5, arg6, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg7, arg19);
        let v55 = 0;
        while (v55 < 0x1::vector::length<u64>(&v20)) {
            let v56 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v54, false, *0x1::vector::borrow<u64>(&v21, v55), *0x1::vector::borrow<u64>(&v20, v55), 2, 0x1::option::none<u64>(), *0x1::vector::borrow<bool>(&v22, v55), v53);
            if (0x1::option::is_some<u128>(&v56)) {
                0x1::vector::push_back<u128>(&mut arg1.bid_ids, 0x1::option::destroy_some<u128>(v56));
            };
            v55 = v55 + 1;
        };
        let v57 = 0;
        while (v57 < 0x1::vector::length<u64>(&v40)) {
            let v58 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v54, true, *0x1::vector::borrow<u64>(&v41, v57), *0x1::vector::borrow<u64>(&v40, v57), 2, 0x1::option::none<u64>(), *0x1::vector::borrow<bool>(&v42, v57), v53);
            if (0x1::option::is_some<u128>(&v58)) {
                0x1::vector::push_back<u128>(&mut arg1.ask_ids, 0x1::option::destroy_some<u128>(v58));
            };
            v57 = v57 + 1;
        };
        let (v59, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, 0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::ASSISTANT>(v54, v3, arg4, true, false);
        arg1.refresh_count = arg1.refresh_count + 1;
        let v61 = RefreshEvent{
            order_set_id    : 0x2::object::id<OrderSet>(arg1),
            market_id       : arg1.market_id,
            account_id      : arg1.account_id,
            seq             : arg8,
            cancelled_count : v8,
            bids_posted     : 0x1::vector::length<u128>(&arg1.bid_ids),
            asks_posted     : 0x1::vector::length<u128>(&arg1.ask_ids),
            skipped_levels  : v25,
        };
        0x2::event::emit<RefreshEvent>(v61);
        v59
    }

    public fun refresh_quotes_and_share<T0>(arg0: &mut 0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::seq_gate::SeqGate, arg1: &mut OrderSet, arg2: &0x5adcb0f3498e7eeb70c58d8c4dd2ae5c7e080dca56b35cf7d9c111c91b0e1c05::cap_vault::AssistantVault, arg3: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg4: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x2::clock::Clock, arg8: u64, arg9: u64, arg10: vector<u64>, arg11: vector<u64>, arg12: vector<bool>, arg13: vector<u64>, arg14: vector<u64>, arg15: vector<bool>, arg16: vector<u128>, arg17: u64, arg18: u8, arg19: &0x2::tx_context::TxContext) {
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::share<T0>(refresh_quotes<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19));
    }

    // decompiled from Move bytecode v7
}

