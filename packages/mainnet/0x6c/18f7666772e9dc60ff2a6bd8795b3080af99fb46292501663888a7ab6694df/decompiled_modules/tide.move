module 0x6cfa61966e5268f99ad5bb8782c36249c1386f3f1bc48e0b3ef4317edefde93c::tide {
    struct Layer has copy, drop {
        price: u128,
        depth: u64,
        filled: u64,
    }

    struct TimePoint has copy, drop {
        offset_ms: u32,
        slippage_bps: u16,
    }

    struct FillPoint has copy, drop {
        amount_base: u64,
        start_ms: u32,
        slippage_bps: u16,
    }

    struct Curve has copy, drop {
        time_points: vector<TimePoint>,
        fill_points: vector<FillPoint>,
        max_total_slippage_bps: u16,
    }

    struct Entry has copy, drop {
        quote_hash: vector<u8>,
        layers: vector<Layer>,
        slippage: Curve,
        signed_at_ms: u64,
        sig_expiry_ms: u64,
        fill_or_kill: bool,
        min_fill: u64,
        signer_policy_version: u64,
        inventory_version: u64,
        cumulative_filled_in: u64,
        total_depth: u64,
        cancelled: bool,
    }

    fun active_bps(arg0: &FillPoint, arg1: u64) : u64 {
        if (arg1 >= (arg0.start_ms as u64)) {
            (arg0.slippage_bps as u64)
        } else {
            0
        }
    }

    fun applied_bps(arg0: &Curve, arg1: u64, arg2: u64, arg3: u64) : u64 {
        let v0 = (arg1 as u256) + (arg2 as u256);
        let v1 = v0;
        if (v0 > (arg0.max_total_slippage_bps as u256)) {
            v1 = (arg0.max_total_slippage_bps as u256);
        };
        if (v1 > (arg3 as u256)) {
            v1 = (arg3 as u256);
        };
        (v1 as u64)
    }

    fun chunk_amount(arg0: u64, arg1: u64) : u64 {
        if (arg0 == 0 || arg0 >= arg1) {
            arg1
        } else {
            arg0
        }
    }

    fun decode_entry_v2(arg0: vector<u8>) : Entry {
        let v0 = 0x2::bcs::new(arg0);
        let v1 = 0x1::vector::empty<Layer>();
        let v2 = 0;
        while (v2 < 0x2::bcs::peel_vec_length(&mut v0)) {
            let v3 = Layer{
                price  : 0x2::bcs::peel_u128(&mut v0),
                depth  : 0x2::bcs::peel_u64(&mut v0),
                filled : 0x2::bcs::peel_u64(&mut v0),
            };
            0x1::vector::push_back<Layer>(&mut v1, v3);
            v2 = v2 + 1;
        };
        let v4 = 0x1::vector::empty<TimePoint>();
        v2 = 0;
        while (v2 < 0x2::bcs::peel_vec_length(&mut v0)) {
            let v5 = TimePoint{
                offset_ms    : 0x2::bcs::peel_u32(&mut v0),
                slippage_bps : 0x2::bcs::peel_u16(&mut v0),
            };
            0x1::vector::push_back<TimePoint>(&mut v4, v5);
            v2 = v2 + 1;
        };
        let v6 = 0x1::vector::empty<FillPoint>();
        v2 = 0;
        while (v2 < 0x2::bcs::peel_vec_length(&mut v0)) {
            let v7 = FillPoint{
                amount_base  : 0x2::bcs::peel_u64(&mut v0),
                start_ms     : 0x2::bcs::peel_u32(&mut v0),
                slippage_bps : 0x2::bcs::peel_u16(&mut v0),
            };
            0x1::vector::push_back<FillPoint>(&mut v6, v7);
            v2 = v2 + 1;
        };
        let v8 = Curve{
            time_points            : v4,
            fill_points            : v6,
            max_total_slippage_bps : 0x2::bcs::peel_u16(&mut v0),
        };
        Entry{
            quote_hash            : 0x2::bcs::peel_vec_u8(&mut v0),
            layers                : v1,
            slippage              : v8,
            signed_at_ms          : 0x2::bcs::peel_u64(&mut v0),
            sig_expiry_ms         : 0x2::bcs::peel_u64(&mut v0),
            fill_or_kill          : 0x2::bcs::peel_bool(&mut v0),
            min_fill              : 0x2::bcs::peel_u64(&mut v0),
            signer_policy_version : 0x2::bcs::peel_u64(&mut v0),
            inventory_version     : 0x2::bcs::peel_u64(&mut v0),
            cumulative_filled_in  : 0x2::bcs::peel_u64(&mut v0),
            total_depth           : 0x2::bcs::peel_u64(&mut v0),
            cancelled             : 0x2::bcs::peel_bool(&mut v0),
        }
    }

    fun default_chunk_v2(arg0: &Entry, arg1: bool, arg2: u64, arg3: u64) : u64 {
        if (arg0.cancelled || arg0.cumulative_filled_in >= arg0.total_depth) {
            return 0
        };
        let v0 = &arg0.slippage.fill_points;
        let v1 = if (arg0.fill_or_kill) {
            true
        } else if (arg0.min_fill > 0) {
            true
        } else {
            0x1::vector::length<FillPoint>(v0) < 2
        };
        if (v1) {
            return 0
        };
        let v2 = elapsed(arg0, arg2);
        let v3 = time_bps(&arg0.slippage, v2);
        if (v3 > 18446744073709551615) {
            return 0
        };
        let v4 = applied_bps(&arg0.slippage, (v3 as u64), active_bps(0x1::vector::borrow<FillPoint>(v0, 0), v2), arg3);
        let v5 = false;
        let v6 = 1;
        while (v6 < 0x1::vector::length<FillPoint>(v0)) {
            if (applied_bps(&arg0.slippage, (v3 as u64), active_bps(0x1::vector::borrow<FillPoint>(v0, v6), v2), arg3) > v4) {
                v5 = true;
                break
            };
            v6 = v6 + 1;
        };
        if (!v5) {
            return 0
        };
        if (arg1) {
            return 0x1::vector::borrow<FillPoint>(v0, 0).amount_base
        };
        v6 = 0;
        while (v6 < 0x1::vector::length<Layer>(&arg0.layers)) {
            let v7 = 0x1::vector::borrow<Layer>(&arg0.layers, v6);
            if (v7.filled < v7.depth) {
                let v8 = (0x1::vector::borrow<FillPoint>(v0, 0).amount_base as u256) * (effective_price(v7.price, false, v4) as u256) / 1000000000000000000;
                let v9 = if (v8 > 18446744073709551615) {
                    18446744073709551615
                } else {
                    v8
                };
                return (v9 as u64)
            };
            v6 = v6 + 1;
        };
        0
    }

    fun effective_price(arg0: u128, arg1: bool, arg2: u64) : u128 {
        if (arg1 && (arg2 as u256) > 10000) {
            return 0
        };
        let v0 = if (arg1) {
            10000 - (arg2 as u256)
        } else {
            10000 + (arg2 as u256)
        };
        let v1 = (arg0 as u256) * v0;
        if (v1 > 340282366920938463463374607431768211455) {
            return 0
        };
        ((v1 / 10000) as u128)
    }

    fun elapsed(arg0: &Entry, arg1: u64) : u64 {
        if (arg1 >= arg0.signed_at_ms) {
            arg1 - arg0.signed_at_ms
        } else {
            0
        }
    }

    fun live_chunk_v2<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg1: bool, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg3: &0x2::clock::Clock) : u64 {
        let v0 = if (arg1) {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_bid<T0, T1>(arg0)
        } else {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_ask<T0, T1>(arg0)
        };
        if (0x1::option::is_none<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v0)) {
            return 0
        };
        let v1 = decode_entry_v2(0x2::bcs::to_bytes<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v0)));
        default_chunk_v2(&v1, arg1, 0x2::clock::timestamp_ms(arg3), max_slippage_v2(arg2))
    }

    fun max_slippage_v2(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig) : u64 {
        let v0 = 0x2::bcs::new(0x2::bcs::to_bytes<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::OrderBookV2Params>(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::params(arg0)));
        (0x2::bcs::peel_u16(&mut v0) as u64)
    }

    fun time_bps(arg0: &Curve, arg1: u64) : u256 {
        if (arg1 == 0 || 0x1::vector::is_empty<TimePoint>(&arg0.time_points)) {
            return 0
        };
        let v0 = 0;
        let v1 = 0;
        let v2 = v1;
        let v3 = v0;
        let v4 = 0;
        while (v4 < 0x1::vector::length<TimePoint>(&arg0.time_points)) {
            let v5 = 0x1::vector::borrow<TimePoint>(&arg0.time_points, v4);
            let v6 = (v5.offset_ms as u64);
            if (arg1 <= v6) {
                return (v1 as u256) + ((arg1 - v0) as u256) * (((v5.slippage_bps as u64) - v1) as u256) / ((v6 - v0) as u256)
            };
            v2 = (v5.slippage_bps as u64);
            v3 = v6;
            v4 = v4 + 1;
        };
        (v2 as u256) + ((arg1 - v3) as u256) * ((v2 - 0) as u256) / ((v3 - 0) as u256)
    }

    public fun v1_env_swap_a2b<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::balance::Balance<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (!0x1::vector::is_empty<u8>(&arg4)) {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::update_quote_envelope<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg7, arg8);
        };
        v1_swap_a2b<T0, T1>(arg0, arg1, arg2, arg3, arg6, arg7, arg8)
    }

    public fun v1_env_swap_b2a<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>, arg4: vector<u8>, arg5: vector<u8>, arg6: 0x2::balance::Balance<T1>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (!0x1::vector::is_empty<u8>(&arg4)) {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::update_quote_envelope<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg7, arg8);
        };
        v1_swap_b2a<T0, T1>(arg0, arg1, arg2, arg3, arg6, arg7, arg8)
    }

    public fun v1_swap_a2b<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>, arg4: 0x2::balance::Balance<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg4);
        if (v0 == 0) {
            return (0x2::balance::zero<T1>(), arg4)
        };
        let v1 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::pool_bid<T0, T1>(arg3);
        if (0x1::option::is_none<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteEntry>(v1)) {
            return (0x2::balance::zero<T1>(), arg4)
        };
        let v2 = *0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::quote_hash(0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteEntry>(v1));
        let v3 = 0x1::vector::empty<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteFill>();
        0x1::vector::push_back<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteFill>(&mut v3, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::new_quote_fill(v2, v0));
        0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::swap_exact_base_for_quote<T0, T1>(arg0, arg1, arg2, arg3, v3, arg4, v2, arg5, arg6)
    }

    public fun v1_swap_b2a<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T1>, arg4: 0x2::balance::Balance<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = 0x2::balance::value<T1>(&arg4);
        if (v0 == 0) {
            return (0x2::balance::zero<T0>(), arg4)
        };
        let v1 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::pool_ask<T0, T1>(arg3);
        if (0x1::option::is_none<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteEntry>(v1)) {
            return (0x2::balance::zero<T0>(), arg4)
        };
        let v2 = *0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::quote_hash(0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteEntry>(v1));
        let v3 = 0x1::vector::empty<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteFill>();
        0x1::vector::push_back<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::QuoteFill>(&mut v3, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::new_quote_fill(v2, v0));
        0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::swap_exact_quote_for_base<T0, T1>(arg0, arg1, arg2, arg3, v3, arg4, v2, arg5, arg6)
    }

    public fun v2_env_swap_a2b<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg4: vector<u8>, arg5: vector<vector<u8>>, arg6: 0x2::balance::Balance<T0>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (!0x1::vector::is_empty<u8>(&arg4)) {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::update_quote_envelope_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg7, arg8);
        };
        v2_swap_a2b<T0, T1>(arg0, arg1, arg2, arg3, arg6, arg7, arg8)
    }

    public fun v2_env_swap_b2a<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg4: vector<u8>, arg5: vector<vector<u8>>, arg6: 0x2::balance::Balance<T1>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (!0x1::vector::is_empty<u8>(&arg4)) {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::update_quote_envelope_v2<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg7, arg8);
        };
        v2_swap_b2a<T0, T1>(arg0, arg1, arg2, arg3, arg6, arg7, arg8)
    }

    public fun v2_swap_a2b<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg4: 0x2::balance::Balance<T0>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        if (0x2::balance::value<T0>(&arg4) == 0) {
            return (0x2::balance::zero<T1>(), arg4)
        };
        let v0 = 0x2::balance::zero<T1>();
        while (0x2::balance::value<T0>(&arg4) > 0) {
            let v1 = chunk_amount(live_chunk_v2<T0, T1>(arg3, true, arg1, arg5), 0x2::balance::value<T0>(&arg4));
            let (v2, v3) = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::swap_exact_base_for_quote<T0, T1>(arg0, arg1, arg2, arg3, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::new_quote_fill(x"0000000000000000000000000000000000000000000000000000000000000000", v1), 0x2::balance::split<T0>(&mut arg4, v1), arg5, arg6);
            let v4 = v3;
            0x2::balance::join<T1>(&mut v0, v2);
            0x2::balance::join<T0>(&mut arg4, v4);
            if (0x2::balance::value<T0>(&v4) == v1) {
                break
            };
        };
        (v0, arg4)
    }

    public fun v2_swap_b2a<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg2: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg3: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg4: 0x2::balance::Balance<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (0x2::balance::value<T1>(&arg4) == 0) {
            return (0x2::balance::zero<T0>(), arg4)
        };
        let v0 = 0x2::balance::zero<T0>();
        while (0x2::balance::value<T1>(&arg4) > 0) {
            let v1 = chunk_amount(live_chunk_v2<T0, T1>(arg3, false, arg1, arg5), 0x2::balance::value<T1>(&arg4));
            let (v2, v3) = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::swap_exact_quote_for_base<T0, T1>(arg0, arg1, arg2, arg3, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::new_quote_fill(x"0000000000000000000000000000000000000000000000000000000000000000", v1), 0x2::balance::split<T1>(&mut arg4, v1), arg5, arg6);
            let v4 = v3;
            0x2::balance::join<T0>(&mut v0, v2);
            0x2::balance::join<T1>(&mut arg4, v4);
            if (0x2::balance::value<T1>(&v4) == v1) {
                break
            };
        };
        (v0, arg4)
    }

    // decompiled from Move bytecode v7
}

