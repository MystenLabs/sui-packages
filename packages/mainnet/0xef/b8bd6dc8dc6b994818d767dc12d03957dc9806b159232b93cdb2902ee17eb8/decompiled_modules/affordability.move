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

    struct Backing has drop {
        mark: u256,
        lot: u256,
        ratio: u256,
        margin: u256,
        required: u256,
        available: u256,
        collateral_price: u256,
        haircut: u256,
    }

    struct MakerClipped has copy, drop {
        market: 0x2::object::ID,
        account_id: u64,
        ask: bool,
        price: u64,
        requested: u64,
        eligible: u64,
        affordable: u64,
        submitted: u64,
    }

    struct MakerSide has drop {
        ask: bool,
        to_flat: u256,
        eligible: u256,
        affordable: u256,
        lot: u64,
        mark: u256,
        minimum: u256,
    }

    fun affordable_ioc_lots(arg0: &Backing, arg1: &0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::Position, arg2: u256, arg3: u256, arg4: u256, arg5: u256, arg6: u256, arg7: u256) : (u256, bool) {
        let v0 = arg0.margin;
        let v1 = arg0.required;
        if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v0)) {
            return (0, false)
        };
        let v2 = v0 + arg0.available;
        let v3 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(arg0.lot, arg0.mark), arg0.ratio);
        if (v2 < v1) {
            let v4 = if (arg5 == 0) {
                true
            } else if (0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::pending_order_count(arg1) != 0) {
                true
            } else {
                v3 == 0
            };
            if (v4) {
                return (0, false)
            };
            if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::max(0, arg3) * v1 > v0 * v3) {
                return (0, false)
            };
            let v5 = if (arg2 < arg5) {
                arg2
            } else {
                arg5
            };
            return (v5, false)
        };
        (cap(arg0, forward_lots(arg0, arg2, v2, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg4, arg6), arg3), v2, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(arg7, arg4), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(arg3, v3)), true)
    }

    fun backing<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: &0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::Position, arg3: u256, arg4: u256, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock) : Backing {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(arg0);
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::collateral_oracle_price(v0, arg5, arg6);
        let v2 = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::effective_initial_margin_ratio(arg2, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::margin_ratio_initial(v0));
        let v3 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::collateral_haircut(v0);
        let (v4, v5) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::compute_margin_and_requirement(arg2, v1, arg3, v2, v3);
        Backing{
            mark             : arg3,
            lot              : arg4,
            ratio            : v2,
            margin           : v4,
            required         : v5,
            available        : 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::from_balance(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::collateral_balance<T0>(arg1), 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::scaling_factor(v0)), v1), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::one() - v3),
            collateral_price : v1,
            haircut          : v3,
        }
    }

    fun cap(arg0: &Backing, arg1: u256, arg2: u256, arg3: u256, arg4: u256) : u256 {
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

    fun exposure(arg0: u256, arg1: bool, arg2: u256) : (u256, u256) {
        let v0 = if (arg1) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::neg(arg0)
        } else {
            arg0
        };
        let v1 = if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v0)) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(v0) / arg2
        } else {
            0
        };
        (v0, v1)
    }

    fun forward_lots(arg0: &Backing, arg1: u256, arg2: u256, arg3: u256, arg4: u256) : u256 {
        cap(arg0, arg1, arg2, arg3, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg4, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(arg0.lot, arg0.mark), arg0.ratio)))
    }

    fun inventory_lots(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u64, arg5: bool) : u256 {
        if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::less_than_eq(arg3, 0)) {
            return 0
        };
        let v0 = (arg4 as u256) * 1000000000;
        let v1 = if (arg5 || 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg0), arg3) >= v0) {
            0
        } else {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::div_toward_zero(v0, arg3)
        };
        0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::max(0, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(v1, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(arg0, arg1))) / arg2
    }

    fun loss_per_lot(arg0: &Backing, arg1: &0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::Position, arg2: u256, arg3: bool, arg4: u256, arg5: u64, arg6: u64) : u256 {
        let v0 = arg0.lot;
        let v1 = (arg5 as u256) * 1000000000;
        let v2 = if (arg3) {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(arg0.mark, v1)
        } else {
            0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::sub(v1, arg0.mark)
        };
        let v3 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(v0, v2), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(v0, v1), 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::max(0, arg4)));
        let v4 = v3;
        if (arg0.haircut != 0 && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(arg2)) {
            let v5 = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::unrealized_pnl(arg1, (arg6 as u256) * 1000000000);
            if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::greater_than(v5, 0)) {
                v4 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v3, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::div_up(v5, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::abs(arg2)), v0), arg0.haircut));
            };
        };
        0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v4, 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul_up(1, arg0.collateral_price) + 4)
    }

    public(friend) fun maker_capacity<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: u256, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u64, arg6: bool, arg7: bool, arg8: &0x2::clock::Clock) : (MakerSide, MakerSide, bool) {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(arg0);
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1));
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::mark_price<T0>(arg0, arg3, arg8);
        let v3 = backing<T0>(arg0, arg1, v1, v2, (0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v0) as u256) * 1000000000, arg4, arg8);
        let v4 = !0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::is_neg(v3.margin) && v3.margin + v3.available >= v3.required;
        let v5 = !v4 && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::greater_than_eq(v3.margin, 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::margin_requirement(v1, v2, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::margin_ratio_maintenance(v0)));
        let v6 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::min_order_usd_value(v0);
        (maker_side(&v3, arg2, false, arg6, arg5, v6, v4, v5), maker_side(&v3, arg2, true, arg7, arg5, v6, v4, v5), v4)
    }

    public(friend) fun maker_level(arg0: &mut MakerSide, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64) : (u64, bool) {
        let v0 = 0x1::u256::min(((arg4 / arg0.lot) as u256), arg0.eligible);
        let v1 = 0x1::u256::min(v0, arg0.affordable);
        let v2 = (v1 as u64) * arg0.lot;
        let v3 = if (0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul((v2 as u256) * 1000000000, arg0.mark) < arg0.minimum) {
            0
        } else {
            v1
        };
        let v4 = (v3 as u64) * arg0.lot;
        arg0.eligible = arg0.eligible - v3;
        arg0.affordable = arg0.affordable - v3;
        arg0.to_flat = arg0.to_flat - 0x1::u256::min(v3, arg0.to_flat);
        if (v4 < arg4) {
            let v5 = MakerClipped{
                market     : arg1,
                account_id : arg2,
                ask        : arg0.ask,
                price      : arg3,
                requested  : arg4,
                eligible   : (v0 as u64) * arg0.lot,
                affordable : v2,
                submitted  : v4,
            };
            0x2::event::emit<MakerClipped>(v5);
        };
        (v4, native_reduce_only(v3, arg0.to_flat))
    }

    fun maker_side(arg0: &Backing, arg1: u256, arg2: bool, arg3: bool, arg4: u64, arg5: u256, arg6: bool, arg7: bool) : MakerSide {
        let (v0, v1) = exposure(arg1, arg2, arg0.lot);
        let v2 = inventory_lots(v0, 0, arg0.lot, arg0.mark, arg4, arg3);
        let v3 = if (arg6) {
            forward_lots(arg0, v2, arg0.margin + arg0.available, v0, 0)
        } else if (arg7) {
            0x1::u256::min(v2, v1)
        } else {
            0
        };
        MakerSide{
            ask        : arg2,
            to_flat    : v1,
            eligible   : v2,
            affordable : v3,
            lot        : ((arg0.lot / 1000000000) as u64),
            mark       : arg0.mark,
            minimum    : arg5,
        }
    }

    fun native_reduce_only(arg0: u256, arg1: u256) : bool {
        arg0 > 0 && arg0 <= arg1
    }

    public(friend) fun size_ioc<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: bool, arg5: u64, arg6: u64, arg7: u64, arg8: bool, arg9: 0x1::option::Option<u64>, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : (u64, bool, bool) {
        let v0 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::position<T0>(arg0, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1));
        let v1 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::market_params<T0>(arg0);
        let v2 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::lot_size(v1);
        let v3 = (v2 as u256) * 1000000000;
        let v4 = ((arg7 / v2) as u256);
        let (v5, _) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::base_and_quote_amounts(v0);
        let (v7, v8) = exposure(v5, arg4, v3);
        if (v4 == 0 || arg8 && v8 == 0) {
            return skip<T0>(arg0, arg1, arg4, arg5, arg7)
        };
        let (v9, v10) = 0x9196fffe0341b2f0ca7424926b22d9e9e35b4807a1f625fc20eeea1382d08dec::position::pending_base_amounts_by_side(v0);
        let (v11, v12) = if (arg4) {
            (v9, v10)
        } else {
            (v10, v9)
        };
        let v13 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::mark_price<T0>(arg0, arg2, arg10);
        let v14 = 0x1::option::is_some<u64>(&arg9);
        let v15 = if (v14) {
            0x1::u256::min(v4, inventory_lots(v7, v11, v3, v13, 0x1::option::destroy_some<u64>(arg9), arg8))
        } else if (arg8) {
            0x1::u256::min(v4, v8)
        } else {
            v4
        };
        if (v15 == 0) {
            return skip<T0>(arg0, arg1, arg4, arg5, arg7)
        };
        let v16 = backing<T0>(arg0, arg1, v0, v13, v3, arg3, arg10);
        let v17 = 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::taker_fee(v1);
        let v18 = v17;
        if (0x2::tx_context::gas_price(arg11) > 0x2::tx_context::reference_gas_price(arg11)) {
            v18 = 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::add(v17, 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::resolve_priority_taker_fee(0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::priority_taker_fee(v1)));
        };
        let (v19, v20) = affordable_ioc_lots(&v16, v0, v15, loss_per_lot(&v16, v0, v7, arg4, v18, arg5, arg6), v7, v8, v11, v12);
        let v21 = if (v19 > v8 && 0x4b4703a7581781d74a4c7b0fb0836b2a67f34f1a377fb81aab6f5cad29d78760::ifixed::mul(v19 * v3, v13) < 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::market::min_order_usd_value(v1)) {
            v8
        } else {
            v19
        };
        let v22 = (v21 as u64) * v2;
        let v23 = v14 && native_reduce_only(v21, v8) || arg8;
        if (v22 < arg7) {
            let v24 = IocClipped{
                market     : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg0),
                account_id : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1),
                ask        : arg4,
                price      : arg5,
                requested  : arg7,
                eligible   : (v15 as u64) * v2,
                affordable : (v19 as u64) * v2,
                submitted  : v22,
            };
            0x2::event::emit<IocClipped>(v24);
        };
        (v22, v20, v23)
    }

    fun skip<T0>(arg0: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T0>, arg2: bool, arg3: u64, arg4: u64) : (u64, bool, bool) {
        let v0 = IocClipped{
            market     : 0x2::object::id<0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T0>>(arg0),
            account_id : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::account_id<T0>(arg1),
            ask        : arg2,
            price      : arg3,
            requested  : arg4,
            eligible   : 0,
            affordable : 0,
            submitted  : 0,
        };
        0x2::event::emit<IocClipped>(v0);
        (0, false, false)
    }

    // decompiled from Move bytecode v7
}

