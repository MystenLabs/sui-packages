module 0x5d26bc31305eade7160a23c2b8e63cd27680177550d7a794634953c6fc56ec7c::affordability {
    struct IocClipped has copy, drop {
        market: 0x2::object::ID,
        account_id: u64,
        ask: bool,
        price: u64,
        requested: u64,
        eligible: u64,
        affordable: u64,
        submitted: u64,
    }

    struct Sizing has drop {
        start: u256,
        to_flat: u256,
        lot: u256,
        mark: u256,
        ratio: u256,
        margin: u256,
        required: u256,
        available: u256,
        ask: bool,
    }

    fun affordable_lots(arg0: &Sizing, arg1: &0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::Position, arg2: u256, arg3: u256) : (u256, bool) {
        let v0 = arg0.margin;
        let v1 = arg0.required;
        let v2 = arg0.to_flat;
        if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v0)) {
            return (0, false)
        };
        let v3 = v0 + arg0.available;
        let v4 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(arg0.lot, arg0.mark), arg0.ratio);
        if (v3 < v1) {
            let v5 = if (v2 == 0) {
                true
            } else if (0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::pending_order_count(arg1) != 0) {
                true
            } else {
                v4 == 0
            };
            if (v5) {
                return (0, false)
            };
            if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::max(0, arg3) * v1 > v0 * v4) {
                return (0, false)
            };
            let v6 = if (arg2 < v2) {
                arg2
            } else {
                v2
            };
            return (v6, false)
        };
        let (v7, v8) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::pending_base_amounts_by_side(arg1);
        let (v9, v10) = if (arg0.ask) {
            (v7, v8)
        } else {
            (v8, v7)
        };
        (cap(arg0, cap(arg0, arg2, v3, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg0.start, v9), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg3, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(arg0.lot, arg0.mark), arg0.ratio))), v3, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(v10, arg0.start), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(arg3, v4)), true)
    }

    fun cap(arg0: &Sizing, arg1: u256, arg2: u256, arg3: u256, arg4: u256) : u256 {
        if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::less_than_eq(arg4, 0)) {
            return arg1
        };
        let v0 = if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg3)) {
            arg2 + 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg3), arg0.mark), arg0.ratio)
        } else {
            arg2 - 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg3), arg0.mark), arg0.ratio)
        };
        let v1 = v0 / arg4;
        if (v1 < arg1) {
            v1
        } else {
            arg1
        }
    }

    fun loss_per_lot(arg0: &Sizing, arg1: &0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::Position, arg2: u256, arg3: u256, arg4: u256, arg5: u64, arg6: u64) : u256 {
        let v0 = arg0.lot;
        let v1 = (arg5 as u256) * 1000000000;
        let v2 = if (arg0.ask) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(arg0.mark, v1)
        } else {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(v1, arg0.mark)
        };
        let v3 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(v0, v2), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(v0, v1), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::max(0, arg4)));
        let v4 = v3;
        if (arg3 != 0 && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg0.start)) {
            let v5 = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::unrealized_pnl(arg1, (arg6 as u256) * 1000000000);
            if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::greater_than(v5, 0)) {
                v4 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v3, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::div_up(v5, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg0.start)), v0), arg3));
            };
        };
        0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v4, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(1, arg2) + 4)
    }

    public(friend) fun size<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: bool, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) : (u64, bool) {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1));
        let (v1, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(v0);
        let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(arg0);
        let v4 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v3);
        let v5 = (v4 as u256) * 1000000000;
        let v6 = ((arg7 / v4) as u256);
        let v7 = if (arg4) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::neg(v1)
        } else {
            v1
        };
        let v8 = if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v7)) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(v7) / v5
        } else {
            0
        };
        let v9 = if (arg8 && v6 > v8) {
            v8
        } else {
            v6
        };
        if (v9 == 0) {
            let v10 = IocClipped{
                market     : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg0),
                account_id : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1),
                ask        : arg4,
                price      : arg5,
                requested  : arg7,
                eligible   : 0,
                affordable : 0,
                submitted  : 0,
            };
            0x2::event::emit<IocClipped>(v10);
            return (0, false)
        };
        let v11 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::mark_price<T0>(arg0, arg2, arg9);
        let v12 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::collateral_oracle_price(v3, arg3, arg9);
        let v13 = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::effective_initial_margin_ratio(v0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::margin_ratio_initial(v3));
        let v14 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::collateral_haircut(v3);
        let (v15, v16) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::compute_margin_and_requirement(v0, v12, v11, v13, v14);
        let v17 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::taker_fee(v3);
        let v18 = v17;
        if (0x2::tx_context::gas_price(arg10) > 0x2::tx_context::reference_gas_price(arg10)) {
            v18 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v17, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::resolve_priority_taker_fee(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::priority_taker_fee(v3)));
        };
        let v19 = Sizing{
            start     : v7,
            to_flat   : v8,
            lot       : v5,
            mark      : v11,
            ratio     : v13,
            margin    : v15,
            required  : v16,
            available : 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::from_balance(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::collateral_balance<T0>(arg1), 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::scaling_factor(v3)), v12), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::one() - v14),
            ask       : arg4,
        };
        let (v20, v21) = affordable_lots(&v19, v0, v9, loss_per_lot(&v19, v0, v12, v14, v18, arg5, arg6));
        let v22 = (v20 as u64) * v4;
        let v23 = if (v20 > v8 && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(v20 * v5, v11) < 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::min_order_usd_value(v3)) {
            (v8 as u64) * v4
        } else {
            v22
        };
        if (v23 < arg7) {
            let v24 = IocClipped{
                market     : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg0),
                account_id : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1),
                ask        : arg4,
                price      : arg5,
                requested  : arg7,
                eligible   : (v9 as u64) * v4,
                affordable : v22,
                submitted  : v23,
            };
            0x2::event::emit<IocClipped>(v24);
        };
        (v23, v21)
    }

    // decompiled from Move bytecode v7
}

