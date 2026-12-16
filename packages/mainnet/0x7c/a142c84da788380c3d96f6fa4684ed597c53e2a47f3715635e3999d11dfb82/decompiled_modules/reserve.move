module 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve {
    struct Reserve<phantom T0> has store, key {
        id: 0x2::object::UID,
        lending_market_id: 0x2::object::ID,
        array_index: u64,
        coin_type: 0x1::type_name::TypeName,
        config: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::cell::Cell<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>,
        mint_decimals: u8,
        price_identifier: 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::PriceIdentifier,
        price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        smoothed_price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        price_last_update_timestamp_s: u64,
        available_amount: u64,
        ctoken_supply: u64,
        borrowed_amount: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        cumulative_borrow_rate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        interest_last_update_timestamp_s: u64,
        unclaimed_spread_fees: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        attributed_borrow_value: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        deposits_pool_reward_manager: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager,
        borrows_pool_reward_manager: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager,
    }

    struct CToken<phantom T0, phantom T1> has drop {
        dummy_field: bool,
    }

    struct LiquidityRequest<phantom T0, phantom T1> {
        amount: u64,
        fee: u64,
    }

    struct BalanceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StakerKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StakerValidatorKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ReservePauseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RateLimiterExemptKey has copy, drop, store {
        dummy_field: bool,
    }

    struct HoldOverrideKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PriceGuardKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ConfidenceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RawPriceKey has copy, drop, store {
        dummy_field: bool,
    }

    struct EmaStateKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PriceGuard has store {
        max_price_change_bps: u64,
        min_update_interval_s: u64,
        price_anchor: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        smoothed_price_anchor: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        anchor_timestamp_s: u64,
    }

    struct RawPrice has drop, store {
        price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        smoothed_price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
    }

    struct Balances<phantom T0, phantom T1> has store {
        available_amount: 0x2::balance::Balance<T1>,
        ctoken_supply: 0x2::balance::Supply<CToken<T0, T1>>,
        fees: 0x2::balance::Balance<T1>,
        ctoken_fees: 0x2::balance::Balance<CToken<T0, T1>>,
        deposited_ctokens: 0x2::balance::Balance<CToken<T0, T1>>,
    }

    struct InterestUpdateEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        cumulative_borrow_rate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        available_amount: u64,
        borrowed_amount: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        unclaimed_spread_fees: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        ctoken_supply: u64,
        borrow_interest_paid: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        spread_fee: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        supply_interest_earned: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        borrow_interest_paid_usd_estimate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        protocol_fee_usd_estimate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        supply_interest_earned_usd_estimate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
    }

    struct ReserveAssetDataEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        available_amount: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        supply_amount: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        borrowed_amount: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        available_amount_usd_estimate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        supply_amount_usd_estimate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        borrowed_amount_usd_estimate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        borrow_apr: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        supply_apr: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        ctoken_supply: u64,
        cumulative_borrow_rate: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        smoothed_price: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        price_last_update_timestamp_s: u64,
    }

    struct ReserveWitness has drop {
        dummy_field: bool,
    }

    struct ClaimStakingRewardsEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        amount: u64,
    }

    struct HoldOverride has copy, drop, store {
        borrow_generation: u64,
        withdraw_generation: u64,
    }

    public fun price_identifier<T0>(arg0: &Reserve<T0>) : &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::PriceIdentifier {
        &arg0.price_identifier
    }

    public(friend) fun emit_reserve_added<T0: drop, T1>(arg0: T0, arg1: address, arg2: &Reserve<T1>) {
        let v0 = config<T1>(arg2);
        let (v1, v2, v3, v4) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ema_pause_settings(v0);
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_reserve_added<T0>(arg0, arg1, 0x2::object::id_address<Reserve<T1>>(arg2), arg2.coin_type, 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::get_bytes(&arg2.price_identifier), 0x2::bcs::to_bytes<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier_bps(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::min_confidence_ratio(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::max_staleness_seconds(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_anchor_bps(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_threshold_bps(v0), v1, v2, v3, v4);
    }

    public(friend) fun emit_reserve_config_updated<T0: drop, T1>(arg0: T0, arg1: address, arg2: &Reserve<T1>) {
        let v0 = config<T1>(arg2);
        let (v1, v2, v3, v4) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ema_pause_settings(v0);
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_reserve_config_updated<T0>(arg0, arg1, 0x2::object::id_address<Reserve<T1>>(arg2), 0x2::bcs::to_bytes<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier_bps(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::min_confidence_ratio(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::max_staleness_seconds(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_anchor_bps(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_threshold_bps(v0), v1, v2, v3, v4);
    }

    public(friend) fun apply_price_update<T0>(arg0: &mut Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg4: &0x2::clock::Clock) {
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::lt(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0), arg1), 4);
        let v0 = 0x2::clock::timestamp_ms(arg4) / 1000;
        assert_confidence_margin_within_bound(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier(config<T0>(arg0)), arg3);
        let (v1, v2) = if (!has_price_guard<T0>(arg0)) {
            (arg1, arg2)
        } else {
            let v3 = PriceGuardKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v3);
            let v5 = v4.max_price_change_bps;
            let v6 = v4.price_anchor;
            let v7 = v4.smoothed_price_anchor;
            let v8 = v7;
            let v9 = v6;
            if (v5 > 0 && v0 - v4.anchor_timestamp_s >= v4.min_update_interval_s) {
                let v10 = next_anchor(v6, arg0.price, arg1, v5);
                v9 = v10;
                let v11 = next_anchor(v7, arg0.smoothed_price, arg2, v5);
                v8 = v11;
                let v12 = PriceGuardKey{dummy_field: false};
                let v13 = 0x2::dynamic_field::borrow_mut<PriceGuardKey, PriceGuard>(&mut arg0.id, v12);
                v13.price_anchor = v10;
                v13.smoothed_price_anchor = v11;
                v13.anchor_timestamp_s = v0;
            };
            (clamp_to_band(v9, arg1, v5), clamp_to_band(v8, arg2, v5))
        };
        record_confidence<T0>(arg0, arg3, arg1);
        arg0.price = v1;
        arg0.smoothed_price = v2;
        arg0.price_last_update_timestamp_s = v0;
        if (has_price_guard<T0>(arg0)) {
            set_raw_price<T0>(arg0, arg1, arg2);
        };
    }

    public fun array_index<T0>(arg0: &Reserve<T0>) : u64 {
        arg0.array_index
    }

    public(friend) fun assert_band_below_liquidation_buffer(arg0: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg1: u64) {
        if (arg1 == 0) {
            return
        };
        let v0 = (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::close_ltv_pct(arg0) as u64);
        if (v0 > 0) {
            assert!(arg1 < 10000, 12);
            let v1 = 10000 - arg1;
            assert!(v1 * v1 * v0 > (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::open_ltv_pct(arg0) as u64) * 10000 * (10000 + arg1), 12);
        };
    }

    fun assert_confidence_margin_within_bound(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)) || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            return
        };
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::lt(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg1, arg2), arg0), 14);
    }

    public fun assert_price_is_fresh<T0>(arg0: &Reserve<T0>, arg1: &0x2::clock::Clock) {
        assert!(is_price_fresh<T0>(arg0, arg1), 0);
    }

    public fun available_amount<T0>(arg0: &Reserve<T0>) : u64 {
        arg0.available_amount
    }

    public fun balances<T0, T1>(arg0: &Reserve<T0>) : &Balances<T0, T1> {
        let v0 = BalanceKey{dummy_field: false};
        0x2::dynamic_field::borrow<BalanceKey, Balances<T0, T1>>(&arg0.id, v0)
    }

    public fun balances_available_amount<T0, T1>(arg0: &Balances<T0, T1>) : &0x2::balance::Balance<T1> {
        &arg0.available_amount
    }

    public fun balances_ctoken_fees<T0, T1>(arg0: &Balances<T0, T1>) : &0x2::balance::Balance<CToken<T0, T1>> {
        &arg0.ctoken_fees
    }

    public fun balances_ctoken_supply<T0, T1>(arg0: &Balances<T0, T1>) : &0x2::balance::Supply<CToken<T0, T1>> {
        &arg0.ctoken_supply
    }

    public fun balances_fees<T0, T1>(arg0: &Balances<T0, T1>) : &0x2::balance::Balance<T1> {
        &arg0.fees
    }

    public(friend) fun borrow_liquidity<T0, T1>(arg0: &mut Reserve<T0>, arg1: u64) : LiquidityRequest<T0, T1> {
        let v0 = calculate_borrow_fee<T0>(arg0, arg1);
        let v1 = arg1 + v0;
        arg0.available_amount = arg0.available_amount - v1;
        arg0.borrowed_amount = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg0.borrowed_amount, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v1));
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::le(arg0.borrowed_amount, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_limit(config<T0>(arg0)))), 3);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::le(market_value_upper_bound<T0>(arg0, arg0.borrowed_amount), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_limit_usd(config<T0>(arg0)))), 3);
        assert!(arg0.available_amount >= 100 && arg0.ctoken_supply >= 100, 5);
        log_reserve_data<T0>(arg0);
        LiquidityRequest<T0, T1>{
            amount : v1,
            fee    : v0,
        }
    }

    public fun borrowed_amount<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.borrowed_amount
    }

    public fun borrows_pool_reward_manager<T0>(arg0: &Reserve<T0>) : &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager {
        &arg0.borrows_pool_reward_manager
    }

    public(friend) fun borrows_pool_reward_manager_mut<T0>(arg0: &mut Reserve<T0>) : &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager {
        &mut arg0.borrows_pool_reward_manager
    }

    public fun calculate_borrow_fee<T0>(arg0: &Reserve<T0>, arg1: u64) : u64 {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_fee(config<T0>(arg0))))
    }

    public(friend) fun calculate_capped_liquidation_bonus<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = config<T0>(arg0);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::gt(arg2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(arg1, arg2), arg2), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::liquidation_bonus(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::protocol_liquidation_fee(v0)))
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::liquidation_bonus(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::protocol_liquidation_fee(v0))
        }
    }

    public fun calculate_utilization_rate<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount), arg0.unclaimed_spread_fees), arg0.borrowed_amount);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(v0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(arg0.borrowed_amount, v0)
        }
    }

    public(friend) fun change_price_feed_pro_compatible<T0>(arg0: &mut Reserve<T0>, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg2: &0x2::clock::Clock) {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::get_pyth_price_for_config(arg1, arg2, config<T0>(arg0));
        arg0.price_identifier = 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::from_byte_vec(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::price_identifier_bytes(&v0));
        arg0.price_last_update_timestamp_s = 0;
        drop_ema_state<T0>(arg0);
        reseed_price_guard_anchors<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::spot_price_pro(&v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::ema_price_pro(&v0), arg2);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::spot_price_pro(&v0);
        if (0x1::option::is_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(&v1)) {
            let v2 = 0x1::option::destroy_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(v1);
            let v3 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::conf_pro(&v0);
            assert_confidence_margin_within_bound(v2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier(config<T0>(arg0)), v3);
            record_confidence<T0>(arg0, v3, v2);
        };
    }

    public(friend) fun claim_fees<T0, T1>(arg0: &mut Reserve<T0>, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<CToken<T0, T1>>, 0x2::balance::Balance<T1>) {
        let v0 = BalanceKey{dummy_field: false};
        let v1 = 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v0);
        let v2 = 0x2::balance::withdraw_all<T1>(&mut v1.fees);
        if (arg0.available_amount >= 100) {
            let v3 = LiquidityRequest<T0, T1>{
                amount : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(arg0.unclaimed_spread_fees, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount - 100))),
                fee    : 0,
            };
            if (0x1::type_name::with_defining_ids<T1>() == 0x1::type_name::with_defining_ids<0x2::sui::SUI>()) {
                unstake_sui_from_staker<T0, T1>(arg0, &v3, arg1, arg2);
            };
            let v4 = fulfill_liquidity_request<T0, T1>(arg0, v3);
            arg0.unclaimed_spread_fees = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(arg0.unclaimed_spread_fees, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x2::balance::value<T1>(&v4)));
            arg0.available_amount = arg0.available_amount - 0x2::balance::value<T1>(&v4);
            0x2::balance::join<T1>(&mut v2, v4);
        };
        (0x2::balance::withdraw_all<CToken<T0, T1>>(&mut v1.ctoken_fees), v2)
    }

    public(friend) fun clamp_to_band(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        if (arg2 == 0 || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            return arg1
        };
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from_bps(arg2);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::max(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), v0))), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), v0)))
    }

    public(friend) fun clear_tripped_hold_override<T0: drop, T1>(arg0: T0, arg1: address, arg2: &mut Reserve<T1>, arg3: bool, arg4: bool) {
        let v0 = hold_override<T1>(arg2);
        let v1 = if (arg3) {
            0
        } else {
            v0.borrow_generation
        };
        let v2 = if (arg4) {
            0
        } else {
            v0.withdraw_generation
        };
        let v3 = new_hold_override(v1, v2);
        if (v3 == v0) {
            return
        };
        set_hold_override<T1>(arg2, v3);
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_reserve_hold_override<T0>(arg0, arg1, 0x2::object::id_address<Reserve<T1>>(arg2), v3.borrow_generation, v3.withdraw_generation);
    }

    public fun coin_type<T0>(arg0: &Reserve<T0>) : 0x1::type_name::TypeName {
        arg0.coin_type
    }

    public(friend) fun compound_interest<T0>(arg0: &mut Reserve<T0>, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1) / 1000;
        let v1 = v0 - arg0.interest_last_update_timestamp_s;
        if (v1 == 0) {
            return
        };
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::pow(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::calculate_apr(config<T0>(arg0), calculate_utilization_rate<T0>(arg0)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(31536000))), v1);
        arg0.cumulative_borrow_rate = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0.cumulative_borrow_rate, v2);
        let v3 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0.borrowed_amount, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(v2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1)));
        let v4 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(v3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::spread_fee(config<T0>(arg0)));
        arg0.unclaimed_spread_fees = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg0.unclaimed_spread_fees, v4);
        arg0.borrowed_amount = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg0.borrowed_amount, v3);
        arg0.interest_last_update_timestamp_s = v0;
        let v5 = InterestUpdateEvent{
            lending_market_id                   : 0x2::object::id_to_address(&arg0.lending_market_id),
            coin_type                           : arg0.coin_type,
            reserve_id                          : 0x2::object::uid_to_address(&arg0.id),
            cumulative_borrow_rate              : arg0.cumulative_borrow_rate,
            available_amount                    : arg0.available_amount,
            borrowed_amount                     : arg0.borrowed_amount,
            unclaimed_spread_fees               : arg0.unclaimed_spread_fees,
            ctoken_supply                       : arg0.ctoken_supply,
            borrow_interest_paid                : v3,
            spread_fee                          : v4,
            supply_interest_earned              : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(v3, v4),
            borrow_interest_paid_usd_estimate   : market_value<T0>(arg0, v3),
            protocol_fee_usd_estimate           : market_value<T0>(arg0, v4),
            supply_interest_earned_usd_estimate : market_value<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(v3, v4)),
        };
        0x2::event::emit<InterestUpdateEvent>(v5);
    }

    public(friend) fun confidence_margin_fraction<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier(config<T0>(arg0));
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(v0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            return 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(v0, stored_confidence_fraction<T0>(arg0))
    }

    public fun config<T0>(arg0: &Reserve<T0>) : &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::cell::get<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>(&arg0.config)
    }

    public(friend) fun config_mut<T0>(arg0: &mut Reserve<T0>) : &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::cell::get_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>(&mut arg0.config)
    }

    fun create_reserve_internal<T0, T1>(arg0: 0x2::object::ID, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg2: u64, arg3: u8, arg4: 0x1::option::Option<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>, arg5: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg6: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg7: 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::PriceIdentifier, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : Reserve<T0> {
        let v0 = unwrap_spot_price(arg4);
        assert_confidence_margin_within_bound(v0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier(&arg1), arg6);
        let v1 = Reserve<T0>{
            id                               : 0x2::object::new(arg9),
            lending_market_id                : arg0,
            array_index                      : arg2,
            coin_type                        : 0x1::type_name::with_defining_ids<T1>(),
            config                           : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::cell::new<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>(arg1),
            mint_decimals                    : arg3,
            price_identifier                 : arg7,
            price                            : v0,
            smoothed_price                   : arg5,
            price_last_update_timestamp_s    : 0x2::clock::timestamp_ms(arg8) / 1000,
            available_amount                 : 0,
            ctoken_supply                    : 0,
            borrowed_amount                  : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
            cumulative_borrow_rate           : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1),
            interest_last_update_timestamp_s : 0x2::clock::timestamp_ms(arg8) / 1000,
            unclaimed_spread_fees            : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
            attributed_borrow_value          : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
            deposits_pool_reward_manager     : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::new_pool_reward_manager(arg9),
            borrows_pool_reward_manager      : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::new_pool_reward_manager(arg9),
        };
        let v2 = &mut v1;
        record_confidence<T0>(v2, arg6, v0);
        let v3 = BalanceKey{dummy_field: false};
        let v4 = CToken<T0, T1>{dummy_field: false};
        let v5 = Balances<T0, T1>{
            available_amount  : 0x2::balance::zero<T1>(),
            ctoken_supply     : 0x2::balance::create_supply<CToken<T0, T1>>(v4),
            fees              : 0x2::balance::zero<T1>(),
            ctoken_fees       : 0x2::balance::zero<CToken<T0, T1>>(),
            deposited_ctokens : 0x2::balance::zero<CToken<T0, T1>>(),
        };
        0x2::dynamic_field::add<BalanceKey, Balances<T0, T1>>(&mut v1.id, v3, v5);
        v1
    }

    public(friend) fun create_reserve_pro_compatible<T0, T1>(arg0: 0x2::object::ID, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg2: u64, arg3: u8, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : Reserve<T0> {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::assert_confidence_multiplier_below_ratio(&arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::assert_max_apr_within_cap(&arg1);
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::get_pyth_price_for_config(arg4, arg5, &arg1);
        create_reserve_internal<T0, T1>(arg0, arg1, arg2, arg3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::spot_price_pro(&v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::ema_price_pro(&v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::conf_pro(&v0), 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::from_byte_vec(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::price_identifier_bytes(&v0)), arg5, arg6)
    }

    public fun ctoken_market_value<T0>(arg0: &Reserve<T0>, arg1: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        market_value<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1), ctoken_ratio<T0>(arg0)))
    }

    public fun ctoken_market_value_lower_bound<T0>(arg0: &Reserve<T0>, arg1: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        market_value_lower_bound<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1), ctoken_ratio<T0>(arg0)))
    }

    public fun ctoken_market_value_upper_bound<T0>(arg0: &Reserve<T0>, arg1: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        market_value_upper_bound<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg1), ctoken_ratio<T0>(arg0)))
    }

    public fun ctoken_ratio<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        ctoken_ratio_from<T0>(arg0, total_supply<T0>(arg0))
    }

    fun ctoken_ratio_from<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        if (arg0.ctoken_supply == 0 || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1)
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.ctoken_supply))
        }
    }

    public fun ctoken_supply<T0>(arg0: &Reserve<T0>) : u64 {
        arg0.ctoken_supply
    }

    public fun cumulative_borrow_rate<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.cumulative_borrow_rate
    }

    public(friend) fun deduct_liquidation_fee<T0, T1>(arg0: &mut Reserve<T0>, arg1: &mut 0x2::balance::Balance<CToken<T0, T1>>, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : (u64, u64) {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::protocol_liquidation_fee(config<T0>(arg0)), arg2);
        let v1 = if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(v0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            0
        } else {
            0x1::u64::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(v0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(arg2, v0)), v0)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x2::balance::value<CToken<T0, T1>>(arg1)))), 0x2::balance::value<CToken<T0, T1>>(arg1) - 1)
        };
        if (v1 > 0) {
            let v2 = BalanceKey{dummy_field: false};
            0x2::balance::join<CToken<T0, T1>>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v2).ctoken_fees, 0x2::balance::split<CToken<T0, T1>>(arg1, v1));
        };
        (v1, 0x2::balance::value<CToken<T0, T1>>(arg1) - 0x1::u64::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(arg3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), arg2))), 0x2::balance::value<CToken<T0, T1>>(arg1)))
    }

    public(friend) fun deposit_ctokens<T0, T1>(arg0: &mut Reserve<T0>, arg1: 0x2::balance::Balance<CToken<T0, T1>>) {
        log_reserve_data<T0>(arg0);
        let v0 = BalanceKey{dummy_field: false};
        0x2::balance::join<CToken<T0, T1>>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v0).deposited_ctokens, arg1);
    }

    public(friend) fun deposit_liquidity_and_mint_ctokens<T0, T1>(arg0: &mut Reserve<T0>, arg1: 0x2::balance::Balance<T1>) : 0x2::balance::Balance<CToken<T0, T1>> {
        let v0 = if (arg0.ctoken_supply == 0) {
            0x2::balance::value<T1>(&arg1)
        } else {
            let v1 = total_supply<T0>(arg0);
            if (is_in_deficit_from<T0>(arg0, v1)) {
                abort 10
            };
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x2::balance::value<T1>(&arg1)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.ctoken_supply)), v1))
        };
        arg0.available_amount = arg0.available_amount + 0x2::balance::value<T1>(&arg1);
        arg0.ctoken_supply = arg0.ctoken_supply + v0;
        let v2 = total_supply<T0>(arg0);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::le(v2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::deposit_limit(config<T0>(arg0)))), 2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::le(market_value_upper_bound<T0>(arg0, v2), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::deposit_limit_usd(config<T0>(arg0)))), 2);
        log_reserve_data<T0>(arg0);
        let v3 = BalanceKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v3);
        0x2::balance::join<T1>(&mut v4.available_amount, arg1);
        0x2::balance::increase_supply<CToken<T0, T1>>(&mut v4.ctoken_supply, v0)
    }

    public fun deposits_pool_reward_manager<T0>(arg0: &Reserve<T0>) : &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager {
        &arg0.deposits_pool_reward_manager
    }

    public(friend) fun deposits_pool_reward_manager_mut<T0>(arg0: &mut Reserve<T0>) : &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager {
        &mut arg0.deposits_pool_reward_manager
    }

    fun drop_ema_state<T0>(arg0: &mut Reserve<T0>) {
        let v0 = EmaStateKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<EmaStateKey>(&arg0.id, v0)) {
            let v1 = EmaStateKey{dummy_field: false};
            0x2::dynamic_field::remove<EmaStateKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::EmaState>(&mut arg0.id, v1);
        };
    }

    public(friend) fun ema_trip<T0>(arg0: &mut Reserve<T0>, arg1: &0x2::clock::Clock) : bool {
        let (v0, v1, v2, v3) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ema_pause_settings(config<T0>(arg0));
        if (v1 == 0 && v3 == 0) {
            return false
        };
        let v4 = EmaStateKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<EmaStateKey>(&arg0.id, v4)) {
            let v5 = EmaStateKey{dummy_field: false};
            0x2::dynamic_field::add<EmaStateKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::EmaState>(&mut arg0.id, v5, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::new_state(unclamped_price<T0>(arg0), 0x2::clock::timestamp_ms(arg1) / 1000));
            return false
        };
        let v6 = EmaStateKey{dummy_field: false};
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::on_refresh(0x2::dynamic_field::borrow_mut<EmaStateKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::EmaState>(&mut arg0.id, v6), unclamped_price<T0>(arg0), 0x2::clock::timestamp_ms(arg1) / 1000, v0, v1, v2, v3)
    }

    public(friend) fun emit_auto_hold_tripped<T0: drop, T1>(arg0: T0, arg1: address, arg2: &Reserve<T1>, arg3: u8, arg4: u64) {
        let v0 = config<T1>(arg2);
        let v1 = if (arg3 == 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_ema_gap()) {
            let v2 = EmaStateKey{dummy_field: false};
            0x2::dynamic_field::exists_<EmaStateKey>(&arg2.id, v2)
        } else {
            false
        };
        if (v1) {
            let v3 = EmaStateKey{dummy_field: false};
            let v4 = 0x2::dynamic_field::borrow<EmaStateKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::EmaState>(&arg2.id, v3);
            let (_, v6, _, v8) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ema_pause_settings(v0);
            0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_ema_pause_tripped<T0>(arg0, arg1, 0x2::object::id_address<Reserve<T1>>(arg2), arg2.coin_type, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(unclamped_price<T1>(arg2)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::fast(v4)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::slow(v4)), v6, v8, arg4);
        } else {
            let v9 = if (arg3 == 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_stablecoin_depeg()) {
                let v10 = stable_pause_trip_gap_bps<T1>(arg2);
                0x1::option::is_some<u64>(&v10)
            } else {
                false
            };
            if (v9) {
                0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_stable_pause_tripped<T0>(arg0, arg1, 0x2::object::id_address<Reserve<T1>>(arg2), arg2.coin_type, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(unclamped_price<T1>(arg2)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_anchor_bps(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_threshold_bps(v0), 0x1::option::destroy_some<u64>(stable_pause_trip_gap_bps<T1>(arg2)), arg4);
            };
        };
    }

    public(friend) fun forgive_debt<T0>(arg0: &mut Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        arg0.borrowed_amount = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(arg0.borrowed_amount, arg1);
        assert!(arg0.ctoken_supply == 0 || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(total_supply<T0>(arg0)) >= (arg0.ctoken_supply as u256), 11);
        log_reserve_data<T0>(arg0);
    }

    public(friend) fun fulfill_liquidity_request<T0, T1>(arg0: &mut Reserve<T0>, arg1: LiquidityRequest<T0, T1>) : 0x2::balance::Balance<T1> {
        let LiquidityRequest {
            amount : v0,
            fee    : v1,
        } = arg1;
        let v2 = BalanceKey{dummy_field: false};
        let v3 = 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v2);
        let v4 = 0x2::balance::split<T1>(&mut v3.available_amount, v0);
        0x2::balance::join<T1>(&mut v3.fees, 0x2::balance::split<T1>(&mut v4, v1));
        v4
    }

    public(friend) fun grow_by(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0, arg1))
    }

    public fun has_price_guard<T0>(arg0: &Reserve<T0>) : bool {
        let v0 = PriceGuardKey{dummy_field: false};
        0x2::dynamic_field::exists_<PriceGuardKey>(&arg0.id, v0)
    }

    public fun hold_override<T0>(arg0: &Reserve<T0>) : HoldOverride {
        let v0 = HoldOverrideKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<HoldOverrideKey>(&arg0.id, v0)) {
            let v2 = HoldOverrideKey{dummy_field: false};
            *0x2::dynamic_field::borrow<HoldOverrideKey, HoldOverride>(&arg0.id, v2)
        } else {
            new_hold_override(0, 0)
        }
    }

    public fun hold_override_borrow_generation(arg0: &HoldOverride) : u64 {
        arg0.borrow_generation
    }

    public fun hold_override_withdraw_generation(arg0: &HoldOverride) : u64 {
        arg0.withdraw_generation
    }

    public(friend) fun init_staker<T0, T1: drop>(arg0: &mut Reserve<T0>, arg1: 0x2::coin::TreasuryCap<T1>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = StakerKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists_<StakerKey>(&arg0.id, v0), 8);
        assert!(0x1::type_name::with_defining_ids<T1>() == 0x1::type_name::with_defining_ids<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>(), 7);
        let v1 = StakerKey{dummy_field: false};
        0x2::dynamic_field::add<StakerKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::Staker<T1>>(&mut arg0.id, v1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::create_staker<T1>(arg1, arg2));
    }

    public fun interest_last_update_timestamp_s<T0>(arg0: &Reserve<T0>) : u64 {
        arg0.interest_last_update_timestamp_s
    }

    fun is_in_deficit_from<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : bool {
        arg0.ctoken_supply > 0 && 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))
    }

    public(friend) fun is_no_hold_override(arg0: &HoldOverride) : bool {
        *arg0 == new_hold_override(0, 0)
    }

    public fun is_paused<T0>(arg0: &Reserve<T0>) : bool {
        let v0 = ReservePauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<ReservePauseKey>(&arg0.id, v0)) {
            let v2 = ReservePauseKey{dummy_field: false};
            *0x2::dynamic_field::borrow<ReservePauseKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    public(friend) fun is_price_fresh<T0>(arg0: &Reserve<T0>, arg1: &0x2::clock::Clock) : bool {
        0x2::clock::timestamp_ms(arg1) / 1000 - arg0.price_last_update_timestamp_s <= 0
    }

    public fun is_rate_limiter_exempt<T0>(arg0: &Reserve<T0>) : bool {
        let v0 = RateLimiterExemptKey{dummy_field: false};
        0x2::dynamic_field::exists_<RateLimiterExemptKey>(&arg0.id, v0)
    }

    public(friend) fun join_fees<T0, T1>(arg0: &mut Reserve<T0>, arg1: 0x2::balance::Balance<T1>) {
        let v0 = BalanceKey{dummy_field: false};
        0x2::balance::join<T1>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v0).fees, arg1);
    }

    public(friend) fun liquidity_request_amount<T0, T1>(arg0: &LiquidityRequest<T0, T1>) : u64 {
        arg0.amount
    }

    public(friend) fun liquidity_request_fee<T0, T1>(arg0: &LiquidityRequest<T0, T1>) : u64 {
        arg0.fee
    }

    fun log_reserve_data<T0>(arg0: &Reserve<T0>) {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount);
        let v1 = total_supply<T0>(arg0);
        let v2 = calculate_utilization_rate<T0>(arg0);
        let v3 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::calculate_apr(config<T0>(arg0), v2);
        let v4 = unclamped_price<T0>(arg0);
        let v5 = ReserveWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_reserve::emit_reserve_asset_data_v2<ReserveWitness>(v5, 0x2::object::id_to_address(&arg0.lending_market_id), arg0.coin_type, 0x2::object::uid_to_address(&arg0.id), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(v1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(arg0.borrowed_amount), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(market_value<T0>(arg0, v0)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(market_value<T0>(arg0, v1)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(market_value<T0>(arg0, arg0.borrowed_amount)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(v3), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::calculate_supply_apr(config<T0>(arg0), v2, v3)), arg0.ctoken_supply, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(arg0.cumulative_borrow_rate), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(arg0.price), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(arg0.smoothed_price), arg0.price_last_update_timestamp_s, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(stored_confidence_fraction<T0>(arg0), v4)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(v4), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(unclamped_smoothed_price<T0>(arg0)));
    }

    public fun market_value<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        market_value_at<T0>(arg0, price<T0>(arg0), arg1)
    }

    public(friend) fun market_value_at<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg1, arg2), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::pow(10, arg0.mint_decimals)))
    }

    public fun market_value_lower_bound<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(price_lower_bound<T0>(arg0), arg1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::pow(10, arg0.mint_decimals)))
    }

    public fun market_value_upper_bound<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(price_upper_bound<T0>(arg0), arg1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::pow(10, arg0.mint_decimals)))
    }

    public fun max_borrow_amount<T0>(arg0: &Reserve<T0>) : u64 {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(100)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_limit(config<T0>(arg0))), arg0.borrowed_amount), usd_to_token_amount_lower_bound<T0>(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_limit_usd(config<T0>(arg0))), market_value_upper_bound<T0>(arg0, arg0.borrowed_amount))))))
    }

    public fun max_redeem_amount<T0>(arg0: &Reserve<T0>) : u64 {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(100)), ctoken_ratio<T0>(arg0)))
    }

    public(friend) fun new_hold_override(arg0: u64, arg1: u64) : HoldOverride {
        HoldOverride{
            borrow_generation   : arg0,
            withdraw_generation : arg1,
        }
    }

    public(friend) fun next_anchor(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg3: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            return arg2
        };
        let v0 = clamp_to_band(arg0, arg1, arg3);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(v0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            clamp_to_band(arg0, arg2, arg3)
        } else {
            v0
        }
    }

    public(friend) fun pool_reward_manager_mut<T0>(arg0: &mut Reserve<T0>, arg1: bool) : &mut 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::PoolRewardManager {
        if (arg1) {
            &mut arg0.deposits_pool_reward_manager
        } else {
            &mut arg0.borrows_pool_reward_manager
        }
    }

    public fun price<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.price
    }

    public(friend) fun price_guard_anchor<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = PriceGuardKey{dummy_field: false};
        0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v0).price_anchor
    }

    public(friend) fun price_guard_anchor_timestamp_s<T0>(arg0: &Reserve<T0>) : u64 {
        let v0 = PriceGuardKey{dummy_field: false};
        0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v0).anchor_timestamp_s
    }

    public(friend) fun price_guard_band_bps<T0>(arg0: &Reserve<T0>) : u64 {
        let v0 = PriceGuardKey{dummy_field: false};
        0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v0).max_price_change_bps
    }

    public(friend) fun price_guard_interval_s<T0>(arg0: &Reserve<T0>) : u64 {
        let v0 = PriceGuardKey{dummy_field: false};
        0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v0).min_update_interval_s
    }

    public(friend) fun price_guard_smoothed_anchor<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = PriceGuardKey{dummy_field: false};
        0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v0).smoothed_price_anchor
    }

    public(friend) fun price_last_update_timestamp_s<T0>(arg0: &Reserve<T0>) : u64 {
        arg0.price_last_update_timestamp_s
    }

    public fun price_lower_bound<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let (v0, _) = price_range<T0>(arg0);
        let v2 = v0;
        let v3 = EmaStateKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<EmaStateKey>(&arg0.id, v3)) {
            let v4 = EmaStateKey{dummy_field: false};
            v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::armed_floor(0x2::dynamic_field::borrow<EmaStateKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::ema_pause::EmaState>(&arg0.id, v4), config<T0>(arg0), v0);
        };
        shrink_by(v2, confidence_margin_fraction<T0>(arg0))
    }

    fun price_range<T0>(arg0: &Reserve<T0>) : (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        let v0 = RawPriceKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<RawPriceKey>(&arg0.id, v0)) {
            return (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(arg0.price, arg0.smoothed_price), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::max(arg0.price, arg0.smoothed_price))
        };
        let v1 = RawPriceKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<RawPriceKey, RawPrice>(&arg0.id, v1);
        (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(arg0.price, arg0.smoothed_price), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(v2.price, v2.smoothed_price)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::max(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::max(arg0.price, arg0.smoothed_price), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::max(v2.price, v2.smoothed_price)))
    }

    public fun price_upper_bound<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let (_, v1) = price_range<T0>(arg0);
        grow_by(v1, confidence_margin_fraction<T0>(arg0))
    }

    public(friend) fun rebalance_staker<T0>(arg0: &mut Reserve<T0>, arg1: &mut 0x3::sui_system::SuiSystemState, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = StakerKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists_<StakerKey>(&arg0.id, v0), 9);
        let v1 = StakerValidatorKey{dummy_field: false};
        let v2 = if (0x2::dynamic_field::exists_<StakerValidatorKey>(&arg0.id, v1)) {
            let v3 = StakerValidatorKey{dummy_field: false};
            *0x2::dynamic_field::borrow<StakerValidatorKey, address>(&arg0.id, v3)
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::default_validator()
        };
        let v4 = BalanceKey{dummy_field: false};
        let v5 = StakerKey{dummy_field: false};
        let v6 = 0x2::dynamic_field::borrow_mut<StakerKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::Staker<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>>(&mut arg0.id, v5);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::deposit<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>(v6, 0x2::balance::withdraw_all<0x2::sui::SUI>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, 0x2::sui::SUI>>(&mut arg0.id, v4).available_amount));
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::rebalance<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>(v6, v2, arg1, arg2);
        let v7 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::claim_fees<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>(v6, arg1, arg2);
        if (0x2::balance::value<0x2::sui::SUI>(&v7) > 0) {
            let v8 = ClaimStakingRewardsEvent{
                lending_market_id : 0x2::object::id_to_address(&arg0.lending_market_id),
                coin_type         : arg0.coin_type,
                reserve_id        : 0x2::object::uid_to_address(&arg0.id),
                amount            : 0x2::balance::value<0x2::sui::SUI>(&v7),
            };
            0x2::event::emit<ClaimStakingRewardsEvent>(v8);
            let v9 = BalanceKey{dummy_field: false};
            0x2::balance::join<0x2::sui::SUI>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, 0x2::sui::SUI>>(&mut arg0.id, v9).fees, v7);
        } else {
            0x2::balance::destroy_zero<0x2::sui::SUI>(v7);
        };
    }

    fun record_confidence<T0>(arg0: &mut Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        let v0 = if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(arg1, arg2)
        };
        let v1 = ConfidenceKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<ConfidenceKey>(&arg0.id, v1)) {
            let v2 = ConfidenceKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<ConfidenceKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(&mut arg0.id, v2) = v0;
        } else {
            let v3 = ConfidenceKey{dummy_field: false};
            0x2::dynamic_field::add<ConfidenceKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(&mut arg0.id, v3, v0);
        };
    }

    public(friend) fun redeem_ctokens<T0, T1>(arg0: &mut Reserve<T0>, arg1: 0x2::balance::Balance<CToken<T0, T1>>) : LiquidityRequest<T0, T1> {
        let v0 = total_supply<T0>(arg0);
        assert!(!is_in_deficit_from<T0>(arg0, v0), 10);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x2::balance::value<CToken<T0, T1>>(&arg1)), ctoken_ratio_from<T0>(arg0, v0)));
        arg0.available_amount = arg0.available_amount - v1;
        arg0.ctoken_supply = arg0.ctoken_supply - 0x2::balance::value<CToken<T0, T1>>(&arg1);
        assert!(arg0.available_amount >= 100 && arg0.ctoken_supply >= 100, 5);
        log_reserve_data<T0>(arg0);
        let v2 = BalanceKey{dummy_field: false};
        0x2::balance::decrease_supply<CToken<T0, T1>>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v2).ctoken_supply, arg1);
        LiquidityRequest<T0, T1>{
            amount : v1,
            fee    : 0,
        }
    }

    public(friend) fun repay_liquidity<T0, T1>(arg0: &mut Reserve<T0>, arg1: 0x2::balance::Balance<T1>, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        assert!(0x2::balance::value<T1>(&arg1) == 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(arg2), 6);
        arg0.available_amount = arg0.available_amount + 0x2::balance::value<T1>(&arg1);
        arg0.borrowed_amount = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(arg0.borrowed_amount, arg2);
        log_reserve_data<T0>(arg0);
        let v0 = BalanceKey{dummy_field: false};
        0x2::balance::join<T1>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v0).available_amount, arg1);
    }

    fun reseed_price_guard_anchors<T0>(arg0: &mut Reserve<T0>, arg1: 0x1::option::Option<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg3: &0x2::clock::Clock) {
        if (!has_price_guard<T0>(arg0)) {
            return
        };
        let v0 = unwrap_spot_price(arg1);
        let v1 = PriceGuardKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow_mut<PriceGuardKey, PriceGuard>(&mut arg0.id, v1);
        v2.price_anchor = v0;
        v2.smoothed_price_anchor = arg2;
        v2.anchor_timestamp_s = seed_anchor_timestamp_s(v0, arg2, arg3);
    }

    fun seed_anchor_timestamp_s(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: &0x2::clock::Clock) : u64 {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg0, v0) || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::eq(arg1, v0)) {
            0
        } else {
            0x2::clock::timestamp_ms(arg2) / 1000
        }
    }

    public(friend) fun set_hold_override<T0>(arg0: &mut Reserve<T0>, arg1: HoldOverride) {
        let v0 = HoldOverrideKey{dummy_field: false};
        if (is_no_hold_override(&arg1)) {
            if (0x2::dynamic_field::exists_<HoldOverrideKey>(&arg0.id, v0)) {
                let v1 = HoldOverrideKey{dummy_field: false};
                0x2::dynamic_field::remove<HoldOverrideKey, HoldOverride>(&mut arg0.id, v1);
            };
        } else if (0x2::dynamic_field::exists_<HoldOverrideKey>(&arg0.id, v0)) {
            let v2 = HoldOverrideKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<HoldOverrideKey, HoldOverride>(&mut arg0.id, v2) = arg1;
        } else {
            let v3 = HoldOverrideKey{dummy_field: false};
            0x2::dynamic_field::add<HoldOverrideKey, HoldOverride>(&mut arg0.id, v3, arg1);
        };
    }

    public(friend) fun set_paused<T0>(arg0: &mut Reserve<T0>, arg1: bool) {
        let v0 = ReservePauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<ReservePauseKey>(&arg0.id, v0)) {
            let v1 = ReservePauseKey{dummy_field: false};
            0x2::dynamic_field::remove<ReservePauseKey, bool>(&mut arg0.id, v1);
        };
        let v2 = ReservePauseKey{dummy_field: false};
        0x2::dynamic_field::add<ReservePauseKey, bool>(&mut arg0.id, v2, arg1);
    }

    public(friend) fun set_price_guard<T0>(arg0: &mut Reserve<T0>, arg1: u64, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_band_below_liquidation_buffer(config<T0>(arg0), arg1);
        assert!(arg2 > 0, 13);
        if (arg1 > 0) {
            assert_price_is_fresh<T0>(arg0, arg3);
        };
        if (has_price_guard<T0>(arg0)) {
            let v0 = PriceGuardKey{dummy_field: false};
            let PriceGuard {
                max_price_change_bps  : _,
                min_update_interval_s : _,
                price_anchor          : _,
                smoothed_price_anchor : _,
                anchor_timestamp_s    : _,
            } = 0x2::dynamic_field::remove<PriceGuardKey, PriceGuard>(&mut arg0.id, v0);
        };
        let v6 = PriceGuardKey{dummy_field: false};
        let v7 = PriceGuard{
            max_price_change_bps  : arg1,
            min_update_interval_s : arg2,
            price_anchor          : arg0.price,
            smoothed_price_anchor : arg0.smoothed_price,
            anchor_timestamp_s    : seed_anchor_timestamp_s(arg0.price, arg0.smoothed_price, arg3),
        };
        0x2::dynamic_field::add<PriceGuardKey, PriceGuard>(&mut arg0.id, v6, v7);
    }

    public(friend) fun set_rate_limiter_exempt<T0>(arg0: &mut Reserve<T0>, arg1: bool) {
        if (arg1 == is_rate_limiter_exempt<T0>(arg0)) {
            return
        };
        if (arg1) {
            let v0 = RateLimiterExemptKey{dummy_field: false};
            0x2::dynamic_field::add<RateLimiterExemptKey, bool>(&mut arg0.id, v0, true);
        } else {
            let v1 = RateLimiterExemptKey{dummy_field: false};
            0x2::dynamic_field::remove<RateLimiterExemptKey, bool>(&mut arg0.id, v1);
        };
    }

    fun set_raw_price<T0>(arg0: &mut Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        let v0 = RawPriceKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<RawPriceKey>(&arg0.id, v0)) {
            let v1 = RawPriceKey{dummy_field: false};
            let v2 = RawPrice{
                price          : arg1,
                smoothed_price : arg2,
            };
            *0x2::dynamic_field::borrow_mut<RawPriceKey, RawPrice>(&mut arg0.id, v1) = v2;
        } else {
            let v3 = RawPriceKey{dummy_field: false};
            let v4 = RawPrice{
                price          : arg1,
                smoothed_price : arg2,
            };
            0x2::dynamic_field::add<RawPriceKey, RawPrice>(&mut arg0.id, v3, v4);
        };
    }

    public(friend) fun set_staker_validator<T0>(arg0: &mut Reserve<T0>, arg1: address, arg2: &0x3::sui_system::SuiSystemState) {
        let v0 = StakerKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists_<StakerKey>(&arg0.id, v0), 9);
        let v1 = 0x3::sui_system::active_validator_addresses_ref(arg2);
        assert!(0x1::vector::contains<address>(&v1, &arg1), 15);
        let v2 = StakerValidatorKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<StakerValidatorKey>(&arg0.id, v2)) {
            let v3 = StakerValidatorKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<StakerValidatorKey, address>(&mut arg0.id, v3) = arg1;
        } else {
            let v4 = StakerValidatorKey{dummy_field: false};
            0x2::dynamic_field::add<StakerValidatorKey, address>(&mut arg0.id, v4, arg1);
        };
    }

    public(friend) fun shrink_by(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(arg0, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0, arg1))
    }

    fun simulated_compound_interest<T0>(arg0: &Reserve<T0>, arg1: &0x2::clock::Clock) : (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) {
        let v0 = 0x2::clock::timestamp_ms(arg1) / 1000 - arg0.interest_last_update_timestamp_s;
        if (v0 == 0) {
            return (arg0.borrowed_amount, arg0.unclaimed_spread_fees)
        };
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(arg0.borrowed_amount, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::pow(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::calculate_apr(config<T0>(arg0), calculate_utilization_rate<T0>(arg0)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(31536000))), v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1)));
        (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg0.borrowed_amount, v1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(arg0.unclaimed_spread_fees, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(v1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::spread_fee(config<T0>(arg0)))))
    }

    public fun simulated_ctoken_ratio<T0>(arg0: &Reserve<T0>, arg1: &0x2::clock::Clock) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        ctoken_ratio_from<T0>(arg0, simulated_total_supply<T0>(arg0, arg1))
    }

    fun simulated_total_supply<T0>(arg0: &Reserve<T0>, arg1: &0x2::clock::Clock) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let (v0, v1) = simulated_compound_interest<T0>(arg0, arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount), v0), v1)
    }

    public(friend) fun smoothed_price<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.smoothed_price
    }

    public(friend) fun stable_pause_trip_gap_bps<T0>(arg0: &Reserve<T0>) : 0x1::option::Option<u64> {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_threshold_bps(config<T0>(arg0));
        if (v0 == 0) {
            return 0x1::option::none<u64>()
        };
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::stable_pause_anchor(config<T0>(arg0)));
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::to_scaled_val(unclamped_price<T0>(arg0));
        let v3 = if (v2 < v1) {
            v1 - v2
        } else {
            v2 - v1
        };
        let v4 = v3 * 10000;
        if (v4 <= v1 * (v0 as u256)) {
            return 0x1::option::none<u64>()
        };
        let v5 = 0x1::u256::divide_and_round_up(v4, v1);
        let v6 = if (v5 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v5 as u64)
        };
        0x1::option::some<u64>(v6)
    }

    public fun staker<T0, T1>(arg0: &Reserve<T0>) : &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::Staker<T1> {
        let v0 = StakerKey{dummy_field: false};
        0x2::dynamic_field::borrow<StakerKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::Staker<T1>>(&arg0.id, v0)
    }

    fun stored_confidence_fraction<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = ConfidenceKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<ConfidenceKey>(&arg0.id, v0)) {
            return 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)
        };
        let v1 = ConfidenceKey{dummy_field: false};
        *0x2::dynamic_field::borrow<ConfidenceKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(&arg0.id, v1)
    }

    public fun total_supply<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_sub(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg0.available_amount), arg0.borrowed_amount), arg0.unclaimed_spread_fees)
    }

    public fun unclaimed_spread_fees<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        arg0.unclaimed_spread_fees
    }

    public(friend) fun unclamped_price<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = RawPriceKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<RawPriceKey>(&arg0.id, v0)) {
            return arg0.price
        };
        let v1 = RawPriceKey{dummy_field: false};
        0x2::dynamic_field::borrow<RawPriceKey, RawPrice>(&arg0.id, v1).price
    }

    public(friend) fun unclamped_smoothed_price<T0>(arg0: &Reserve<T0>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        let v0 = RawPriceKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<RawPriceKey>(&arg0.id, v0)) {
            return arg0.smoothed_price
        };
        let v1 = RawPriceKey{dummy_field: false};
        0x2::dynamic_field::borrow<RawPriceKey, RawPrice>(&arg0.id, v1).smoothed_price
    }

    public(friend) fun unstake_sui_from_staker<T0, T1>(arg0: &mut Reserve<T0>, arg1: &LiquidityRequest<T0, T1>, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.coin_type == 0x1::type_name::with_defining_ids<0x2::sui::SUI>() && 0x1::type_name::with_defining_ids<T1>() == 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 7);
        let v0 = StakerKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<StakerKey>(&arg0.id, v0)) {
            return
        };
        let v1 = BalanceKey{dummy_field: false};
        let v2 = 0x2::dynamic_field::borrow<BalanceKey, Balances<T0, 0x2::sui::SUI>>(&arg0.id, v1);
        if (arg1.amount <= 0x2::balance::value<0x2::sui::SUI>(&v2.available_amount)) {
            return
        };
        let v3 = StakerKey{dummy_field: false};
        let v4 = BalanceKey{dummy_field: false};
        0x2::balance::join<0x2::sui::SUI>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, 0x2::sui::SUI>>(&mut arg0.id, v4).available_amount, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::withdraw<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>(0x2::dynamic_field::borrow_mut<StakerKey, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::staker::Staker<0xb87cea7e4220461e35dff856185814d6a37ef479ce895ffbe4efa1d1af5aacbc::sprungsui::SPRUNGSUI>>(&mut arg0.id, v3), arg1.amount - 0x2::balance::value<0x2::sui::SUI>(&v2.available_amount), arg2, arg3));
    }

    fun unwrap_spot_price(arg0: 0x1::option::Option<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        assert!(0x1::option::is_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(&arg0), 4);
        0x1::option::destroy_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(arg0)
    }

    public(friend) fun update_price_pro_compatible<T0>(arg0: &mut Reserve<T0>, arg1: &0x2::clock::Clock, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject) {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::get_pyth_price_for_config(arg2, arg1, config<T0>(arg0));
        let v1 = validate_price_update(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::spot_price_pro(&v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::price_identifier_bytes(&v0), 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::get_bytes(&arg0.price_identifier));
        apply_price_update<T0>(arg0, v1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::ema_price_pro(&v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::oracles::conf_pro(&v0), arg1);
    }

    public(friend) fun update_reserve_config<T0>(arg0: &mut Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig) {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::assert_built_by_current_package(&arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::assert_confidence_multiplier_below_ratio(&arg1);
        if (has_price_guard<T0>(arg0)) {
            let v0 = PriceGuardKey{dummy_field: false};
            assert_band_below_liquidation_buffer(&arg1, 0x2::dynamic_field::borrow<PriceGuardKey, PriceGuard>(&arg0.id, v0).max_price_change_bps);
        };
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::lt(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::confidence_multiplier(&arg1), stored_confidence_fraction<T0>(arg0)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1)), 14);
        if (!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::same_ema_pause(config<T0>(arg0), &arg1)) {
            drop_ema_state<T0>(arg0);
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::destroy(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::cell::set<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig>(&mut arg0.config, arg1));
        if (!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::is_retired(config<T0>(arg0))) {
            set_rate_limiter_exempt<T0>(arg0, false);
        };
    }

    public(friend) fun update_reserve_config_with_clock<T0>(arg0: &mut Reserve<T0>, arg1: &0x2::clock::Clock, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig) {
        compound_interest<T0>(arg0, arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::assert_max_apr_within_cap(&arg2);
        update_reserve_config<T0>(arg0, arg2);
    }

    public fun usd_to_token_amount<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::pow(10, arg0.mint_decimals)), arg1), arg0.price)
    }

    public fun usd_to_token_amount_lower_bound<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::pow(10, arg0.mint_decimals)), arg1), price_upper_bound<T0>(arg0))
    }

    public fun usd_to_token_amount_upper_bound<T0>(arg0: &Reserve<T0>, arg1: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x1::u64::pow(10, arg0.mint_decimals)), arg1), price_lower_bound<T0>(arg0))
    }

    fun validate_price_update(arg0: 0x1::option::Option<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>, arg1: vector<u8>, arg2: vector<u8>) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal {
        assert!(arg1 == arg2, 1);
        unwrap_spot_price(arg0)
    }

    public(friend) fun withdraw_ctokens<T0, T1>(arg0: &mut Reserve<T0>, arg1: u64) : 0x2::balance::Balance<CToken<T0, T1>> {
        log_reserve_data<T0>(arg0);
        let v0 = BalanceKey{dummy_field: false};
        0x2::balance::split<CToken<T0, T1>>(&mut 0x2::dynamic_field::borrow_mut<BalanceKey, Balances<T0, T1>>(&mut arg0.id, v0).deposited_ctokens, arg1)
    }

    // decompiled from Move bytecode v7
}

