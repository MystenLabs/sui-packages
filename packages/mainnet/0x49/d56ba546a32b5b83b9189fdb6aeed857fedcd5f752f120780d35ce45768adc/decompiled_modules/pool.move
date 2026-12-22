module 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pool {
    struct Pool<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        config: 0x2::object::ID,
        treasury: 0x2::object::ID,
        creator: address,
        treasury_cap: 0x2::coin::TreasuryCap<T0>,
        tokens: 0x2::balance::Balance<T0>,
        x: u64,
        virtual_shares: u64,
        k: u128,
        cash: 0x2::balance::Balance<T1>,
        venue: 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Venue<T1>,
        fee_mode: u8,
        creator_fees: 0x2::balance::Balance<T1>,
        opened_ms: u64,
        snipe_window_ms: u64,
        last_defend_ms: u64,
        last_buyback_ms: u64,
        last_rebalance_ms: u64,
        burned: u64,
        last_buy_tx: vector<u8>,
        last_sell_tx: vector<u8>,
        wound_down: bool,
    }

    struct Launched has copy, drop {
        pool: 0x2::object::ID,
        creator: address,
        account: 0x2::object::ID,
        market: 0x2::object::ID,
        long: bool,
        leverage_bps: u64,
        fee_mode: u8,
        virtual_shares: u64,
        snipe_window_ms: u64,
    }

    struct DevBuyLocked has copy, drop {
        pool: 0x2::object::ID,
        lock: 0x2::object::ID,
        days: u64,
        tokens: u64,
    }

    struct Traded has copy, drop {
        pool: 0x2::object::ID,
        trader: address,
        buy: bool,
        usdc: u64,
        tokens: u64,
        fee: u64,
        referrer: 0x1::option::Option<address>,
        x: u64,
        y: u64,
        basket_value: u64,
    }

    struct Rebalanced has copy, drop {
        pool: 0x2::object::ID,
        basket_value: u64,
        moved_to_margin: u64,
        moved_to_cash: u64,
        grew: u64,
        shrank: u64,
    }

    struct Defended has copy, drop {
        pool: 0x2::object::ID,
        caller: address,
        amount: u64,
        reward: u64,
    }

    struct BoughtBack has copy, drop {
        pool: 0x2::object::ID,
        usdc: u64,
        tokens_burned: u64,
    }

    struct WoundDown has copy, drop {
        pool: 0x2::object::ID,
        recovered: u64,
        cash: u64,
        first: bool,
    }

    public fun stake<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: 0x2::coin::Coin<T0>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::Stake<T0, T1> {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        settle<T0, T1>(arg0, arg3);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::stake<T0, T1>(&mut arg0.id, arg0.fee_mode, 0x2::coin::into_balance<T0>(arg2), 0x2::tx_context::sender(arg4), arg4)
    }

    public fun unstake<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::Stake<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let v0 = &mut arg2;
        let v1 = claim_rewards<T0, T1>(arg0, arg1, v0, arg3, arg4);
        (0x2::coin::from_balance<T0>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::unstake<T0, T1>(&mut arg0.id, arg2, 0x2::tx_context::sender(arg4)), arg4), v1)
    }

    public fun add_stake<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::Stake<T0, T1>, arg3: 0x2::coin::Coin<T0>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = claim_rewards<T0, T1>(arg0, arg1, arg2, arg4, arg5);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::add<T0, T1>(&mut arg0.id, arg2, 0x2::coin::into_balance<T0>(arg3), 0x2::tx_context::sender(arg5));
        v0
    }

    public fun basket<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg3: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: u64, arg6: &0x2::clock::Clock) : (u64, u64, u64, u64, u64, bool, u64, bool) {
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg1, arg2, arg3, arg4, arg5, arg6);
        let (v1, v2, v3, _, v5, v6, v7) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(&v0);
        (basket_value<T0, T1>(arg0, &v0), 0x2::balance::value<T1>(&arg0.cash), v1, v2, v3, v5, v6, v7)
    }

    fun basket_fee(arg0: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::Parts) : u64 {
        let (_, _, _, _, v4, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::parts(arg0);
        v4
    }

    fun basket_value<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Snapshot) : u64 {
        let (v0, v1, _, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(arg1);
        0x2::balance::value<T1>(&arg0.cash) + v0 + v1
    }

    public fun venue<T0, T1>(arg0: &Pool<T0, T1>) : &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Venue<T1> {
        &arg0.venue
    }

    public fun buy<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg3: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg5: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: 0x1::option::Option<address>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        check_platform<T0, T1>(arg0, arg1, arg2);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_can_buy(arg1);
        assert!(!arg0.wound_down, 817);
        mark_buy<T0, T1>(arg0, arg12);
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg4, arg5, arg6, arg7, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(v0), arg11);
        let v2 = basket_value<T0, T1>(arg0, &v1);
        let v3 = 0x2::clock::timestamp_ms(arg11);
        let (_, _, v6, v7) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::snipe(v0);
        let v8 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(v0);
        let v9 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::buy_fee_bps_at(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::trade_fee_bps(v8), v6, arg0.opened_ms, arg0.snipe_window_ms, v3);
        let v10 = 0x2::tx_context::sender(arg12);
        let v11 = 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::bind_sender(arg3, arg10, arg12);
        let v12 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy(v8, v9, leverage_extra<T0, T1>(arg0, v0, v9, &v1), 0x1::option::is_some<address>(&v11), arg0.k, arg0.x, 0x2::balance::value<T0>(&arg0.tokens), arg0.x - arg0.virtual_shares, v2, 0x2::coin::value<T1>(&arg8));
        let (v13, v14, _, _, v17, v18, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy_parts(&v12);
        let v20 = v14;
        assert!(v17 >= arg9, 807);
        if (v3 < arg0.opened_ms + arg0.snipe_window_ms) {
            assert!(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::snipe::bought_in_tx(&mut arg0.id, *0x2::tx_context::digest(arg12), v17) <= 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(1000000000000000, v7, 10000), 808);
        };
        let v21 = take_buy<T0, T1>(arg0, arg2, arg3, 0x2::coin::into_balance<T1>(arg8), &v20, v11, v17, v18, arg12);
        let v22 = Traded{
            pool         : 0x2::object::id<Pool<T0, T1>>(arg0),
            trader       : v10,
            buy          : true,
            usdc         : v13,
            tokens       : v17,
            fee          : fee_total(&v20),
            referrer     : v11,
            x            : arg0.x,
            y            : 0x2::balance::value<T0>(&arg0.tokens),
            basket_value : v2 + v13 - fee_total(&v20) + basket_fee(&v20),
        };
        0x2::event::emit<Traded>(v22);
        v21
    }

    public fun buyback<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_can_buy(arg1);
        let v0 = 0x2::clock::timestamp_ms(arg6);
        assert!(v0 >= arg0.last_buyback_ms + 60000 && v0 >= arg0.opened_ms + arg0.snipe_window_ms, 813);
        mark_buy<T0, T1>(arg0, arg7);
        distribute_fees<T0, T1>(arg0);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::release<T1>(&mut arg0.id, v0);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v2 = if (arg0.wound_down) {
            0x2::balance::value<T1>(&arg0.cash)
        } else {
            let v3 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg2, arg3, arg4, arg5, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(v1), arg6);
            basket_value<T0, T1>(arg0, &v3)
        };
        let v4 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::take_buyback<T1>(&mut arg0.id, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(v2, 100, 10000));
        let v5 = 0x2::balance::value<T1>(&v4);
        if (v5 == 0) {
            0x2::balance::destroy_zero<T1>(v4);
            return
        };
        let v6 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(v1), 0, 0, false, arg0.k, arg0.x, 0x2::balance::value<T0>(&arg0.tokens), arg0.x - arg0.virtual_shares, v2, v5);
        let (_, _, v9, _, v11, v12, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy_parts(&v6);
        assert!(v9 == v5, 814);
        0x2::balance::join<T1>(&mut arg0.cash, v4);
        arg0.x = v12;
        0x2::balance::decrease_supply<T0>(0x2::coin::supply_mut<T0>(&mut arg0.treasury_cap), 0x2::balance::split<T0>(&mut arg0.tokens, v11));
        arg0.burned = arg0.burned + v11;
        arg0.last_buyback_ms = v0;
        let v14 = BoughtBack{
            pool          : 0x2::object::id<Pool<T0, T1>>(arg0),
            usdc          : v5,
            tokens_burned : v11,
        };
        0x2::event::emit<BoughtBack>(v14);
    }

    fun check_platform<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>) {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config && 0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>>(arg2) == arg0.treasury, 815);
    }

    public fun claim_creator<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        assert!(0x2::tx_context::sender(arg2) == arg0.creator, 812);
        distribute_fees<T0, T1>(arg0);
        0x2::coin::from_balance<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::take_claim<T1>(&mut arg0.id, arg0.creator), arg2)
    }

    public fun claim_rewards<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::Stake<T0, T1>, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        settle<T0, T1>(arg0, arg3);
        0x2::coin::from_balance<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::claim<T0, T1>(&mut arg0.id, arg2, 0x2::tx_context::sender(arg4)), arg4)
    }

    public fun creator<T0, T1>(arg0: &Pool<T0, T1>) : address {
        arg0.creator
    }

    public fun defend_margin<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        assert!(!arg0.wound_down, 817);
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg2, arg3, arg5, arg6, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(v0), arg7);
        let (v2, v3, v4, _, _, v7, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(&v1);
        let (v9, v10, v11) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::defend(v0);
        let v12 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::live_leverage_bps<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::leverage_bps<T1>(&arg0.venue), arg2);
        let v13 = if (!0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::is_underwater(&v1)) {
            if (v3 > 0) {
                0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::below_line(v3, v4, v7, v9, v12)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v13, 811);
        let v14 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::defend_to(v3, v4, v7, v9, v12, 0x2::balance::value<T1>(&arg0.cash) + v2);
        let v15 = if (v14 > v2) {
            v14 - v2
        } else {
            0
        };
        if (v15 > 0) {
            0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::deposit<T1>(&arg0.venue, arg3, arg4, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.cash, v15), arg8));
        };
        if (v14 > 0) {
            0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::allocate<T1>(&arg0.venue, arg2, arg3, v14);
        };
        let v16 = 0x2::clock::timestamp_ms(arg7);
        let v17 = if (v14 > 0) {
            if (v16 >= arg0.last_defend_ms + v11) {
                0x2::balance::value<T1>(&arg0.cash) >= v10
            } else {
                false
            }
        } else {
            false
        };
        let v18 = if (v17) {
            arg0.last_defend_ms = v16;
            v10
        } else {
            0
        };
        let v19 = Defended{
            pool   : 0x2::object::id<Pool<T0, T1>>(arg0),
            caller : 0x2::tx_context::sender(arg8),
            amount : v14,
            reward : v18,
        };
        0x2::event::emit<Defended>(v19);
        0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.cash, v18), arg8)
    }

    fun distribute_fees<T0, T1>(arg0: &mut Pool<T0, T1>) {
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::distribute<T1>(&mut arg0.id, arg0.fee_mode, 0x2::balance::withdraw_all<T1>(&mut arg0.creator_fees));
    }

    fun exposure_bps<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Params, arg2: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Snapshot) : u64 {
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::target_notional(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::band_params(arg1), 10000, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::leverage_bps<T1>(&arg0.venue));
        let v1 = basket_value<T0, T1>(arg0, arg2);
        let (_, _, v4, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(arg2);
        let v9 = if (v1 == 0) {
            0
        } else {
            0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(v4, 10000, v1)
        };
        if (v9 > v0) {
            v9
        } else {
            v0
        }
    }

    public fun fee_bps<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock) : (u64, u64) {
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let (_, _, v3, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::snipe(v0);
        let v5 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::trade_fee_bps(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(v0));
        let v6 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::buy_fee_bps_at(v5, v3, arg0.opened_ms, arg0.snipe_window_ms, 0x2::clock::timestamp_ms(arg6));
        if (arg0.wound_down) {
            return (v6, v5)
        };
        let v7 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg2, arg3, arg4, arg5, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(v0), arg6);
        (v6 + leverage_extra<T0, T1>(arg0, v0, v6, &v7), v5 + leverage_extra<T0, T1>(arg0, v0, v5, &v7))
    }

    public fun fee_mode<T0, T1>(arg0: &Pool<T0, T1>) : u8 {
        arg0.fee_mode
    }

    fun fee_total(arg0: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::Parts) : u64 {
        let (v0, _, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::parts(arg0);
        v0
    }

    fun in_danger<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Params, arg2: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Snapshot, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>) : bool {
        let (_, v1, v2, _, _, v5, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(arg2);
        let (v7, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::defend(arg1);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::is_underwater(arg2) || 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::below_line(v1, v2, v5, v7, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::live_leverage_bps<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::leverage_bps<T1>(&arg0.venue), arg3))
    }

    public fun is_wound_down<T0, T1>(arg0: &Pool<T0, T1>) : bool {
        arg0.wound_down
    }

    entry fun launch<T0, T1>(arg0: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg1: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg2: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg4: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: 0x2::coin::TreasuryCap<T0>, arg8: &0x2::coin_registry::Currency<T0>, arg9: bool, arg10: u64, arg11: u8, arg12: 0x2::coin::Coin<0x2::sui::SUI>, arg13: 0x2::coin::Coin<T1>, arg14: u64, arg15: &0x2::random::Random, arg16: &0x2::clock::Clock, arg17: &mut 0x2::tx_context::TxContext) {
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_can_buy(arg0);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_collateral<T1>(arg0);
        assert!(0x2::coin::total_supply<T0>(&arg7) == 0, 800);
        assert!(0x2::coin_registry::treasury_cap_id<T0>(arg8) == 0x1::option::some<0x2::object::ID>(0x2::object::id<0x2::coin::TreasuryCap<T0>>(&arg7)), 801);
        assert!(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::coin_check::is_unregulated<T0>(arg8), 802);
        assert!(0x2::coin_registry::decimals<T0>(arg8) == 6, 803);
        assert!(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::is_mode(arg11), 804);
        assert!(arg14 == 0 || 0x2::coin::value<T1>(&arg13) > 0, 820);
        let v0 = *0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg0);
        let v1 = 0x2::tx_context::sender(arg17);
        let v2 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::launch_fee_sui(&v0);
        assert!(0x2::coin::value<0x2::sui::SUI>(&arg12) >= v2, 805);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::take_launch_fee<T1>(arg1, 0x2::balance::split<0x2::sui::SUI>(0x2::coin::balance_mut<0x2::sui::SUI>(&mut arg12), v2));
        if (0x2::coin::value<0x2::sui::SUI>(&arg12) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<0x2::sui::SUI>>(arg12, v1);
        } else {
            0x2::coin::destroy_zero<0x2::sui::SUI>(arg12);
        };
        let (v3, v4, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::snipe(&v0);
        let v7 = 0x2::random::new_generator(arg15, arg17);
        let v8 = 0x2::random::generate_u64_in_range(&mut v7, v3, v4);
        let v9 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::virtual_shares(&v0);
        let v10 = Pool<T0, T1>{
            id                : 0x2::object::new(arg17),
            config            : 0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg0),
            treasury          : 0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>>(arg1),
            creator           : v1,
            treasury_cap      : arg7,
            tokens            : 0x2::coin::mint_balance<T0>(&mut arg7, 1000000000000000),
            x                 : v9,
            virtual_shares    : v9,
            k                 : 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::curve::initial_k(v9, 1000000000000000),
            cash              : 0x2::balance::zero<T1>(),
            venue             : 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::new<T1>(arg3, arg4, arg5, arg6, arg9, arg10, 1000000, arg17),
            fee_mode          : arg11,
            creator_fees      : 0x2::balance::zero<T1>(),
            opened_ms         : 0x2::clock::timestamp_ms(arg16),
            snipe_window_ms   : v8,
            last_defend_ms    : 0,
            last_buyback_ms   : 0,
            last_rebalance_ms : 0,
            burned            : 0,
            last_buy_tx       : *0x2::tx_context::digest(arg17),
            last_sell_tx      : b"",
            wound_down        : false,
        };
        let v11 = Launched{
            pool            : 0x2::object::id<Pool<T0, T1>>(&v10),
            creator         : v1,
            account         : 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::account_id<T1>(&v10.venue),
            market          : 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::market_id<T1>(&v10.venue),
            long            : arg9,
            leverage_bps    : arg10,
            fee_mode        : arg11,
            virtual_shares  : v9,
            snipe_window_ms : v8,
        };
        0x2::event::emit<Launched>(v11);
        if (0x2::coin::value<T1>(&arg13) > 0) {
            let v12 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(&v0), 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::trade_fee_bps(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(&v0)), 0, false, v10.k, v10.x, 0x2::balance::value<T0>(&v10.tokens), 0, 0, 0x2::coin::value<T1>(&arg13));
            let (_, v14, _, _, v17, v18, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy_parts(&v12);
            let v20 = v14;
            assert!(v17 <= 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(1000000000000000, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_dev_buy_bps(&v0), 10000), 806);
            let v21 = &mut v10;
            let v22 = take_buy<T0, T1>(v21, arg1, arg2, 0x2::coin::into_balance<T1>(arg13), &v20, 0x1::option::none<address>(), v17, v18, arg17);
            let v23 = Traded{
                pool         : 0x2::object::id<Pool<T0, T1>>(&v10),
                trader       : v1,
                buy          : true,
                usdc         : tokens_value(&v12),
                tokens       : 0x2::coin::value<T0>(&v22),
                fee          : fee_total(&v20),
                referrer     : 0x1::option::none<address>(),
                x            : v10.x,
                y            : 0x2::balance::value<T0>(&v10.tokens),
                basket_value : 0x2::balance::value<T1>(&v10.cash),
            };
            0x2::event::emit<Traded>(v23);
            if (arg14 > 0) {
                let v24 = DevBuyLocked{
                    pool   : 0x2::object::id<Pool<T0, T1>>(&v10),
                    lock   : 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::vesting::lock_for_sender<T0>(v22, arg14, arg16, arg17),
                    days   : arg14,
                    tokens : 0x2::coin::value<T0>(&v22),
                };
                0x2::event::emit<DevBuyLocked>(v24);
            } else {
                0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(v22, v1);
            };
        } else {
            0x2::coin::destroy_zero<T1>(arg13);
        };
        0x2::transfer::share_object<Pool<T0, T1>>(v10);
    }

    fun leverage_extra<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Params, arg2: u64, arg3: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Snapshot) : u64 {
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::leverage_extra_bps(arg2, exposure_bps<T0, T1>(arg0, arg1, arg3), 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::arb_move_bps(arg1))
    }

    fun margin_of(arg0: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::Snapshot) : u64 {
        let (_, v1, _, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(arg0);
        v1
    }

    fun mark_buy<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        let v0 = *0x2::tx_context::digest(arg1);
        assert!(v0 != arg0.last_sell_tx, 816);
        arg0.last_buy_tx = v0;
    }

    fun mark_sell<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0x2::tx_context::TxContext) {
        let v0 = *0x2::tx_context::digest(arg1);
        assert!(v0 != arg0.last_buy_tx, 816);
        arg0.last_sell_tx = v0;
    }

    public fun mode_stats<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64, u64, u64, u64, u64) {
        let (v0, v1, v2, v3, v4, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::stats<T1>(&arg0.id);
        (0x2::balance::value<T1>(&arg0.creator_fees), v0, v1, v2, v3, v4)
    }

    public fun pending_rewards<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::Stake<T0, T1>) : u64 {
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::pending<T0, T1>(&arg0.id, arg1)
    }

    public fun rebalance<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1> {
        rebalance_within<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_slippage_bps(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1)), false, arg7, arg8)
    }

    public fun rebalance_within<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: u64, arg8: bool, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1> {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        assert!(!arg0.wound_down, 817);
        assert!(0x2::tx_context::gas_price(arg10) <= 0x2::tx_context::reference_gas_price(arg10), 819);
        let v0 = *0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(&v0);
        let v2 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_slippage_bps(&v0);
        let v3 = if (arg7 < v2) {
            arg7
        } else {
            v2
        };
        let v4 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_rebalance_notional(&v0);
        let v5 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, &arg2, arg3, arg5, arg6, v1, arg9);
        let (v6, v7, v8, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(&v5);
        assert!(!0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::is_underwater(&v5) && (v8 == 0 || v7 > 0), 811);
        let v13 = basket_value<T0, T1>(arg0, &v5);
        let v14 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::plan(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::band_params(&v0), v13, 0x2::balance::value<T1>(&arg0.cash) + v6, v8, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::live_leverage_bps<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::leverage_bps<T1>(&arg0.venue), &arg2));
        let (v15, v16, v17, v18, v19) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::plan_parts(&v14);
        let (v20, v21) = if (0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::is_sell_only(arg1)) {
            (0, 0)
        } else {
            (v16, v18)
        };
        let v22 = if (v15) {
            if (v20 > 0) {
                true
            } else if (v17 > 0) {
                true
            } else if (v21 >= 1000000) {
                true
            } else {
                v19 >= 1000000
            }
        } else {
            false
        };
        assert!(v22, 810);
        let v23 = 0x2::clock::timestamp_ms(arg9);
        assert!(v23 >= arg0.last_rebalance_ms + 30000, 813);
        let v24 = if (arg0.last_rebalance_ms > arg0.opened_ms) {
            arg0.last_rebalance_ms
        } else {
            arg0.opened_ms
        };
        let v25 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::is_keeper(arg1, 0x2::tx_context::sender(arg10));
        assert!(v25 || v23 >= v24 + 21600000, 821);
        let v26 = if (!v25) {
            if (v23 < v24 + 172800000) {
                v3 > 5
            } else {
                false
            }
        } else {
            false
        };
        let v27 = if (v26) {
            5
        } else {
            v3
        };
        arg0.last_rebalance_ms = v23;
        assert!(!arg8 || v21 == 0, 822);
        let v28 = arg2;
        if (v20 > 0) {
            let v29 = if (v6 >= v20) {
                0
            } else {
                v20 - v6
            };
            let v30 = if (v29 > 0x2::balance::value<T1>(&arg0.cash)) {
                0x2::balance::value<T1>(&arg0.cash)
            } else {
                v29
            };
            if (v30 > 0) {
                0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::deposit<T1>(&arg0.venue, arg3, arg4, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.cash, v30), arg10));
            };
            let v31 = if (v6 + v30 < v20) {
                v6 + v30
            } else {
                v20
            };
            0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::allocate<T1>(&arg0.venue, &mut v28, arg3, v31);
        };
        let v32 = 0;
        let v33 = 0;
        if (v21 >= 1000000 || v19 >= 1000000) {
            let v34 = v21 > 0;
            let v35 = if (v34) {
                v21
            } else {
                v19
            };
            let v36 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, &v28, arg3, arg5, arg6, v1, arg9);
            let (v37, v38, _, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(&v36);
            let (v44, v45) = if (v34) {
                let v46 = if (v35 > v4) {
                    v4
                } else {
                    v35
                };
                (v46, 0)
            } else {
                0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::band::shrink_step(v35, v4, v8, v38, 0x2::balance::value<T1>(&arg0.cash) + v37, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::initial_ratio_bps<T1>(&v28), v27 + 10)
            };
            let v47 = if (v34) {
                0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div_up(v44, v27 + 10, 10000)
            } else {
                v45
            };
            let v48 = if (v37 >= v47) {
                0
            } else {
                v47 - v37
            };
            let v49 = if (v48 > 0x2::balance::value<T1>(&arg0.cash)) {
                0x2::balance::value<T1>(&arg0.cash)
            } else {
                v48
            };
            if (v49 > 0) {
                0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::deposit<T1>(&arg0.venue, arg3, arg4, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg0.cash, v49), arg10));
            };
            let v50 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::size_for<T1>(&arg0.venue, &v28, arg5, arg6, v44, v1, arg9);
            if (v50 > 0) {
                let (v51, v52) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::trade<T1>(&arg0.venue, v28, arg3, arg5, arg6, v34, v50, v27, v1, arg9, arg10);
                v28 = v51;
                if (v34) {
                    v33 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(v44, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::min(v52, v50), v50);
                } else {
                    v32 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(v44, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::min(v52, v50), v50);
                };
            };
        };
        let v53 = 0;
        if (v17 > 0) {
            let v54 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::deallocate<T1>(&arg0.venue, &mut v28, arg3, arg5, arg6, v17, arg9);
            if (v54 > 0) {
                0x2::balance::join<T1>(&mut arg0.cash, 0x2::coin::into_balance<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::withdraw<T1>(&arg0.venue, arg3, arg4, v54, arg10)));
                v53 = v54;
            };
        };
        assert!(v25 || v20 + v53 + v33 + v32 >= 1000000, 810);
        let v55 = Rebalanced{
            pool            : 0x2::object::id<Pool<T0, T1>>(arg0),
            basket_value    : v13,
            moved_to_margin : v20,
            moved_to_cash   : v53,
            grew            : v33,
            shrank          : v32,
        };
        0x2::event::emit<Rebalanced>(v55);
        v28
    }

    public fun release_rewards<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &0x2::clock::Clock) {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        settle<T0, T1>(arg0, arg2);
    }

    public fun sell<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg3: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg5: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg6: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg7: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg8: 0x2::coin::Coin<T0>, arg9: u64, arg10: 0x1::option::Option<address>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        check_platform<T0, T1>(arg0, arg1, arg2);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        assert!(!arg0.wound_down, 817);
        mark_sell<T0, T1>(arg0, arg12);
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg4, arg5, arg6, arg7, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(v0), arg11);
        let v2 = 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::bind_sender(arg3, arg10, arg12);
        let v3 = leverage_extra<T0, T1>(arg0, v0, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::trade_fee_bps(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(v0)), &v1);
        let v4 = if (in_danger<T0, T1>(arg0, v0, &v1, arg4)) {
            basket_value<T0, T1>(arg0, &v1) - margin_of(&v1)
        } else {
            basket_value<T0, T1>(arg0, &v1)
        };
        settle_sell<T0, T1>(arg0, arg1, arg2, arg3, arg8, v4, 0, v3, arg9, v2, arg12)
    }

    public fun sell_through_position<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg3: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg4: 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg5: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg6: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg7: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg8: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg9: 0x2::coin::Coin<T0>, arg10: u64, arg11: 0x1::option::Option<address>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, 0x2::coin::Coin<T1>) {
        check_platform<T0, T1>(arg0, arg1, arg2);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        assert!(!arg0.wound_down, 817);
        mark_sell<T0, T1>(arg0, arg13);
        let v0 = *0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(&v0);
        let v2 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, &arg4, arg5, arg7, arg8, v1, arg12);
        let v3 = basket_value<T0, T1>(arg0, &v2);
        let v4 = 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::bind_sender(arg3, arg11, arg13);
        let v5 = leverage_extra<T0, T1>(arg0, &v0, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::trade_fee_bps(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(&v0)), &v2);
        let v6 = if (in_danger<T0, T1>(arg0, &v0, &v2, &arg4)) {
            v3 - margin_of(&v2)
        } else {
            v3
        };
        let v7 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::sell(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(&v0), v5, 0x1::option::is_some<address>(&v4), arg0.k, arg0.x, 0x2::balance::value<T0>(&arg0.tokens), arg0.virtual_shares, v6, 0x2::coin::value<T0>(&arg9));
        let (_, _, _, _, v12, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::sell_parts(&v7);
        let v16 = arg4;
        if (v12 > 0x2::balance::value<T1>(&arg0.cash)) {
            let v17 = v12 - 0x2::balance::value<T1>(&arg0.cash);
            let v18 = v17;
            let (v19, v20, _, v22, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot_parts(&v2);
            let v26 = if (v19 < v17) {
                v19
            } else {
                v17
            };
            if (v26 > 0) {
                0x2::balance::join<T1>(&mut arg0.cash, 0x2::coin::into_balance<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::withdraw<T1>(&arg0.venue, arg5, arg6, v26, arg13)));
                v18 = v17 - v26;
            };
            if (v18 > 0) {
                assert!(v20 > v18, 809);
                let v27 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::size_for_up<T1>(&arg0.venue, &v16, arg7, arg8, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::close_units<T1>(&arg0.venue, &v16, arg7, arg8, &v2, v18, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_sell_slippage_bps(&v0) + 10, v1, arg12), v1, arg12);
                let v28 = if (v27 > v22) {
                    v22
                } else {
                    v27
                };
                let v29 = if (v22 == 0) {
                    v18
                } else {
                    0
                };
                let v30 = v29;
                if (v28 > 0) {
                    let (v31, v32) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::trade<T1>(&arg0.venue, v16, arg5, arg7, arg8, false, v28, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_sell_slippage_bps(&v0), v1, arg12, arg13);
                    v16 = v31;
                    let v33 = if (v32 > v28) {
                        v28
                    } else {
                        v32
                    };
                    v30 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::math::mul_div(v18, v33, v28);
                };
                let v34 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::deallocate<T1>(&arg0.venue, &mut v16, arg5, arg7, arg8, v30, arg12);
                if (v34 > 0) {
                    0x2::balance::join<T1>(&mut arg0.cash, 0x2::coin::into_balance<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::withdraw<T1>(&arg0.venue, arg5, arg6, v34, arg13)));
                };
            };
        };
        let v35 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, &v16, arg5, arg7, arg8, v1, arg12);
        let v36 = basket_value<T0, T1>(arg0, &v35);
        let v37 = if (v3 > v36) {
            v3 - v36
        } else {
            0
        };
        (v16, settle_sell<T0, T1>(arg0, arg1, arg2, arg3, arg9, v6, v37, v5, arg10, v4, arg13))
    }

    public fun sell_value<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg5: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg6: &0x2::clock::Clock) : (u64, bool) {
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1);
        let v1 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::snapshot<T1>(&arg0.venue, arg2, arg3, arg4, arg5, 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::max_oracle_age_ms(v0), arg6);
        let v2 = in_danger<T0, T1>(arg0, v0, &v1, arg2);
        let v3 = if (v2) {
            basket_value<T0, T1>(arg0, &v1) - margin_of(&v1)
        } else {
            basket_value<T0, T1>(arg0, &v1)
        };
        (v3, v2)
    }

    public fun sell_wound_down<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg3: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg4: 0x2::coin::Coin<T0>, arg5: u64, arg6: 0x1::option::Option<address>, arg7: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        check_platform<T0, T1>(arg0, arg1, arg2);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        assert!(arg0.wound_down, 818);
        mark_sell<T0, T1>(arg0, arg7);
        let v0 = 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::bind_sender(arg3, arg6, arg7);
        let v1 = 0x2::balance::value<T1>(&arg0.cash);
        settle_sell<T0, T1>(arg0, arg1, arg2, arg3, arg4, v1, 0, 0, arg5, v0, arg7)
    }

    fun settle<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0x2::clock::Clock) {
        distribute_fees<T0, T1>(arg0);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::modes::release<T1>(&mut arg0.id, 0x2::clock::timestamp_ms(arg1));
    }

    public fun settle_funding<T0, T1>(arg0: &Pool<T0, T1>, arg1: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg2: &0x9237337d846fc90b0a7acbdee4ab91809298691873d28e1d64d91e6303ff6ba4::price_feed_storage::PriceFeedStorage, arg3: &0x2::clock::Clock) {
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::settle_funding<T1>(&arg0.venue, arg1, arg2, arg3);
    }

    fun settle_sell<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg3: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg4: 0x2::coin::Coin<T0>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: 0x1::option::Option<address>, arg10: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::sell(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::split(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::params(arg1)), arg7, 0x1::option::is_some<address>(&arg9), arg0.k, arg0.x, 0x2::balance::value<T0>(&arg0.tokens), arg0.virtual_shares, arg5, 0x2::coin::value<T0>(&arg4));
        let (v1, _, _, v4, v5, v6, v7, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::sell_parts(&v0);
        let v9 = v4;
        assert!(v6 > arg6, 807);
        let v10 = v6 - arg6;
        assert!(v10 >= arg8, 807);
        let v11 = v5 - arg6;
        assert!(0x2::balance::value<T1>(&arg0.cash) >= v11, 809);
        let v12 = 0x2::balance::split<T1>(&mut arg0.cash, v11);
        let (_, v14, v15, v16, _, v18) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::parts(&v9);
        0x2::balance::join<T1>(&mut arg0.creator_fees, 0x2::balance::split<T1>(&mut v12, v14));
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::credit<T1>(arg2, arg3, 0x2::balance::split<T1>(&mut v12, v15), 0x2::balance::split<T1>(&mut v12, v16), 0x2::balance::split<T1>(&mut v12, v18), arg9);
        0x2::balance::join<T0>(&mut arg0.tokens, 0x2::coin::into_balance<T0>(arg4));
        arg0.x = v7;
        let v19 = Traded{
            pool         : 0x2::object::id<Pool<T0, T1>>(arg0),
            trader       : 0x2::tx_context::sender(arg10),
            buy          : false,
            usdc         : v10,
            tokens       : v1,
            fee          : fee_total(&v9),
            referrer     : arg9,
            x            : arg0.x,
            y            : 0x2::balance::value<T0>(&arg0.tokens),
            basket_value : 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::basket_after_sell(arg5, v5),
        };
        0x2::event::emit<Traded>(v19);
        0x2::coin::from_balance<T1>(v12, arg10)
    }

    public fun snipe_window<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        (arg0.opened_ms, arg0.snipe_window_ms)
    }

    public fun state<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64, u64, u64, u64, u64) {
        (arg0.x, 0x2::balance::value<T0>(&arg0.tokens), arg0.virtual_shares, 0x2::balance::value<T1>(&arg0.cash), 0x2::balance::value<T1>(&arg0.creator_fees), arg0.burned)
    }

    fun take_buy<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &mut 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Treasury<T1>, arg2: &mut 0x5bb7750b5bd6bdd7babb22a8e38aa4789cf4624f7e87e9ca53802c72e33141ef::referral::Registry, arg3: 0x2::balance::Balance<T1>, arg4: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::Parts, arg5: 0x1::option::Option<address>, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let (_, v1, v2, v3, _, v5) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::fees::parts(arg4);
        0x2::balance::join<T1>(&mut arg0.creator_fees, 0x2::balance::split<T1>(&mut arg3, v1));
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::credit<T1>(arg1, arg2, 0x2::balance::split<T1>(&mut arg3, v2), 0x2::balance::split<T1>(&mut arg3, v3), 0x2::balance::split<T1>(&mut arg3, v5), arg5);
        0x2::balance::join<T1>(&mut arg0.cash, arg3);
        arg0.x = arg7;
        0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg0.tokens, arg6), arg8)
    }

    fun tokens_value(arg0: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::BuyQuote) : u64 {
        let (v0, _, _, _, _, _, _) = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::pricing::buy_parts(arg0);
        v0
    }

    public fun wind_down<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config, arg2: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::clearing_house::ClearingHouse<T1>, arg3: &mut 0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::account::Account<T1>, arg4: &0x3ec740df8428aa9c93aaef7f8cc1542ac3194fd014826b51bfe245346d64efc7::registry::Registry, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::object::id<0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::Config>(arg1) == arg0.config, 815);
        0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::config::assert_version(arg1);
        let v0 = 0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::close_at_settlement<T1>(&arg0.venue, arg2, arg3);
        if (v0 > 0) {
            0x2::balance::join<T1>(&mut arg0.cash, 0x2::coin::into_balance<T1>(0xca7983361bbe70454d5536629a88411f472245b63839a639530be838499e0b75::venue::withdraw<T1>(&arg0.venue, arg3, arg4, v0, arg5)));
        };
        arg0.wound_down = true;
        let v1 = WoundDown{
            pool      : 0x2::object::id<Pool<T0, T1>>(arg0),
            recovered : v0,
            cash      : 0x2::balance::value<T1>(&arg0.cash),
            first     : !arg0.wound_down,
        };
        0x2::event::emit<WoundDown>(v1);
    }

    // decompiled from Move bytecode v7
}

