module 0x5d26bc31305eade7160a23c2b8e63cd27680177550d7a794634953c6fc56ec7c::order_set {
    struct OrderSet has key {
        id: 0x2::object::UID,
        account: 0x2::object::ID,
        market: 0x2::object::ID,
        order_ids: vector<u128>,
    }

    struct InventorySkew has drop {
        midpoint: u256,
        half_spread: u256,
        full_pressure_base: u256,
        max_skew_fraction: u256,
        base_before: u256,
    }

    struct Refresh has drop {
        tick: u64,
        bid: u64,
        ask: u64,
        maker_bid: 0x1::option::Option<u64>,
        maker_ask: 0x1::option::Option<u64>,
        ioc_price: 0x1::option::Option<u64>,
        ioc_is_ask: bool,
    }

    fun assert_no_orders(arg0: &0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::Position) {
        assert!(0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::pending_order_count(arg0) == 0, 2);
    }

    fun can_reduce(arg0: u256, arg1: bool) : bool {
        arg0 != 0 && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg0) != arg1
    }

    public fun create<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        assert_no_orders(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1)));
        let v0 = OrderSet{
            id        : 0x2::object::new(arg2),
            account   : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg1),
            market    : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg0),
            order_ids : vector[],
        };
        0x2::transfer::share_object<OrderSet>(v0);
    }

    fun crosses(arg0: bool, arg1: u64, arg2: u64) : bool {
        arg0 && arg1 <= arg2 || arg1 >= arg2
    }

    fun eligible_base<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: u256, arg2: &vector<u64>, arg3: &vector<u64>, arg4: u64, arg5: bool, arg6: bool) : 0x1::option::Option<u256> {
        if (side_eligible<T0>(arg0, arg1, false, arg2, arg4, arg5) || side_eligible<T0>(arg0, arg1, true, arg3, arg4, arg6)) {
            0x1::option::some<u256>(arg1)
        } else {
            0x1::option::none<u256>()
        }
    }

    fun execute_refresh<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: Refresh, arg7: u64, arg8: u64, arg9: 0x1::option::Option<InventorySkew>, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, T1>(arg1, arg2, arg3, arg4, arg5, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg13, arg14);
        if (0x1::option::is_some<u64>(&arg6.ioc_price)) {
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v0, arg6.ioc_is_ask, arg8, 0x1::option::destroy_some<u64>(arg6.ioc_price), 3, 0x1::option::none<u64>(), false, 0x1::option::some<u64>(arg11));
            let v1 = arg6.tick;
            let v2 = arg6.ask;
            let v3 = arg6.bid;
            if (0x1::option::is_some<InventorySkew>(&arg9)) {
                let v4 = 0x1::option::borrow<InventorySkew>(&arg9);
                if (v4.max_skew_fraction != 0) {
                    let v5 = if (arg6.ioc_is_ask) {
                        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::base_filled_ask(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::summary<T0>(&v0))
                    } else {
                        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::base_filled_bid(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::summary<T0>(&v0))
                    };
                    if (v5 != 0) {
                        let v6 = if (arg6.ioc_is_ask) {
                            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(v4.base_before, v5)
                        } else {
                            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v4.base_before, v5)
                        };
                        let (v7, v8) = maker_targets(inventory_midpoint(v4, v6), v4.half_spread, v1);
                        v2 = v8;
                        v3 = v7;
                    };
                };
            };
            if (v3 == 0) {
                arg6.maker_bid = 0x1::option::none<u64>();
            } else if (v3 != arg6.bid || !arg6.ioc_is_ask && 0x1::option::is_none<u64>(&arg6.maker_bid)) {
                let v9 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::clearing_house<T0>(&v0), true);
                arg6.maker_bid = refresh_maker_price(false, v3, &v9, v1, arg10);
            };
            if (v2 == 0) {
                arg6.maker_ask = 0x1::option::none<u64>();
            } else if (v2 != arg6.ask || arg6.ioc_is_ask && 0x1::option::is_none<u64>(&arg6.maker_ask)) {
                let v10 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::clearing_house<T0>(&v0), false);
                arg6.maker_ask = refresh_maker_price(true, v2, &v10, v1, arg10);
            };
        };
        let v11 = &mut v0;
        post_refresh_maker<T0>(v11, arg0, false, arg6.maker_bid, arg7, arg12);
        let v12 = &mut v0;
        post_refresh_maker<T0>(v12, arg0, true, arg6.maker_ask, arg7, arg12);
        let (v13, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, T1>(v0, arg2, arg3, true, true);
        v13
    }

    fun inventory_midpoint(arg0: &InventorySkew, arg1: u256) : u256 {
        if (arg1 == 0 || arg0.max_skew_fraction == 0) {
            return arg0.midpoint
        };
        let v0 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg1);
        let v1 = if (v0 >= arg0.full_pressure_base) {
            arg0.max_skew_fraction
        } else {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(arg0.max_skew_fraction, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::div(v0, arg0.full_pressure_base))
        };
        if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg1)) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg0.midpoint, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(arg0.midpoint, v1))
        } else {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(arg0.midpoint, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(arg0.midpoint, v1))
        }
    }

    fun maker_targets(arg0: u256, arg1: u256, arg2: u64) : (u64, u64) {
        let v0 = (arg2 as u256) * 1000000000;
        let v1 = ((18446744073709551615 / arg2) as u256);
        let v2 = if (arg0 > arg1) {
            (arg0 - arg1) / v0
        } else {
            0
        };
        let v3 = (arg0 + arg1 + v0 - 1) / v0;
        let v4 = if (v2 <= v1) {
            (v2 as u64) * arg2
        } else {
            0
        };
        let v5 = if (v3 <= v1 && v3 != v2) {
            (v3 as u64) * arg2
        } else {
            0
        };
        (v4, v5)
    }

    fun place_levels<T0>(arg0: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::SessionHotPotato<T0>, arg1: &mut vector<u128>, arg2: u256, arg3: bool, arg4: &vector<u64>, arg5: &vector<u64>, arg6: u64, arg7: bool, arg8: u64) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(arg4)) {
            let v1 = *0x1::vector::borrow<u64>(arg4, v0);
            let v2 = *0x1::vector::borrow<u64>(arg5, v0);
            v0 = v0 + 1;
            if (arg7) {
                let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::summary<T0>(arg0);
                if (!can_reduce(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg2, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::base_filled_bid(v3), 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::base_filled_ask(v3))), arg3)) {
                    return
                };
            };
            if (arg6 == 3 || arg6 == 2) {
                let v4 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::clearing_house<T0>(arg0), !arg3);
                if (!price_eligible(arg3, v1, &v4, arg6)) {
                    continue
                };
            };
            let v5 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(arg0, arg3, v2, v1, arg6, 0x1::option::none<u64>(), arg7, 0x1::option::some<u64>(arg8));
            if (0x1::option::is_some<u128>(&v5)) {
                0x1::vector::push_back<u128>(arg1, 0x1::option::destroy_some<u128>(v5));
            };
        };
    }

    fun place_prepared<T0, T1>(arg0: &mut vector<u128>, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: &vector<u64>, arg8: &vector<u64>, arg9: &vector<u64>, arg10: &vector<u64>, arg11: u64, arg12: bool, arg13: bool, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, T1>(arg1, arg2, arg3, arg4, arg5, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg15, arg16);
        let v1 = &mut v0;
        place_levels<T0>(v1, arg0, arg6, false, arg7, arg8, arg11, arg12, arg14);
        let v2 = &mut v0;
        place_levels<T0>(v2, arg0, arg6, true, arg9, arg10, arg11, arg13, arg14);
        let (v3, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, T1>(v0, arg2, arg3, true, true);
        v3
    }

    fun post_refresh_maker<T0>(arg0: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::SessionHotPotato<T0>, arg1: &mut OrderSet, arg2: bool, arg3: 0x1::option::Option<u64>, arg4: u64, arg5: u64) {
        if (0x1::option::is_none<u64>(&arg3)) {
            return
        };
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(arg0, arg2, arg4, 0x1::option::destroy_some<u64>(arg3), 2, 0x1::option::none<u64>(), false, 0x1::option::some<u64>(arg5));
        if (0x1::option::is_some<u128>(&v0)) {
            0x1::vector::push_back<u128>(&mut arg1.order_ids, 0x1::option::destroy_some<u128>(v0));
        };
    }

    fun prepare<T0, T1>(arg0: &mut OrderSet, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &vector<u64>, arg5: &vector<u64>, arg6: &vector<u64>, arg7: &vector<u64>, arg8: u64, arg9: bool, arg10: bool, arg11: u64, arg12: &0x2::clock::Clock) : 0x1::option::Option<u256> {
        validate_order_set<T0>(arg0, arg1, arg3);
        validate_levels(arg4, arg5, arg6, arg7);
        if (arg11 <= 0x2::clock::timestamp_ms(arg12)) {
            let v0 = vector[];
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg1, arg2, arg3, &v0);
            return 0x1::option::none<u256>()
        };
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg1, arg2, arg3, &arg0.order_ids);
        prepare_cancelled_replacement<T0>(arg0, arg1, arg3, arg4, arg6, arg8, arg9, arg10)
    }

    fun prepare_cancelled_replacement<T0>(arg0: &mut OrderSet, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &vector<u64>, arg4: &vector<u64>, arg5: u64, arg6: bool, arg7: bool) : 0x1::option::Option<u256> {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg1, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg2));
        assert_no_orders(v0);
        let (v1, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(v0);
        arg0.order_ids = vector[];
        eligible_base<T0>(arg1, v1, arg3, arg4, arg5, arg6, arg7)
    }

    fun prepare_refresh<T0, T1>(arg0: &mut OrderSet, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: u256, arg5: u256, arg6: u64, arg7: u64, arg8: &mut 0x1::option::Option<InventorySkew>, arg9: u256, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock) : 0x1::option::Option<Refresh> {
        validate_order_set<T0>(arg0, arg1, arg3);
        let v0 = 0x2::clock::timestamp_ms(arg13);
        if (arg12 <= v0) {
            let v1 = vector[];
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg1, arg2, arg3, &v1);
            return 0x1::option::none<Refresh>()
        };
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(arg1);
        let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::tick_size(v2);
        let v4 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v2);
        assert!(arg6 > 0 && arg6 % v4 == 0, 4);
        assert!(arg7 == arg6 || arg7 % v4 == 0, 4);
        let v5 = if (arg7 > 0 && arg11 > v0) {
            0x1::option::some<u256>(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg9, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::taker_fee(v2)))
        } else {
            0x1::option::none<u256>()
        };
        let v6 = v5;
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg1, arg2, arg3, &arg0.order_ids);
        let v7 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg1, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg3));
        assert_no_orders(v7);
        arg0.order_ids = vector[];
        let v8 = if (0x1::option::is_some<InventorySkew>(arg8)) {
            let v9 = 0x1::option::borrow_mut<InventorySkew>(arg8);
            let v10 = if (v9.full_pressure_base > 0) {
                if (!0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v9.full_pressure_base)) {
                    v9.max_skew_fraction < 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::one()
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v10, 4);
            let (v11, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(v7);
            v9.base_before = v11;
            inventory_midpoint(v9, v11)
        } else {
            arg4
        };
        let (v13, v14) = refresh_targets(v8, arg5, v3);
        let v15 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(arg1, false);
        let v16 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(arg1, true);
        let (v17, v18) = if (0x1::option::is_some<u256>(&v6)) {
            refresh_ioc(v8, 0x1::option::destroy_some<u256>(v6), v3, &v15, &v16)
        } else {
            (0x1::option::none<u64>(), false)
        };
        let v19 = v17;
        let v20 = 0x1::option::is_some<u64>(&v19);
        let v21 = v20 && !v18;
        let v22 = v20 && v18;
        let v23 = arg10 && !v21;
        let v24 = refresh_maker_price(false, v13, &v16, v3, v23);
        let v25 = arg10 && !v22;
        let v26 = refresh_maker_price(true, v14, &v15, v3, v25);
        let v27 = if (!v20) {
            if (0x1::option::is_none<u64>(&v24)) {
                0x1::option::is_none<u64>(&v26)
            } else {
                false
            }
        } else {
            false
        };
        if (v27) {
            return 0x1::option::none<Refresh>()
        };
        let v28 = Refresh{
            tick       : v3,
            bid        : v13,
            ask        : v14,
            maker_bid  : v24,
            maker_ask  : v26,
            ioc_price  : v19,
            ioc_is_ask : v18,
        };
        0x1::option::some<Refresh>(v28)
    }

    fun prepare_take<T0, T1>(arg0: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &vector<u64>, arg4: &vector<u64>, arg5: &vector<u64>, arg6: &vector<u64>, arg7: bool, arg8: bool, arg9: u64, arg10: &0x2::clock::Clock) : 0x1::option::Option<u256> {
        validate_levels(arg3, arg4, arg5, arg6);
        let v0 = vector[];
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::try_cancel_orders<T0, T1>(arg0, arg1, arg2, &v0);
        if (arg9 <= 0x2::clock::timestamp_ms(arg10)) {
            return 0x1::option::none<u256>()
        };
        let (v1, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg2)));
        eligible_base<T0>(arg0, v1, arg3, arg5, 3, arg7, arg8)
    }

    fun price_eligible(arg0: bool, arg1: u64, arg2: &0x1::option::Option<u64>, arg3: u64) : bool {
        if (0x1::option::is_none<u64>(arg2)) {
            return arg3 == 2
        };
        arg3 == 2 && !crosses(arg0, arg1, *0x1::option::borrow<u64>(arg2)) || crosses(arg0, arg1, *0x1::option::borrow<u64>(arg2))
    }

    public fun refresh<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: u256, arg8: u64, arg9: u256, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = 0x1::option::none<InventorySkew>();
        let v1 = &mut arg1;
        let v2 = &mut v0;
        let v3 = prepare_refresh<T0, T1>(arg0, v1, arg2, arg3, arg6, arg7, arg8, arg8, v2, arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<Refresh>(&v3)) {
            return arg1
        };
        execute_refresh<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<Refresh>(v3), arg8, arg8, v0, arg10, arg11, arg12, arg13, arg14)
    }

    fun refresh_ioc(arg0: u256, arg1: u256, arg2: u64, arg3: &0x1::option::Option<u64>, arg4: &0x1::option::Option<u64>) : (0x1::option::Option<u64>, bool) {
        let v0 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::one();
        assert!(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::less_than(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::neg(v0), arg1) && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::less_than(arg1, v0), 4);
        let v1 = arg0 * 1000000000;
        let v2 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v0, arg1) * (arg2 as u256);
        let v3 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(v0, arg1) * (arg2 as u256);
        let v4 = if (0x1::option::is_some<u64>(arg4)) {
            let v5 = (arg2 as u256);
            v1 >= v2 * ((*0x1::option::borrow<u64>(arg4) as u256) + v5 - 1) / v5
        } else {
            false
        };
        let v6 = if (0x1::option::is_some<u64>(arg3) && v1 <= v3 * ((*0x1::option::borrow<u64>(arg3) / arg2) as u256)) {
            if (!v4) {
                true
            } else {
                let v7 = (*0x1::option::borrow<u64>(arg3) as u256);
                let v8 = (*0x1::option::borrow<u64>(arg4) as u256);
                arg0 * (v8 + v7) < 2 * v8 * v7 * 1000000000
            }
        } else {
            false
        };
        let (v9, v10) = if (v6) {
            (true, 0x1::option::some<u64>(tick_price(v1, v3, arg2, true)))
        } else {
            let (v11, v12) = if (v4) {
                let v13 = v1 / v2;
                let v14 = ((18446744073709551615 / arg2) as u256);
                let v15 = if (v13 > v14) {
                    v14
                } else {
                    v13
                };
                (0x1::option::some<u64>((v15 as u64) * arg2), false)
            } else {
                (0x1::option::none<u64>(), false)
            };
            (v12, v11)
        };
        (v10, v9)
    }

    fun refresh_maker_price(arg0: bool, arg1: u64, arg2: &0x1::option::Option<u64>, arg3: u64, arg4: bool) : 0x1::option::Option<u64> {
        if (price_eligible(arg0, arg1, arg2, 2)) {
            return 0x1::option::some<u64>(arg1)
        };
        if (!arg4) {
            return 0x1::option::none<u64>()
        };
        let v0 = *0x1::option::borrow<u64>(arg2);
        if (arg0) {
            let v2 = ((v0 as u128) + 2 * (arg3 as u128) - 1) / (arg3 as u128);
            if (v2 <= ((18446744073709551615 / arg3) as u128)) {
                0x1::option::some<u64>((v2 as u64) * arg3)
            } else {
                0x1::option::none<u64>()
            }
        } else if (v0 / arg3 > 1) {
            0x1::option::some<u64>((v0 / arg3 - 1) * arg3)
        } else {
            0x1::option::none<u64>()
        }
    }

    fun refresh_targets(arg0: u256, arg1: u256, arg2: u64) : (u64, u64) {
        assert!(!0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg0) && arg0 > arg1, 4);
        let (v0, v1) = maker_targets(arg0, arg1, arg2);
        assert!(v0 > 0 && v0 < v1, 4);
        (v0, v1)
    }

    public fun refresh_with_inventory<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: u256, arg8: u64, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: bool, arg14: u64, arg15: u64, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = InventorySkew{
            midpoint           : arg6,
            half_spread        : arg7,
            full_pressure_base : arg10,
            max_skew_fraction  : arg11,
            base_before        : 0,
        };
        let v1 = 0x1::option::some<InventorySkew>(v0);
        let v2 = &mut arg1;
        let v3 = &mut v1;
        let v4 = prepare_refresh<T0, T1>(arg0, v2, arg2, arg3, arg6, arg7, arg8, arg9, v3, arg12, arg13, arg14, arg15, arg16);
        if (0x1::option::is_none<Refresh>(&v4)) {
            return arg1
        };
        execute_refresh<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<Refresh>(v4), arg8, arg9, v1, arg13, arg14, arg15, arg16, arg17)
    }

    public fun refresh_with_inventory_and_oracle<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: u256, arg8: u64, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: bool, arg14: u64, arg15: u64, arg16: &0x2::clock::Clock, arg17: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg18: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg19: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg20: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg21: vector<u8>, arg22: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = InventorySkew{
            midpoint           : arg6,
            half_spread        : arg7,
            full_pressure_base : arg10,
            max_skew_fraction  : arg11,
            base_before        : 0,
        };
        let v1 = 0x1::option::some<InventorySkew>(v0);
        let v2 = &mut arg1;
        let v3 = &mut v1;
        let v4 = prepare_refresh<T0, T1>(arg0, v2, arg2, arg3, arg6, arg7, arg8, arg9, v3, arg12, arg13, arg14, arg15, arg16);
        if (0x1::option::is_none<Refresh>(&v4)) {
            return arg1
        };
        update_oracle_if_due<T0>(&arg1, arg4, arg17, arg18, arg19, arg20, arg21, arg16);
        execute_refresh<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<Refresh>(v4), arg8, arg9, v1, arg13, arg14, arg15, arg16, arg22)
    }

    public fun refresh_with_oracle<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: u256, arg8: u64, arg9: u256, arg10: bool, arg11: u64, arg12: u64, arg13: &0x2::clock::Clock, arg14: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg15: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg16: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg17: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg18: vector<u8>, arg19: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = 0x1::option::none<InventorySkew>();
        let v1 = &mut arg1;
        let v2 = &mut v0;
        let v3 = prepare_refresh<T0, T1>(arg0, v1, arg2, arg3, arg6, arg7, arg8, arg8, v2, arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<Refresh>(&v3)) {
            return arg1
        };
        update_oracle_if_due<T0>(&arg1, arg4, arg14, arg15, arg16, arg17, arg18, arg13);
        execute_refresh<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<Refresh>(v3), arg8, arg8, v0, arg10, arg11, arg12, arg13, arg19)
    }

    public fun replace<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: vector<u64>, arg11: u64, arg12: bool, arg13: bool, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg1;
        let v1 = prepare<T0, T1>(arg0, v0, arg2, arg3, &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg1
        };
        let v2 = &mut arg0.order_ids;
        place_prepared<T0, T1>(v2, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<u256>(v1), &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15, arg16)
    }

    public fun replace_with_oracle<T0, T1>(arg0: &mut OrderSet, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: u256, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: vector<u64>, arg11: u64, arg12: bool, arg13: bool, arg14: u64, arg15: &0x2::clock::Clock, arg16: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg17: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg18: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg19: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg20: vector<u8>, arg21: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg1;
        let v1 = prepare<T0, T1>(arg0, v0, arg2, arg3, &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg1
        };
        update_oracle_if_due<T0>(&arg1, arg4, arg16, arg17, arg18, arg19, arg20, arg15);
        let v2 = &mut arg0.order_ids;
        place_prepared<T0, T1>(v2, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<u256>(v1), &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15, arg21)
    }

    fun side_eligible<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: u256, arg2: bool, arg3: &vector<u64>, arg4: u64, arg5: bool) : bool {
        if (0x1::vector::is_empty<u64>(arg3) || arg5 && !can_reduce(arg1, arg2)) {
            return false
        };
        if (arg4 != 3 && arg4 != 2) {
            return true
        };
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(arg0, !arg2);
        if (0x1::option::is_none<u64>(&v0)) {
            return arg4 == 2
        };
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(arg3)) {
            if (price_eligible(arg2, *0x1::vector::borrow<u64>(arg3, v1), &v0, arg4)) {
                return true
            };
            v1 = v1 + 1;
        };
        false
    }

    public fun take<T0, T1>(arg0: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u256, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg0;
        let v1 = prepare_take<T0, T1>(v0, arg1, arg2, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg0
        };
        let v2 = vector[];
        let v3 = &mut v2;
        place_prepared<T0, T1>(v3, arg0, arg1, arg2, arg3, arg4, 0x1::option::destroy_some<u256>(v1), &arg6, &arg7, &arg8, &arg9, 3, arg10, arg11, arg12, arg13, arg14)
    }

    public fun take_affordable<T0, T1>(arg0: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u256, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg0;
        let v1 = prepare_take<T0, T1>(v0, arg1, arg2, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg0
        };
        take_funded_levels<T0, T1>(arg0, arg1, arg2, arg3, arg4, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13, arg14)
    }

    public fun take_affordable_with_oracle<T0, T1>(arg0: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u256, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg15: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg16: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg17: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg18: vector<u8>, arg19: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg0;
        let v1 = prepare_take<T0, T1>(v0, arg1, arg2, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg0
        };
        update_oracle_if_due<T0>(&arg0, arg3, arg14, arg15, arg16, arg17, arg18, arg13);
        take_funded_levels<T0, T1>(arg0, arg1, arg2, arg3, arg4, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13, arg19)
    }

    fun take_funded_levels<T0, T1>(arg0: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &vector<u64>, arg6: &vector<u64>, arg7: &vector<u64>, arg8: &vector<u64>, arg9: bool, arg10: bool, arg11: u64, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::update_funding<T0>(&mut arg0, arg3, arg12);
        0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::settle_position_funding<T0>(&mut arg0, arg4, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg2), arg12);
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(arg5) + 0x1::vector::length<u64>(arg7)) {
            let v1 = v0 >= 0x1::vector::length<u64>(arg5);
            let (v2, v3, v4) = if (v1) {
                let v5 = v0 - 0x1::vector::length<u64>(arg5);
                (*0x1::vector::borrow<u64>(arg7, v5), *0x1::vector::borrow<u64>(arg8, v5), arg10)
            } else {
                let v3 = *0x1::vector::borrow<u64>(arg6, v0);
                let v2 = *0x1::vector::borrow<u64>(arg5, v0);
                (v2, v3, arg9)
            };
            v0 = v0 + 1;
            let v6 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::best_price_u64<T0>(&arg0, !v1);
            if (0x1::option::is_none<u64>(&v6) || !crosses(v1, v2, *0x1::option::borrow<u64>(&v6))) {
                continue
            };
            let (v7, v8) = 0x5d26bc31305eade7160a23c2b8e63cd27680177550d7a794634953c6fc56ec7c::affordability::size<T0>(&arg0, arg2, arg3, arg4, v1, v2, 0x1::option::destroy_some<u64>(v6), v3, v4, arg12, arg13);
            if (v7 == 0) {
                continue
            };
            let v9 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::start_session<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg12, arg13);
            0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::place_limit_order<T0>(&mut v9, v1, v7, v2, 3, 0x1::option::none<u64>(), v4, 0x1::option::some<u64>(arg11));
            let (v10, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::end_session<T0, T1>(v9, arg1, arg2, v8, true);
            arg0 = v10;
        };
        arg0
    }

    public fun take_with_oracle<T0, T1>(arg0: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::authority::ACCOUNT, T1>, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg3: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u256, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg15: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg16: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg17: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg18: vector<u8>, arg19: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg0;
        let v1 = prepare_take<T0, T1>(v0, arg1, arg2, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg0
        };
        update_oracle_if_due<T0>(&arg0, arg3, arg14, arg15, arg16, arg17, arg18, arg13);
        let v2 = vector[];
        let v3 = &mut v2;
        place_prepared<T0, T1>(v3, arg0, arg1, arg2, arg3, arg4, 0x1::option::destroy_some<u256>(v1), &arg6, &arg7, &arg8, &arg9, 3, arg10, arg11, arg12, arg13, arg19)
    }

    fun tick_price(arg0: u256, arg1: u256, arg2: u64, arg3: bool) : u64 {
        let v0 = if (arg3) {
            (arg0 + arg1 - 1) / arg1
        } else {
            arg0 / arg1
        };
        ((v0 * (arg2 as u256)) as u64)
    }

    fun update_oracle_if_due<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg2: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg4: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg6: vector<u8>, arg7: &0x2::clock::Clock) {
        let (v0, _) = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::twap_last_upd_ms(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_state<T0>(arg0));
        let v2 = 0x2::clock::timestamp_ms(arg7);
        if (v2 >= v0 && v2 - v0 >= 57000) {
            0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::price_feed_storage::update_price_feed(arg2, arg3, arg1, arg4, arg5, arg6, arg7);
        };
    }

    fun validate_levels(arg0: &vector<u64>, arg1: &vector<u64>, arg2: &vector<u64>, arg3: &vector<u64>) {
        assert!(0x1::vector::length<u64>(arg0) == 0x1::vector::length<u64>(arg1) && 0x1::vector::length<u64>(arg2) == 0x1::vector::length<u64>(arg3), 3);
    }

    fun validate_order_set<T0>(arg0: &OrderSet, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>) {
        assert!(arg0.account == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>>(arg2), 0);
        assert!(arg0.market == 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg1), 1);
    }

    fun vault_place_prepared<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: &mut vector<u128>, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg4: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: u256, arg8: &vector<u64>, arg9: &vector<u64>, arg10: &vector<u64>, arg11: &vector<u64>, arg12: u64, arg13: bool, arg14: bool, arg15: u64, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::interface::start_perpetuals_session<T1, T0, T2>(arg0, arg3, arg4, arg2, arg5, arg6, 0x1::option::none<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::IntegratorInfo>(), arg16, arg17);
        let v1 = &mut v0;
        place_levels<T0>(v1, arg1, arg7, false, arg8, arg9, arg12, arg13, arg15);
        let v2 = &mut v0;
        place_levels<T0>(v2, arg1, arg7, true, arg10, arg11, arg12, arg14, arg15);
        0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::interface::end_perpetuals_session<T1, T0, T2>(arg0, arg3, arg4, v0, true, true)
    }

    fun vault_prepare<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: &mut OrderSet, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &vector<u64>, arg6: &vector<u64>, arg7: &vector<u64>, arg8: &vector<u64>, arg9: u64, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock) : 0x1::option::Option<u256> {
        validate_order_set<T0>(arg1, arg2, arg4);
        validate_levels(arg5, arg6, arg7, arg8);
        if (arg12 <= 0x2::clock::timestamp_ms(arg13)) {
            let v0 = vector[];
            0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::interface::try_cancel_orders<T1, T0, T2>(arg0, arg3, arg4, arg2, &v0, arg13);
            return 0x1::option::none<u256>()
        };
        0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::interface::try_cancel_orders<T1, T0, T2>(arg0, arg3, arg4, arg2, &arg1.order_ids, arg13);
        prepare_cancelled_replacement<T0>(arg1, arg2, arg4, arg5, arg7, arg9, arg10, arg11)
    }

    fun vault_prepare_take<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &vector<u64>, arg5: &vector<u64>, arg6: &vector<u64>, arg7: &vector<u64>, arg8: bool, arg9: bool, arg10: u64, arg11: &0x2::clock::Clock) : 0x1::option::Option<u256> {
        validate_levels(arg4, arg5, arg6, arg7);
        let v0 = vector[];
        0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::interface::try_cancel_orders<T1, T0, T2>(arg0, arg2, arg3, arg1, &v0, arg11);
        if (arg10 <= 0x2::clock::timestamp_ms(arg11)) {
            return 0x1::option::none<u256>()
        };
        let (v1, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg1, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg3)));
        eligible_base<T0>(arg1, v1, arg4, arg6, 3, arg8, arg9)
    }

    public fun vault_replace<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: &mut OrderSet, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg4: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: vector<u64>, arg11: u64, arg12: bool, arg13: bool, arg14: u64, arg15: &0x2::clock::Clock, arg16: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg2;
        let v1 = vault_prepare<T0, T1, T2>(arg0, arg1, v0, arg3, arg4, &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg2
        };
        let v2 = &mut arg1.order_ids;
        vault_place_prepared<T0, T1, T2>(arg0, v2, arg2, arg3, arg4, arg5, arg6, 0x1::option::destroy_some<u256>(v1), &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15, arg16)
    }

    public fun vault_replace_with_oracle<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: &mut OrderSet, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg3: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg4: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg5: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: vector<u64>, arg11: u64, arg12: bool, arg13: bool, arg14: u64, arg15: &0x2::clock::Clock, arg16: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg17: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg18: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg19: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg20: vector<u8>, arg21: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg2;
        let v1 = vault_prepare<T0, T1, T2>(arg0, arg1, v0, arg3, arg4, &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg2
        };
        update_oracle_if_due<T0>(&arg2, arg5, arg16, arg17, arg18, arg19, arg20, arg15);
        let v2 = &mut arg1.order_ids;
        vault_place_prepared<T0, T1, T2>(arg0, v2, arg2, arg3, arg4, arg5, arg6, 0x1::option::destroy_some<u256>(v1), &arg7, &arg8, &arg9, &arg10, arg11, arg12, arg13, arg14, arg15, arg21)
    }

    public fun vault_take<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg1;
        let v1 = vault_prepare_take<T0, T1, T2>(arg0, v0, arg2, arg3, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg1
        };
        let v2 = vector[];
        let v3 = &mut v2;
        vault_place_prepared<T0, T1, T2>(arg0, v3, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<u256>(v1), &arg6, &arg7, &arg8, &arg9, 3, arg10, arg11, arg12, arg13, arg14)
    }

    public fun vault_take_with_oracle<T0, T1, T2>(arg0: &mut 0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::vault::Vault<T1, T0>, arg1: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg2: &0x4e2df80a5e2fd0392878298c51ce15164222111ccea05504b9291b158f552677::authority::AuthorityCap<0xbab1b714c5533a46ee27a9c124d6f9281ca54831fc288d4d0c133dae3a57254a::authority::VAULT<T1>, T2>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg4: &mut 0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: vector<u64>, arg7: vector<u64>, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: bool, arg12: u64, arg13: &0x2::clock::Clock, arg14: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::source::Source<0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::source::PYTH_LAZER>, arg15: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::config::Config, arg16: &mut 0xa5428da682b4fad53e40f73dc07b547e33be078ec1c5d4a4378d6a316f0d9104::feed_info_object::FeedInfoObject, arg17: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::state::State, arg18: vector<u8>, arg19: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0> {
        let v0 = &mut arg1;
        let v1 = vault_prepare_take<T0, T1, T2>(arg0, v0, arg2, arg3, &arg6, &arg7, &arg8, &arg9, arg10, arg11, arg12, arg13);
        if (0x1::option::is_none<u256>(&v1)) {
            return arg1
        };
        update_oracle_if_due<T0>(&arg1, arg4, arg14, arg15, arg16, arg17, arg18, arg13);
        let v2 = vector[];
        let v3 = &mut v2;
        vault_place_prepared<T0, T1, T2>(arg0, v3, arg1, arg2, arg3, arg4, arg5, 0x1::option::destroy_some<u256>(v1), &arg6, &arg7, &arg8, &arg9, 3, arg10, arg11, arg12, arg13, arg19)
    }

    // decompiled from Move bytecode v7
}

