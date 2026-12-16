module 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market {
    struct LENDING_MARKET has drop {
        dummy_field: bool,
    }

    struct LendingMarket<phantom T0> has store, key {
        id: 0x2::object::UID,
        version: u64,
        reserves: vector<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>,
        obligations: 0x2::object_table::ObjectTable<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>,
        rate_limiter: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::RateLimiter,
        fee_receiver: address,
        bad_debt_usd: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
        bad_debt_limit_usd: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal,
    }

    struct LendingMarketOwnerCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        lending_market_id: 0x2::object::ID,
    }

    struct ObligationOwnerCap<phantom T0> has store, key {
        id: 0x2::object::UID,
        obligation_id: 0x2::object::ID,
    }

    struct EmergencyPauseCap<phantom T0> has key {
        id: 0x2::object::UID,
        lending_market_id: 0x2::object::ID,
        generation: u64,
    }

    struct FeeReceiversKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PauseKey has copy, drop, store {
        dummy_field: bool,
    }

    struct OperationHoldKey has copy, drop, store {
        operation: u8,
    }

    struct OperationHoldGenerationKey has copy, drop, store {
        operation: u8,
    }

    struct WithdrawHoldExemptKey has copy, drop, store {
        obligation_id: 0x2::object::ID,
    }

    struct PauseCapGenerationKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AutoHoldDurationKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PoolRewardGracePeriodKey has copy, drop, store {
        dummy_field: bool,
    }

    struct FeeReceivers has store {
        receivers: vector<address>,
        weights: vector<u64>,
        total_weight: u64,
    }

    struct RateLimiterExemption<phantom T0, phantom T1> has drop {
        amount: u64,
    }

    struct AdminWitness has drop {
        dummy_field: bool,
    }

    struct MintEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        liquidity_amount: u64,
        ctoken_amount: u64,
    }

    struct RedeemEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        ctoken_amount: u64,
        liquidity_amount: u64,
    }

    struct DepositEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        obligation_id: address,
        ctoken_amount: u64,
    }

    struct WithdrawEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        obligation_id: address,
        ctoken_amount: u64,
    }

    struct BorrowEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        obligation_id: address,
        liquidity_amount: u64,
        origination_fee_amount: u64,
    }

    struct RepayEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        obligation_id: address,
        liquidity_amount: u64,
    }

    struct ForgiveEvent has copy, drop {
        lending_market_id: address,
        coin_type: 0x1::type_name::TypeName,
        reserve_id: address,
        obligation_id: address,
        liquidity_amount: u64,
    }

    struct LiquidateEvent has copy, drop {
        lending_market_id: address,
        repay_reserve_id: address,
        withdraw_reserve_id: address,
        obligation_id: address,
        repay_coin_type: 0x1::type_name::TypeName,
        withdraw_coin_type: 0x1::type_name::TypeName,
        repay_amount: u64,
        withdraw_amount: u64,
        protocol_fee_amount: u64,
        liquidator_bonus_amount: u64,
    }

    struct ClaimRewardEvent has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        obligation_id: address,
        is_deposit_reward: bool,
        pool_reward_id: address,
        coin_type: 0x1::type_name::TypeName,
        liquidity_amount: u64,
    }

    struct MarketPauseEvent has copy, drop {
        lending_market_id: address,
        paused: bool,
    }

    struct ReservePauseEvent has copy, drop {
        lending_market_id: address,
        reserve_id: address,
        paused: bool,
    }

    struct PauseCapRotatedEvent has copy, drop {
        lending_market_id: address,
        new_cap_id: address,
        generation: u64,
    }

    public fun borrow<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &ObligationOwnerCap<T0>, arg3: &0x2::clock::Clock, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = borrow_request<T0, T1>(arg0, arg1, arg2, arg3, arg4);
        fulfill_liquidity_request<T0, T1>(arg0, arg1, v0, arg5)
    }

    public fun add_pool_reward<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v0, arg3);
        let (v2, v3) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::add_pool_reward<T1>(v1, 0x2::coin::into_balance<T1>(arg4), arg5, arg6, arg7, arg8);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::set_grace_period_ms(v1, v2, pool_reward_grace_period_ms<T0>(arg1));
        let v4 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::pool_reward_id(v1, v2);
        let v5 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_pool_reward_added<AdminWitness>(v5, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3, v2, 0x2::object::id_to_address(&v4), 0x1::type_name::with_defining_ids<T1>(), 0x2::coin::value<T1>(&arg4), v3, arg6);
    }

    public fun add_reserve<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg4: &0x2::coin::CoinMetadata<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        abort 13
    }

    fun add_reserve_internal_pro_compatible<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg3: u8, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(reserve_array_index<T0, T1>(arg0) == 0x1::vector::length<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves), 4);
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::create_reserve_pro_compatible<T0, T1>(0x2::object::id<LendingMarket<T0>>(arg0), arg2, 0x1::vector::length<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves), arg3, arg1, arg4, arg5);
        let v1 = AdminWitness{dummy_field: false};
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::emit_reserve_added<AdminWitness, T0>(v1, 0x2::object::id_address<LendingMarket<T0>>(arg0), &v0);
        0x1::vector::push_back<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, v0);
    }

    public fun add_reserve_pro_compatible<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg4: &0x2::coin::CoinMetadata<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 9, 1);
        add_reserve_internal_pro_compatible<T0, T1>(arg1, arg2, arg3, 0x2::coin::get_decimals<T1>(arg4), arg5, arg6);
    }

    public fun add_reserve_v2<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg4: &0x2::coin_registry::Currency<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        abort 13
    }

    public fun add_reserve_v2_pro_compatible<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig, arg4: &0x2::coin_registry::Currency<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 9, 1);
        add_reserve_internal_pro_compatible<T0, T1>(arg1, arg2, arg3, 0x2::coin_registry::decimals<T1>(arg4), arg5, arg6);
    }

    fun assert_current_pause_cap<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &LendingMarket<T0>) {
        assert!(arg1.version == 9, 1);
        assert_valid_pause_cap<T0>(arg0, arg1);
    }

    fun assert_not_held<T0>(arg0: &LendingMarket<T0>, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>, arg2: u8, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) {
        assert!(!is_held_for<T0>(arg0, arg1, arg2, arg3, arg4), 15);
    }

    public fun reserve<T0, T1>(arg0: &LendingMarket<T0>) : &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0> {
        0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, reserve_array_index<T0, T1>(arg0))
    }

    fun assert_not_paused<T0>(arg0: &LendingMarket<T0>, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>) {
        assert!(!is_market_paused<T0>(arg0), 9);
        assert!(!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_paused<T0>(arg1), 10);
    }

    fun assert_valid_operation(arg0: u8) {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg0 == 1) {
            true
        } else {
            arg0 == 2
        };
        assert!(v0, 16);
    }

    fun assert_valid_pause_cap<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &LendingMarket<T0>) {
        assert!(arg0.lending_market_id == 0x2::object::id<LendingMarket<T0>>(arg1), 12);
        assert!(arg0.generation == pause_cap_generation<T0>(arg1), 11);
    }

    public(friend) fun auto_hold_duration_ms<T0>(arg0: &LendingMarket<T0>) : u64 {
        let v0 = AutoHoldDurationKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<AutoHoldDurationKey>(&arg0.id, v0)) {
            let v2 = AutoHoldDurationKey{dummy_field: false};
            *0x2::dynamic_field::borrow<AutoHoldDurationKey, u64>(&arg0.id, v2)
        } else {
            43200000
        }
    }

    public fun borrow_request<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &ObligationOwnerCap<T0>, arg3: &0x2::clock::Clock, arg4: u64) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::LiquidityRequest<T0, T1> {
        assert!(arg0.version == 9, 1);
        assert!(arg4 > 0, 2);
        let v0 = 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1);
        assert_not_paused<T0>(arg0, v0);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        assert_not_held<T0>(arg0, v0, 0, arg2.obligation_id, arg3);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg2.obligation_id);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::assert_no_stale_oracles(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::refresh<T0>(v1, &mut arg0.reserves, arg3));
        let v2 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(v2, arg3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::assert_price_is_fresh<T0>(v2, arg3);
        if (arg4 == 18446744073709551615) {
            let v3 = max_borrow_amount<T0>(arg0.rate_limiter, v1, v2, arg3);
            arg4 = v3;
            assert!(v3 > 0, 2);
        };
        let v4 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::borrow_liquidity<T0, T1>(v2, arg4);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::borrow<T0>(v1, v2, arg3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::liquidity_request_amount<T0, T1>(&v4));
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::process_qty(&mut arg0.rate_limiter, 0x2::clock::timestamp_ms(arg3) / 1000, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::market_value_upper_bound<T0>(v2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::liquidity_request_amount<T0, T1>(&v4))));
        let v5 = BorrowEvent{
            lending_market_id      : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            coin_type              : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id             : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v2),
            obligation_id          : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v1),
            liquidity_amount       : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::liquidity_request_amount<T0, T1>(&v4),
            origination_fee_amount : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::liquidity_request_fee<T0, T1>(&v4),
        };
        0x2::event::emit<BorrowEvent>(v5);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::zero_out_rewards_if_looped<T0>(v1, &mut arg0.reserves, arg3);
        v4
    }

    public fun cancel_pool_reward<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::cancel_pool_reward<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v0, arg3), arg4, arg5);
        let v2 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_pool_reward_cancelled<AdminWitness>(v2, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3, arg4, 0x1::type_name::with_defining_ids<T1>(), 0x2::balance::value<T1>(&v1));
        0x2::coin::from_balance<T1>(v1, arg6)
    }

    public fun change_reserve_price_feed<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &0x2::clock::Clock) {
        abort 13
    }

    public fun change_reserve_price_feed_pro_compatible<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg4: &0x2::clock::Clock) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::change_price_feed_pro_compatible<T0>(v0, arg3, arg4);
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_reserve_price_feed_changed<AdminWitness>(v1, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), 0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_identifier::get_bytes(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::price_identifier<T0>(v0)));
    }

    fun charges_rate_limiter<T0>(arg0: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>) : bool {
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_rate_limiter_exempt<T0>(arg0) && 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::is_retired(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::config<T0>(arg0));
        !v0
    }

    entry fun claim_fees<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        assert_not_paused<T0>(arg0, 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1));
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        let (v1, v2) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::claim_fees<T0, T1>(v0, arg2, arg3);
        let v3 = v2;
        let v4 = v1;
        let v5 = FeeReceiversKey{dummy_field: false};
        let v6 = 0x2::dynamic_field::borrow<FeeReceiversKey, FeeReceivers>(&arg0.id, v5);
        let v7 = 0x1::vector::length<u64>(&v6.weights);
        let v8 = 0;
        while (v8 < v7) {
            let v9 = if (v8 == v7 - 1) {
                0x2::balance::withdraw_all<T1>(&mut v3)
            } else {
                0x2::balance::split<T1>(&mut v3, (((0x2::balance::value<T1>(&v3) as u128) * (*0x1::vector::borrow<u64>(&v6.weights, v8) as u128) / (v6.total_weight as u128)) as u64))
            };
            let v10 = v9;
            if (0x2::balance::value<T1>(&v10) > 0) {
                0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v10, arg3), *0x1::vector::borrow<address>(&v6.receivers, v8));
            } else {
                0x2::balance::destroy_zero<T1>(v10);
            };
            let v11 = if (v8 == v7 - 1) {
                0x2::balance::withdraw_all<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&mut v4)
            } else {
                0x2::balance::split<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&mut v4, (((0x2::balance::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&v4) as u128) * (*0x1::vector::borrow<u64>(&v6.weights, v8) as u128) / (v6.total_weight as u128)) as u64))
            };
            let v12 = v11;
            if (0x2::balance::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&v12) > 0) {
                0x2::transfer::public_transfer<0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>>(0x2::coin::from_balance<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(v12, arg3), *0x1::vector::borrow<address>(&v6.receivers, v8));
            } else {
                0x2::balance::destroy_zero<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(v12);
            };
            v8 = v8 + 1;
        };
        0x2::balance::destroy_zero<T1>(v3);
        0x2::balance::destroy_zero<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(v4);
    }

    public fun claim_rewards<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: &ObligationOwnerCap<T0>, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: bool, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg0.version == 9, 1);
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg3), arg5);
        let v1 = 0x1::type_name::with_defining_ids<T1>();
        if (is_points_coin(0x1::type_name::as_string(&v1)) && 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::is_drained<T1>(v0, arg4, arg2)) {
            force_close_points_reward<T0, T1>(arg0, arg1.obligation_id, arg2, arg3, arg4, arg5);
            return 0x2::coin::zero<T1>(arg6)
        };
        let v2 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg1.obligation_id);
        if (!0x1::vector::is_empty<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Borrow>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::borrows<T0>(v2))) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::assert_no_stale_oracles(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::refresh<T0>(v2, &mut arg0.reserves, arg2));
            assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ge(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::collateral_value_usd<T0>(v2, &arg0.reserves), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::unweighted_borrowed_value_usd<T0>(v2)), 8);
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::log_obligation_data<T0>(v2);
        };
        claim_rewards_by_obligation_id<T0, T1>(arg0, arg1.obligation_id, arg2, arg3, arg4, arg5, false, arg6)
    }

    public fun claim_rewards_and_deposit<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: bool, arg6: u64, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        if (is_points_coin(0x1::type_name::as_string(&v0))) {
            force_close_points_reward<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5);
            return
        };
        let v1 = claim_rewards_by_obligation_id<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, true, arg7);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::gt(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::borrowed_amount<T0, T1>(0x2::object_table::borrow<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&arg0.obligations, arg1)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0))) {
            let v2 = &mut v1;
            repay<T0, T1>(arg0, arg6, arg1, arg2, v2, arg7);
        };
        let v3 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg6);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v3) == 0x1::type_name::with_defining_ids<T1>(), 3);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x2::coin::value<T1>(&v1)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::ctoken_ratio<T0>(v3))) == 0) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::join_fees<T0, T1>(v3, 0x2::coin::into_balance<T1>(v1));
        } else {
            let v4 = deposit_liquidity_and_mint_ctokens<T0, T1>(arg0, arg6, arg2, v1, arg7);
            deposit_ctokens_into_obligation_by_id<T0, T1>(arg0, arg6, arg1, arg2, v4, arg7);
        };
    }

    fun claim_rewards_by_obligation_id<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: bool, arg6: bool, arg7: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg0.version == 9, 1);
        assert_not_paused<T0>(arg0, 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg3));
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg1);
        let v1 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(v1, arg2);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v1, arg5);
        let (v3, v4) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::reward_id_and_end_time_ms(v2, arg4);
        let v5 = v3;
        if (arg6) {
            assert!(0x2::clock::timestamp_ms(arg2) >= v4, 5);
        };
        let v6 = 0x2::coin::from_balance<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::claim_rewards<T0, T1>(v0, v2, arg2, arg4), arg7);
        let v7 = ClaimRewardEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v1),
            obligation_id     : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v0),
            is_deposit_reward : arg5,
            pool_reward_id    : 0x2::object::id_to_address(&v5),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            liquidity_amount  : 0x2::coin::value<T1>(&v6),
        };
        0x2::event::emit<ClaimRewardEvent>(v7);
        v6
    }

    public fun close_pool_reward<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::close_pool_reward<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v0, arg3), arg4, pool_reward_grace_period_ms<T0>(arg1), arg5);
        let v2 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_pool_reward_closed<AdminWitness>(v2, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3, arg4, 0x1::type_name::with_defining_ids<T1>(), 0x2::balance::value<T1>(&v1));
        0x2::coin::from_balance<T1>(v1, arg6)
    }

    public fun close_retired_pool_reward<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::close_retired_pool_reward<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v0, arg3), arg4);
        let v2 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_pool_reward_closed<AdminWitness>(v2, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3, arg4, 0x1::type_name::with_defining_ids<T1>(), 0x2::balance::value<T1>(&v1));
        0x2::coin::from_balance<T1>(v1, arg5)
    }

    public fun compound_interest<T0>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0x2::clock::Clock) {
        assert!(arg0.version == 9, 1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1), arg2);
    }

    public(friend) fun create_lending_market<T0>(arg0: &mut 0x2::tx_context::TxContext) : (LendingMarketOwnerCap<T0>, LendingMarket<T0>) {
        let v0 = LendingMarket<T0>{
            id                 : 0x2::object::new(arg0),
            version            : 9,
            reserves           : 0x1::vector::empty<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(),
            obligations        : 0x2::object_table::new<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(arg0),
            rate_limiter       : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::new(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::new_config(1, 18446744073709551615), 0),
            fee_receiver       : 0x2::tx_context::sender(arg0),
            bad_debt_usd       : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
            bad_debt_limit_usd : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0),
        };
        let v1 = LendingMarketOwnerCap<T0>{
            id                : 0x2::object::new(arg0),
            lending_market_id : 0x2::object::id<LendingMarket<T0>>(&v0),
        };
        let v2 = &mut v0;
        let v3 = 0x1::vector::empty<address>();
        0x1::vector::push_back<address>(&mut v3, 0x2::tx_context::sender(arg0));
        set_fee_receivers<T0>(&v1, v2, v3, vector[100]);
        (v1, v0)
    }

    public fun create_obligation<T0>(arg0: &mut LendingMarket<T0>, arg1: &mut 0x2::tx_context::TxContext) : ObligationOwnerCap<T0> {
        assert!(arg0.version == 9, 1);
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::create_obligation<T0>(0x2::object::id<LendingMarket<T0>>(arg0), arg1);
        let v1 = ObligationOwnerCap<T0>{
            id            : 0x2::object::new(arg1),
            obligation_id : 0x2::object::id<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&v0),
        };
        0x2::object_table::add<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, 0x2::object::id<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&v0), v0);
        v1
    }

    public fun deposit_ctokens_into_obligation<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &ObligationOwnerCap<T0>, arg3: &0x2::clock::Clock, arg4: 0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        deposit_ctokens_into_obligation_by_id<T0, T1>(arg0, arg1, arg2.obligation_id, arg3, arg4, arg5);
    }

    fun deposit_ctokens_into_obligation_by_id<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock, arg4: 0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        assert!(0x2::coin::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&arg4) > 0, 2);
        assert_not_paused<T0>(arg0, 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1));
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg2);
        let v2 = DepositEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0),
            obligation_id     : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v1),
            ctoken_amount     : 0x2::coin::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&arg4),
        };
        0x2::event::emit<DepositEvent>(v2);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::deposit<T0>(v1, v0, arg3, 0x2::coin::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&arg4));
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::deposit_ctokens<T0, T1>(v0, 0x2::coin::into_balance<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(arg4));
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::zero_out_rewards_if_looped<T0>(v1, &mut arg0.reserves, arg3);
    }

    public fun deposit_liquidity_and_mint_ctokens<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: 0x2::coin::Coin<T1>, arg4: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>> {
        assert!(arg0.version == 9, 1);
        assert!(0x2::coin::value<T1>(&arg3) > 0, 2);
        assert_not_paused<T0>(arg0, 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1));
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(v0, arg2);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::deposit_liquidity_and_mint_ctokens<T0, T1>(v0, 0x2::coin::into_balance<T1>(arg3));
        assert!(0x2::balance::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&v1) > 0, 2);
        let v2 = MintEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0),
            liquidity_amount  : 0x2::coin::value<T1>(&arg3),
            ctoken_amount     : 0x2::balance::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&v1),
        };
        0x2::event::emit<MintEvent>(v2);
        0x2::coin::from_balance<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(v1, arg4)
    }

    public fun drain_points_reward<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(is_points_coin(0x1::type_name::as_string(&v0)), 3);
        let v1 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::drain_pool_reward_balance<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v1, arg3), arg4, arg5);
        let v3 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_points_reward_drained<AdminWitness>(v3, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v1), arg3, arg4, 0x1::type_name::with_defining_ids<T1>(), 0x2::balance::value<T1>(&v2));
        0x2::coin::from_balance<T1>(v2, arg6)
    }

    public fun fee_receiver<T0>(arg0: &LendingMarket<T0>) : address {
        arg0.fee_receiver
    }

    fun force_close_points_reward<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock, arg3: u64, arg4: u64, arg5: bool) {
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(v0, arg2);
        let v1 = 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v0, arg5);
        let v3 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0x1::option::destroy_with_default<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::Decimal>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::force_close_expired_user_reward<T0, T1>(0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg1), v2, arg2, arg4), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)));
        if (v3 > 0) {
            let (v4, _) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::reward_id_and_end_time_ms(v2, arg4);
            let v6 = v4;
            let v7 = AdminWitness{dummy_field: false};
            0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_points_reward_forfeited<AdminWitness>(v7, 0x2::object::uid_to_address(&arg0.id), v1, 0x2::object::id_to_address(&arg1), arg5, arg4, 0x2::object::id_to_address(&v6), 0x1::type_name::with_defining_ids<T1>(), v3);
        };
    }

    public fun forgive<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock, arg5: u64) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg1.obligations, arg3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::assert_no_stale_oracles(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::refresh<T0>(v0, &mut arg1.reserves, arg4));
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg1.reserves, arg2)) == 0x1::type_name::with_defining_ids<T1>(), 3);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::forgive<T0>(v0, &mut arg1.reserves, arg2, arg4, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(arg5));
        let v2 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::forgive_debt<T0>(v2, v1);
        let v3 = ForgiveEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg1),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v2),
            obligation_id     : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v0),
            liquidity_amount  : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(v1),
        };
        0x2::event::emit<ForgiveEvent>(v3);
    }

    public fun fulfill_liquidity_request<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::LiquidityRequest<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg0.version == 9, 1);
        assert_not_paused<T0>(arg0, 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1));
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0x2::coin::from_balance<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::fulfill_liquidity_request<T0, T1>(v0, arg2), arg3)
    }

    fun held_generation<T0>(arg0: &LendingMarket<T0>, arg1: u8, arg2: &0x2::clock::Clock) : u64 {
        assert!(is_operation_held<T0>(arg0, arg1, arg2), 18);
        hold_generation<T0>(arg0, arg1)
    }

    public(friend) fun hold_by_cap<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u8, arg3: u64, arg4: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason, arg5: &0x2::clock::Clock) {
        assert_current_pause_cap<T0>(arg0, arg1);
        let v0 = 0x2::clock::timestamp_ms(arg5);
        assert!(arg3 <= v0 + 604800000, 17);
        assert!(arg3 == 0 || arg3 > v0, 19);
        assert_valid_operation(arg2);
        start_hold<T0>(arg1, arg2, arg3, arg4, true, arg5);
    }

    fun hold_generation<T0>(arg0: &LendingMarket<T0>, arg1: u8) : u64 {
        let v0 = OperationHoldGenerationKey{operation: arg1};
        if (!0x2::dynamic_field::exists_<OperationHoldGenerationKey>(&arg0.id, v0)) {
            return 0
        };
        *0x2::dynamic_field::borrow<OperationHoldGenerationKey, u64>(&arg0.id, v0)
    }

    public fun hold_operation_until<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u8, arg3: u64, arg4: &0x2::clock::Clock) {
        hold_by_cap<T0>(arg0, arg1, arg2, arg3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::new(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_manual(), 0x1::option::none<0x1::type_name::TypeName>()), arg4);
    }

    fun init(arg0: LENDING_MARKET, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<LENDING_MARKET>(arg0, arg1);
    }

    public fun init_staker<T0, T1: drop>(arg0: &mut LendingMarket<T0>, arg1: &LendingMarketOwnerCap<T0>, arg2: u64, arg3: 0x2::coin::TreasuryCap<T1>, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::init_staker<T0, T1>(v0, arg3, arg4);
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_staker_initialized<AdminWitness>(v1, 0x2::object::uid_to_address(&arg0.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), 0x1::type_name::with_defining_ids<T1>());
    }

    fun is_bound_to_current_hold<T0>(arg0: &LendingMarket<T0>, arg1: u64, arg2: u8, arg3: &0x2::clock::Clock) : bool {
        if (arg1 != 0) {
            if (is_operation_held<T0>(arg0, arg2, arg3)) {
                arg1 == hold_generation<T0>(arg0, arg2)
            } else {
                false
            }
        } else {
            false
        }
    }

    fun is_held_for<T0>(arg0: &LendingMarket<T0>, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>, arg2: u8, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) : bool {
        if (is_operation_held<T0>(arg0, arg2, arg4)) {
            if (!is_hold_overridden<T0>(arg0, arg1, arg2)) {
                let v1 = arg2 == 2 && is_withdraw_hold_exempt<T0>(arg0, arg3, arg4);
                !v1
            } else {
                false
            }
        } else {
            false
        }
    }

    fun is_hold_overridden<T0>(arg0: &LendingMarket<T0>, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>, arg2: u8) : bool {
        if (arg2 != 0 && arg2 != 2) {
            return false
        };
        let v0 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::hold_override<T0>(arg1);
        let v1 = if (arg2 == 0) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::hold_override_borrow_generation(&v0)
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::hold_override_withdraw_generation(&v0)
        };
        v1 != 0 && v1 == hold_generation<T0>(arg0, arg2)
    }

    public fun is_market_paused<T0>(arg0: &LendingMarket<T0>) : bool {
        let v0 = PauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<PauseKey>(&arg0.id, v0)) {
            let v2 = PauseKey{dummy_field: false};
            *0x2::dynamic_field::borrow<PauseKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    public fun is_operation_allowed<T0>(arg0: &LendingMarket<T0>, arg1: u64, arg2: u8, arg3: 0x2::object::ID, arg4: &0x2::clock::Clock) : bool {
        assert_valid_operation(arg2);
        let v0 = 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1);
        if (arg0.version == 9) {
            if (!is_market_paused<T0>(arg0)) {
                if (!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_paused<T0>(v0)) {
                    !is_held_for<T0>(arg0, v0, arg2, arg3, arg4)
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        }
    }

    public fun is_operation_held<T0>(arg0: &LendingMarket<T0>, arg1: u8, arg2: &0x2::clock::Clock) : bool {
        let v0 = OperationHoldKey{operation: arg1};
        0x2::dynamic_field::exists_<OperationHoldKey>(&arg0.id, v0) && 0x2::clock::timestamp_ms(arg2) / 1000 * 1000 < *0x2::dynamic_field::borrow<OperationHoldKey, u64>(&arg0.id, v0)
    }

    fun is_points_coin(arg0: &0x1::ascii::String) : bool {
        if (*arg0 == 0x1::ascii::string(b"34fe4f3c9e450fed4d0a3c587ed842eec5313c30c3cc3c0841247c49425e246b::suilend_point::SUILEND_POINT")) {
            true
        } else if (*arg0 == 0x1::ascii::string(b"97d2a76efce8e7cdf55b781bd3d23382237fb1d095f9b9cad0bf1fd5f7176b62::suilend_point_2::SUILEND_POINT_2")) {
            true
        } else {
            *arg0 == 0x1::ascii::string(b"d86d5f22641acb7a2880b3884bfe8e98bf3f8e74af3e38fb3eec7b758766d628::steamm_point::STEAMM_POINT")
        }
    }

    public fun is_withdraw_hold_exempt<T0>(arg0: &LendingMarket<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) : bool {
        let v0 = WithdrawHoldExemptKey{obligation_id: arg1};
        0x2::dynamic_field::exists_<WithdrawHoldExemptKey>(&arg0.id, v0) && is_bound_to_current_hold<T0>(arg0, *0x2::dynamic_field::borrow<WithdrawHoldExemptKey, u64>(&arg0.id, v0), 2, arg2)
    }

    public fun liquidate<T0, T1, T2>(arg0: &mut LendingMarket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::coin::Coin<T1>, arg6: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T2>>, RateLimiterExemption<T0, T2>) {
        assert!(arg0.version == 9, 1);
        assert!(0x2::coin::value<T1>(arg5) > 0, 2);
        assert_not_paused<T0>(arg0, 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg2));
        let v0 = 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg3);
        assert_not_paused<T0>(arg0, v0);
        assert_not_held<T0>(arg0, v0, 1, arg1, arg4);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::assert_no_stale_oracles(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::refresh<T0>(v1, &mut arg0.reserves, arg4));
        let (v2, v3, v4, v5) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::liquidate<T0>(v1, &mut arg0.reserves, arg2, arg3, arg4, 0x2::coin::value<T1>(arg5));
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::gt(v3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0)), 2);
        assert!(v2 > 0, 2);
        let v6 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v6) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::repay_liquidity<T0, T1>(v6, 0x2::coin::into_balance<T1>(0x2::coin::split<T1>(arg5, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(v3), arg6)), v3);
        let v7 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg3);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v7) == 0x1::type_name::with_defining_ids<T2>(), 3);
        let v8 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::withdraw_ctokens<T0, T2>(v7, v2);
        let (v9, v10) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::deduct_liquidation_fee<T0, T2>(v7, &mut v8, v4, v5);
        let v11 = LiquidateEvent{
            lending_market_id       : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            repay_reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg2)),
            withdraw_reserve_id     : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg3)),
            obligation_id           : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v1),
            repay_coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            withdraw_coin_type      : 0x1::type_name::with_defining_ids<T2>(),
            repay_amount            : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(v3),
            withdraw_amount         : v2,
            protocol_fee_amount     : v9,
            liquidator_bonus_amount : v10,
        };
        0x2::event::emit<LiquidateEvent>(v11);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::zero_out_rewards_if_looped<T0>(v1, &mut arg0.reserves, arg4);
        let v12 = RateLimiterExemption<T0, T2>{amount: 0x2::balance::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T2>>(&v8)};
        (0x2::coin::from_balance<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T2>>(v8, arg6), v12)
    }

    public fun lower_protocol_liquidation_fee<T0, T1>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: u64) {
        assert_current_pause_cap<T0>(arg0, arg1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::replace_protocol_liquidation_fee_bps(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::config_mut<T0>(v0), arg3);
        assert!(arg3 <= v1, 14);
        if (arg3 == v1) {
            return
        };
        let v2 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_protocol_liquidation_fee_lowered<AdminWitness>(v2, 0x2::object::id_address<LendingMarket<T0>>(arg1), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), v1, arg3);
    }

    fun max_borrow_amount<T0>(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::RateLimiter, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>, arg2: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>, arg3: &0x2::clock::Clock) : u64 {
        let v0 = 0x1::u64::min(0x1::u64::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::max_borrow_amount<T0>(arg1, arg2), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::max_borrow_amount<T0>(arg2)), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::usd_to_token_amount_lower_bound<T0>(arg2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::remaining_outflow(&mut arg0, 0x2::clock::timestamp_ms(arg3) / 1000), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1000000000)))));
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::add(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_fee(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::config<T0>(arg2)))));
        let v2 = v1;
        if (v1 + 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::mul(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(v1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::borrow_fee(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::config<T0>(arg2)))) > v0 && v1 > 0) {
            v2 = v1 - 1;
        };
        v2
    }

    public fun obligation<T0>(arg0: &LendingMarket<T0>, arg1: 0x2::object::ID) : &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0> {
        0x2::object_table::borrow<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&arg0.obligations, arg1)
    }

    fun max_withdraw_amount<T0>(arg0: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::RateLimiter, arg1: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>, arg2: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>, arg3: &0x2::clock::Clock) : u64 {
        let v0 = if (!charges_rate_limiter<T0>(arg2)) {
            18446744073709551615
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::saturating_floor(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::div(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::usd_to_token_amount_lower_bound<T0>(arg2, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::remaining_outflow(&mut arg0, 0x2::clock::timestamp_ms(arg3) / 1000), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(1000000000))), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::ctoken_ratio<T0>(arg2)))
        };
        0x1::u64::min(0x1::u64::min(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::max_withdraw_amount<T0>(arg1, arg2), v0), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::max_redeem_amount<T0>(arg2))
    }

    entry fun migrate<T0>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: &0x2::clock::Clock) {
        assert!(arg1.version <= 9 - 1, 1);
        let v0 = arg1.version;
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::migrate_from_windows(&mut arg1.rate_limiter, v0, 0x2::clock::timestamp_ms(arg2) / 1000);
        arg1.version = 9;
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_market_migrated<AdminWitness>(v1, 0x2::object::id_address<LendingMarket<T0>>(arg1), v0, 9);
    }

    public fun new_obligation_owner_cap<T0>(arg0: &LendingMarketOwnerCap<T0>, arg1: &LendingMarket<T0>, arg2: 0x2::object::ID, arg3: &mut 0x2::tx_context::TxContext) : ObligationOwnerCap<T0> {
        assert!(arg1.version == 9, 1);
        assert!(0x2::object_table::contains<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&arg1.obligations, arg2), 6);
        let v0 = ObligationOwnerCap<T0>{
            id            : 0x2::object::new(arg3),
            obligation_id : arg2,
        };
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_obligation_owner_cap_minted<AdminWitness>(v1, 0x2::object::id_address<LendingMarket<T0>>(arg1), 0x2::object::id_to_address(&arg2), 0x2::object::id_address<ObligationOwnerCap<T0>>(&v0));
        v0
    }

    public fun new_pause_cap<T0>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x2::object::id<LendingMarket<T0>>(arg1);
        assert!(arg0.lending_market_id == v0, 12);
        let v1 = pause_cap_generation<T0>(arg1) + 1;
        let v2 = &mut arg1.id;
        let v3 = PauseCapGenerationKey{dummy_field: false};
        upsert_field<PauseCapGenerationKey, u64>(v2, v3, v1);
        let v4 = EmergencyPauseCap<T0>{
            id                : 0x2::object::new(arg3),
            lending_market_id : v0,
            generation        : v1,
        };
        let v5 = PauseCapRotatedEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg1),
            new_cap_id        : 0x2::object::id_address<EmergencyPauseCap<T0>>(&v4),
            generation        : v1,
        };
        0x2::event::emit<PauseCapRotatedEvent>(v5);
        restart_holds<T0>(arg1);
        0x2::transfer::transfer<EmergencyPauseCap<T0>>(v4, arg2);
    }

    public fun obligation_id<T0>(arg0: &ObligationOwnerCap<T0>) : 0x2::object::ID {
        arg0.obligation_id
    }

    public fun operation_borrow() : u8 {
        0
    }

    public fun operation_liquidate() : u8 {
        1
    }

    public fun operation_withdraw() : u8 {
        2
    }

    fun pause_cap_generation<T0>(arg0: &LendingMarket<T0>) : u64 {
        let v0 = PauseCapGenerationKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<PauseCapGenerationKey>(&arg0.id, v0)) {
            return 0
        };
        let v1 = PauseCapGenerationKey{dummy_field: false};
        *0x2::dynamic_field::borrow<PauseCapGenerationKey, u64>(&arg0.id, v1)
    }

    public(friend) fun pool_reward_grace_period_ms<T0>(arg0: &LendingMarket<T0>) : u64 {
        let v0 = PoolRewardGracePeriodKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<PoolRewardGracePeriodKey>(&arg0.id, v0)) {
            let v2 = PoolRewardGracePeriodKey{dummy_field: false};
            *0x2::dynamic_field::borrow<PoolRewardGracePeriodKey, u64>(&arg0.id, v2)
        } else {
            7776000000
        }
    }

    public fun rate_limiter_exemption_amount<T0, T1>(arg0: &RateLimiterExemption<T0, T1>) : u64 {
        arg0.amount
    }

    public fun rebalance_staker<T0>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &mut 0x3::sui_system::SuiSystemState, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::rebalance_staker<T0>(v0, arg2, arg3);
    }

    public fun redeem_ctokens_and_withdraw_liquidity<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: 0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>, arg4: 0x1::option::Option<RateLimiterExemption<T0, T1>>, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = redeem_ctokens_and_withdraw_liquidity_request<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5);
        fulfill_liquidity_request<T0, T1>(arg0, arg1, v0, arg5)
    }

    public fun redeem_ctokens_and_withdraw_liquidity_request<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: 0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>, arg4: 0x1::option::Option<RateLimiterExemption<T0, T1>>, arg5: &mut 0x2::tx_context::TxContext) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::LiquidityRequest<T0, T1> {
        assert!(arg0.version == 9, 1);
        assert!(0x2::coin::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&arg3) > 0, 2);
        let v0 = 0x2::coin::value<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(&arg3);
        let v1 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v1) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(v1, arg2);
        let v2 = false;
        if (0x1::option::is_some<RateLimiterExemption<T0, T1>>(&arg4)) {
            if (0x1::option::borrow_mut<RateLimiterExemption<T0, T1>>(&mut arg4).amount >= v0) {
                v2 = true;
            };
        };
        if (!v2 && charges_rate_limiter<T0>(v1)) {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::process_qty(&mut arg0.rate_limiter, 0x2::clock::timestamp_ms(arg2) / 1000, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::ctoken_market_value_upper_bound<T0>(v1, v0));
        };
        let v3 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::redeem_ctokens<T0, T1>(v1, 0x2::coin::into_balance<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(arg3));
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::liquidity_request_amount<T0, T1>(&v3) > 0, 2);
        let v4 = RedeemEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v1),
            ctoken_amount     : v0,
            liquidity_amount  : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::liquidity_request_amount<T0, T1>(&v3),
        };
        0x2::event::emit<RedeemEvent>(v4);
        v3
    }

    public fun refresh_obligation<T0>(arg0: &mut LendingMarket<T0>, arg1: 0x2::object::ID, arg2: &0x2::clock::Clock) {
        assert!(arg0.version == 9, 1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::assert_no_stale_oracles(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::refresh<T0>(0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg1), &mut arg0.reserves, arg2));
    }

    public fun refresh_reserve_price<T0>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject) {
        abort 13
    }

    public fun refresh_reserve_price_pro_compatible<T0>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0x2::clock::Clock, arg3: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::update_price_pro_compatible<T0>(v0, arg2, arg3);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::stable_pause_trip_gap_bps<T0>(v0);
        if (0x1::option::is_some<u64>(&v1)) {
            trip_auto_hold<T0>(arg0, arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_stablecoin_depeg(), arg2);
        };
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::ema_trip<T0>(v0, arg2)) {
            trip_auto_hold<T0>(arg0, arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_ema_gap(), arg2);
        };
    }

    public fun repay<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock, arg4: &mut 0x2::coin::Coin<T1>, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg2);
        let v1 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v1) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::compound_interest<T0>(v1, arg3);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::repay<T0>(v0, v1, arg3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::from(0x2::coin::value<T1>(arg4)));
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::repay_liquidity<T0, T1>(v1, 0x2::coin::into_balance<T1>(0x2::coin::split<T1>(arg4, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(v2), arg5)), v2);
        let v3 = RepayEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v1),
            obligation_id     : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v0),
            liquidity_amount  : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::decimal::ceil(v2),
        };
        0x2::event::emit<RepayEvent>(v3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::zero_out_rewards_if_looped<T0>(v0, &mut arg0.reserves, arg3);
    }

    public fun reserve_array_index<T0, T1>(arg0: &LendingMarket<T0>) : u64 {
        let v0 = 0;
        while (v0 < 0x1::vector::length<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves)) {
            if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, v0)) == 0x1::type_name::with_defining_ids<T1>()) {
                return v0
            };
            v0 = v0 + 1;
        };
        v0
    }

    public fun reserve_config_builder<T0, T1>(arg0: &LendingMarket<T0>, arg1: &mut 0x2::tx_context::TxContext) : 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfigBuilder {
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::from(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::config<T0>(reserve<T0, T1>(arg0)), arg1)
    }

    public fun reserves<T0>(arg0: &LendingMarket<T0>) : &vector<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>> {
        &arg0.reserves
    }

    fun restart_holds<T0>(arg0: &mut LendingMarket<T0>) {
        let v0 = 0;
        while (v0 <= 2) {
            let v1 = OperationHoldKey{operation: v0};
            let v2 = if (0x2::dynamic_field::exists_<OperationHoldKey>(&arg0.id, v1)) {
                *0x2::dynamic_field::borrow<OperationHoldKey, u64>(&arg0.id, v1)
            } else {
                0
            };
            if (v2 != 0) {
                let v3 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::stored(&arg0.id, v0);
                let v4 = if (0x1::option::is_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(&v3)) {
                    0x1::option::destroy_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(v3)
                } else {
                    0x1::option::destroy_none<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(v3);
                    0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::new(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_manual(), 0x1::option::none<0x1::type_name::TypeName>())
                };
                0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::record(&mut arg0.id, v0, v4, false, true);
                write_hold<T0>(arg0, v0, v2, true, v4);
            };
            v0 = v0 + 1;
        };
    }

    public fun retire_pool_reward<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(!is_points_coin(0x1::type_name::as_string(&v0)), 3);
        let v1 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        let (v2, v3) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::liquidity_mining::retire_pool_reward<T1>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::pool_reward_manager_mut<T0>(v1, arg3), arg4, pool_reward_grace_period_ms<T0>(arg1), arg5);
        let v4 = v3;
        let v5 = v2;
        let v6 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_pool_reward_retired<AdminWitness>(v6, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v1), arg3, arg4, 0x2::object::id_to_address(&v5), 0x1::type_name::with_defining_ids<T1>(), 0x2::balance::value<T1>(&v4));
        0x2::coin::from_balance<T1>(v4, arg6)
    }

    public fun set_auto_hold_duration<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64) {
        assert_current_pause_cap<T0>(arg0, arg1);
        assert!(arg2 >= 3600000 && arg2 <= 604800000, 21);
        if (auto_hold_duration_ms<T0>(arg1) == arg2) {
            return
        };
        let v0 = &mut arg1.id;
        let v1 = AutoHoldDurationKey{dummy_field: false};
        upsert_field<AutoHoldDurationKey, u64>(v0, v1, arg2);
        let v2 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_auto_hold_duration<AdminWitness>(v2, 0x2::object::id_address<LendingMarket<T0>>(arg1), arg2);
    }

    public fun set_fee_receivers<T0>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: vector<address>, arg3: vector<u64>) {
        assert!(arg1.version == 9, 1);
        assert!(0x1::vector::length<address>(&arg2) == 0x1::vector::length<u64>(&arg3), 7);
        assert!(0x1::vector::length<address>(&arg2) > 0, 7);
        let v0 = 0;
        0x1::vector::reverse<u64>(&mut arg3);
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg3)) {
            v0 = v0 + 0x1::vector::pop_back<u64>(&mut arg3);
            v1 = v1 + 1;
        };
        0x1::vector::destroy_empty<u64>(arg3);
        assert!(v0 > 0, 7);
        let v2 = FeeReceiversKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<FeeReceiversKey>(&arg1.id, v2)) {
            let v3 = FeeReceiversKey{dummy_field: false};
            let FeeReceivers {
                receivers    : _,
                weights      : _,
                total_weight : _,
            } = 0x2::dynamic_field::remove<FeeReceiversKey, FeeReceivers>(&mut arg1.id, v3);
        };
        let v7 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_fee_receivers_set<AdminWitness>(v7, 0x2::object::id_address<LendingMarket<T0>>(arg1), arg2, arg3);
        let v8 = FeeReceiversKey{dummy_field: false};
        let v9 = FeeReceivers{
            receivers    : arg2,
            weights      : arg3,
            total_weight : v0,
        };
        0x2::dynamic_field::add<FeeReceiversKey, FeeReceivers>(&mut arg1.id, v8, v9);
    }

    public fun set_lst_redemption_mark<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: &0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T1>, arg4: bool) {
        assert!(arg1.version == 9, 1);
        let v0 = if (arg4) {
            0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_sui_supply<T1>(arg3)
        } else {
            0
        };
        let v1 = if (arg4) {
            0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_lst_supply<T1>(arg3)
        } else {
            0
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lst_trip::set(&mut arg1.id, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg1.reserves, arg2)), 0x1::type_name::with_defining_ids<T1>(), v0, v1, arg4);
    }

    public fun set_market_paused<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: bool) {
        assert_current_pause_cap<T0>(arg0, arg1);
        if (is_market_paused<T0>(arg1) == arg2) {
            return
        };
        let v0 = PauseKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<PauseKey>(&arg1.id, v0)) {
            let v1 = PauseKey{dummy_field: false};
            0x2::dynamic_field::remove<PauseKey, bool>(&mut arg1.id, v1);
        };
        let v2 = PauseKey{dummy_field: false};
        0x2::dynamic_field::add<PauseKey, bool>(&mut arg1.id, v2, arg2);
        let v3 = MarketPauseEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg1),
            paused            : arg2,
        };
        0x2::event::emit<MarketPauseEvent>(v3);
    }

    public fun set_pool_reward_grace_period_ms<T0>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64) {
        assert!(arg1.version == 9, 1);
        assert!(arg2 >= 2592000000 && arg2 <= 31536000000, 23);
        if (pool_reward_grace_period_ms<T0>(arg1) == arg2) {
            return
        };
        let v0 = &mut arg1.id;
        let v1 = PoolRewardGracePeriodKey{dummy_field: false};
        upsert_field<PoolRewardGracePeriodKey, u64>(v0, v1, arg2);
        let v2 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_pool_reward_grace_period<AdminWitness>(v2, 0x2::object::id_address<LendingMarket<T0>>(arg1), arg2);
    }

    public fun set_reserve_hold_override<T0, T1>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: u8, arg4: bool, arg5: &0x2::clock::Clock) {
        assert_current_pause_cap<T0>(arg0, arg1);
        let v0 = 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg1.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::hold_override<T0>(v0);
        assert!(arg3 == 0 || arg3 == 2, 16);
        let v2 = if (arg4) {
            held_generation<T0>(arg1, arg3, arg5)
        } else {
            0
        };
        let v3 = if (arg3 == 0) {
            v2
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::hold_override_borrow_generation(&v1)
        };
        let v4 = if (arg3 == 2) {
            v2
        } else {
            0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::hold_override_withdraw_generation(&v1)
        };
        let v5 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::new_hold_override(v3, v4);
        if (v1 == v5) {
            return
        };
        let v6 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::set_hold_override<T0>(v6, v5);
        let v7 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_reserve_hold_override<AdminWitness>(v7, 0x2::object::id_address<LendingMarket<T0>>(arg1), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v6), v3, v4);
    }

    public fun set_reserve_paused<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool) {
        assert_current_pause_cap<T0>(arg0, arg1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_paused<T0>(v0) == arg3) {
            return
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::set_paused<T0>(v0, arg3);
        let v1 = ReservePauseEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg1),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0),
            paused            : arg3,
        };
        0x2::event::emit<ReservePauseEvent>(v1);
    }

    public fun set_reserve_price_guard<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::set_price_guard<T0>(v0, arg3, arg4, arg5);
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_reserve_price_guard_set<AdminWitness>(v1, 0x2::object::uid_to_address(&arg1.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3, arg4);
    }

    public fun set_reserve_rate_limiter_exempt<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: bool) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        assert!(!arg3 || 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::is_retired(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::config<T0>(v0)), 20);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_rate_limiter_exempt<T0>(v0) == arg3) {
            return
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::set_rate_limiter_exempt<T0>(v0, arg3);
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_reserve_rate_limiter_exempt<AdminWitness>(v1, 0x2::object::id_address<LendingMarket<T0>>(arg1), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3);
    }

    public fun set_staker_validator<T0>(arg0: &mut LendingMarket<T0>, arg1: &LendingMarketOwnerCap<T0>, arg2: u64, arg3: address, arg4: &0x3::sui_system::SuiSystemState) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::set_staker_validator<T0>(v0, arg3, arg4);
        let v1 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_staker_validator_set<AdminWitness>(v1, 0x2::object::uid_to_address(&arg0.id), 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v0), arg3);
    }

    public fun set_withdraw_hold_exempt<T0>(arg0: &EmergencyPauseCap<T0>, arg1: &mut LendingMarket<T0>, arg2: 0x2::object::ID, arg3: bool, arg4: &0x2::clock::Clock) {
        assert_current_pause_cap<T0>(arg0, arg1);
        assert!(0x2::object_table::contains<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&arg1.obligations, arg2), 6);
        let v0 = WithdrawHoldExemptKey{obligation_id: arg2};
        let v1 = if (arg3) {
            let v2 = held_generation<T0>(arg1, 2, arg4);
            if (0x2::dynamic_field::exists_<WithdrawHoldExemptKey>(&arg1.id, v0) && *0x2::dynamic_field::borrow<WithdrawHoldExemptKey, u64>(&arg1.id, v0) == v2) {
                return
            };
            let v3 = &mut arg1.id;
            upsert_field<WithdrawHoldExemptKey, u64>(v3, v0, v2);
            v2
        } else {
            if (!0x2::dynamic_field::exists_<WithdrawHoldExemptKey>(&arg1.id, v0)) {
                return
            };
            if (!is_withdraw_hold_exempt<T0>(arg1, arg2, arg4)) {
                return
            };
            0x2::dynamic_field::remove<WithdrawHoldExemptKey, u64>(&mut arg1.id, v0)
        };
        let v4 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_withdraw_hold_exempt<AdminWitness>(v4, 0x2::object::id_address<LendingMarket<T0>>(arg1), 0x2::object::id_to_address(&arg2), arg3, v1);
    }

    fun start_hold<T0>(arg0: &mut LendingMarket<T0>, arg1: u8, arg2: u64, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason, arg4: bool, arg5: &0x2::clock::Clock) : bool {
        let v0 = OperationHoldKey{operation: arg1};
        let v1 = if (0x2::dynamic_field::exists_<OperationHoldKey>(&arg0.id, v0)) {
            let v2 = OperationHoldKey{operation: arg1};
            *0x2::dynamic_field::borrow<OperationHoldKey, u64>(&arg0.id, v2)
        } else {
            0
        };
        let v3 = 0x2::clock::timestamp_ms(arg5) < v1;
        let v4 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::stored(&arg0.id, arg1);
        let v5 = v4 == 0x1::option::some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(arg3) || !arg4 && 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::tripped_this_hold(&arg0.id, arg1, arg3);
        let (v6, v7, v8) = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::next_hold(v3, v5, arg4, v1, arg2);
        if (!v8) {
            return false
        };
        let v9 = v3 && (!arg4 || !v6);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::record(&mut arg0.id, arg1, arg3, arg2 == 0, v9);
        let v10 = if (arg2 == 0 && v3) {
            if (0x1::option::is_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(&v4)) {
                0x1::option::destroy_some<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(v4)
            } else {
                0x1::option::destroy_none<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason>(v4);
                0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::new(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_manual(), 0x1::option::none<0x1::type_name::TypeName>())
            }
        } else {
            arg3
        };
        write_hold<T0>(arg0, arg1, v7, v6, v10);
        true
    }

    fun trip_auto_hold<T0>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: u8, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::object::id_address<LendingMarket<T0>>(arg0);
        let v1 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::new(arg2, 0x1::option::some<0x1::type_name::TypeName>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1))));
        let v2 = 0x2::clock::timestamp_ms(arg3) + auto_hold_duration_ms<T0>(arg0);
        let v3 = start_hold<T0>(arg0, 0, v2, v1, false, arg3);
        let v4 = start_hold<T0>(arg0, 2, v2, v1, false, arg3);
        if (!v3 && !v4) {
            return
        };
        let v5 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        let v6 = AdminWitness{dummy_field: false};
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::clear_tripped_hold_override<AdminWitness, T0>(v6, v0, v5, v3, v4);
        let v7 = AdminWitness{dummy_field: false};
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::emit_auto_hold_tripped<AdminWitness, T0>(v7, v0, v5, arg2, v2);
    }

    fun trip_lst_rate<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        assert!(arg0.version == 9, 1);
        if (!0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lst_trip::dropped(&mut arg0.id, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1)), 0x1::type_name::with_defining_ids<T1>(), arg2, arg3)) {
            return
        };
        trip_auto_hold<T0>(arg0, arg1, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason_lst(), arg4);
    }

    public fun trip_lst_redemption_drop<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T1>, arg3: &0x2::clock::Clock) {
        trip_lst_rate<T0, T1>(arg0, arg1, 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_sui_supply<T1>(arg2), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_lst_supply<T1>(arg2), arg3);
    }

    public fun unstake_sui_from_staker<T0>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::LiquidityRequest<T0, 0x2::sui::SUI>, arg3: &mut 0x3::sui_system::SuiSystemState, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.version == 9, 1);
        let v0 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) != 0x1::type_name::with_defining_ids<0x2::sui::SUI>()) {
            return
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::unstake_sui_from_staker<T0, 0x2::sui::SUI>(v0, arg2, arg3, arg4);
    }

    public fun update_rate_limiter_config<T0>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: &0x2::clock::Clock, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::RateLimiterConfig) {
        assert!(arg1.version == 9, 1);
        arg1.rate_limiter = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::new(arg3, 0x2::clock::timestamp_ms(arg2) / 1000);
        let v0 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_admin::emit_rate_limiter_config_updated<AdminWitness>(v0, 0x2::object::id_address<LendingMarket<T0>>(arg1), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::window_duration(&arg3), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::rate_limiter::max_outflow(&arg3));
    }

    public fun update_reserve_config<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig) {
        assert!(arg1.version == 9, 1);
        abort 22
    }

    public fun update_reserve_config_with_clock<T0, T1>(arg0: &LendingMarketOwnerCap<T0>, arg1: &mut LendingMarket<T0>, arg2: u64, arg3: &0x2::clock::Clock, arg4: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve_config::ReserveConfig) {
        assert!(arg1.version == 9, 1);
        let v0 = 0x2::object::id_address<LendingMarket<T0>>(arg1);
        let v1 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg1.reserves, arg2);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v1) == 0x1::type_name::with_defining_ids<T1>(), 3);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::update_reserve_config_with_clock<T0>(v1, arg3, arg4);
        let v2 = AdminWitness{dummy_field: false};
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::emit_reserve_config_updated<AdminWitness, T0>(v2, v0, v1);
        if (0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_rate_limiter_exempt<T0>(v1) && !0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::is_rate_limiter_exempt<T0>(v1)) {
            let v3 = AdminWitness{dummy_field: false};
            0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_reserve_rate_limiter_exempt<AdminWitness>(v3, v0, 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v1), false);
        };
    }

    fun upsert_field<T0: copy + drop + store, T1: drop + store>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: T1) {
        if (0x2::dynamic_field::exists_<T0>(arg0, arg1)) {
            *0x2::dynamic_field::borrow_mut<T0, T1>(arg0, arg1) = arg2;
        } else {
            0x2::dynamic_field::add<T0, T1>(arg0, arg1, arg2);
        };
    }

    public fun withdraw_ctokens<T0, T1>(arg0: &mut LendingMarket<T0>, arg1: u64, arg2: &ObligationOwnerCap<T0>, arg3: &0x2::clock::Clock, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>> {
        assert!(arg0.version == 9, 1);
        assert!(arg4 > 0, 2);
        let v0 = 0x1::vector::borrow<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&arg0.reserves, arg1);
        assert_not_paused<T0>(arg0, v0);
        assert!(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::coin_type<T0>(v0) == 0x1::type_name::with_defining_ids<T1>(), 3);
        assert_not_held<T0>(arg0, v0, 2, arg2.obligation_id, arg3);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(&mut arg0.obligations, arg2.obligation_id);
        let v2 = 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::refresh<T0>(v1, &mut arg0.reserves, arg3);
        let v3 = 0x1::vector::borrow_mut<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(&mut arg0.reserves, arg1);
        if (arg4 == 18446744073709551615) {
            arg4 = max_withdraw_amount<T0>(arg0.rate_limiter, v1, v3, arg3);
        };
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::withdraw<T0>(v1, v3, arg3, arg4, v2);
        let v4 = WithdrawEvent{
            lending_market_id : 0x2::object::id_address<LendingMarket<T0>>(arg0),
            coin_type         : 0x1::type_name::with_defining_ids<T1>(),
            reserve_id        : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::Reserve<T0>>(v3),
            obligation_id     : 0x2::object::id_address<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::Obligation<T0>>(v1),
            ctoken_amount     : arg4,
        };
        0x2::event::emit<WithdrawEvent>(v4);
        0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::obligation::zero_out_rewards_if_looped<T0>(v1, &mut arg0.reserves, arg3);
        0x2::coin::from_balance<0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::CToken<T0, T1>>(0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::reserve::withdraw_ctokens<T0, T1>(v3, arg4), arg5)
    }

    fun write_hold<T0>(arg0: &mut LendingMarket<T0>, arg1: u8, arg2: u64, arg3: bool, arg4: 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::HoldReason) {
        let v0 = &mut arg0.id;
        let v1 = OperationHoldKey{operation: arg1};
        upsert_field<OperationHoldKey, u64>(v0, v1, arg2);
        let v2 = if (arg3) {
            1
        } else {
            0
        };
        let v3 = hold_generation<T0>(arg0, arg1) + v2;
        let v4 = &mut arg0.id;
        let v5 = OperationHoldGenerationKey{operation: arg1};
        upsert_field<OperationHoldGenerationKey, u64>(v4, v5, v3);
        let v6 = AdminWitness{dummy_field: false};
        0xe34bea9fedef06e25944ece80d361574d211dbb085b6e3e413fdf8facc1133d9::suilend_lending_market::emit_operation_hold<AdminWitness>(v6, 0x2::object::id_address<LendingMarket<T0>>(arg0), arg1, arg2, v3, 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::reason(&arg4), 0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::hold_reason::asset(&arg4));
    }

    // decompiled from Move bytecode v7
}

