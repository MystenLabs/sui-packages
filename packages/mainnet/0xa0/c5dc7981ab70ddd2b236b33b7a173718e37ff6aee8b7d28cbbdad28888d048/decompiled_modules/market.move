module 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::market {
    struct Market<phantom T0> has key {
        id: 0x2::object::UID,
        fun_mask: u256,
        vaults_locked: bool,
        symbols_locked: bool,
        rebate_rate: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
        rebase_fee_model: 0x2::object::ID,
        referrals: 0x2::table::Table<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>,
        vaults: 0x2::bag::Bag,
        symbols: 0x2::bag::Bag,
        positions: 0x2::bag::Bag,
        orders: 0x2::bag::Bag,
        lp_supply: 0x2::balance::Supply<T0>,
    }

    struct SymbolConfig has store, key {
        id: 0x2::object::UID,
        max_opening_size: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        max_opening_size_enabled: bool,
        max_opening_size_per_position: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        max_opening_size_per_position_enabled: bool,
        instant_exit_fee_config: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::PositionInstantExitFeeConfig,
    }

    struct WrappedPositionConfig<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        enabled: bool,
        inner: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::PositionConfig,
    }

    struct PositionCap<phantom T0, phantom T1, phantom T2> has key {
        id: 0x2::object::UID,
    }

    struct OrderCap<phantom T0, phantom T1, phantom T2, phantom T3> has key {
        id: 0x2::object::UID,
        position_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct MarketVersion has store, key {
        id: 0x2::object::UID,
        version: u64,
    }

    struct OrderConfig has store, key {
        id: 0x2::object::UID,
        min_fee: u64,
        min_collateral_value: u64,
    }

    struct SwapPriceTimestampConfig has copy, drop, store {
        max_interval: u64,
    }

    struct LossProtectionVaultConfig<phantom T0> has store, key {
        id: 0x2::object::UID,
        enabled: bool,
        vault: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::LossProtectionVault<T0>,
        liquidation_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
        loss_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
    }

    struct LONG has drop {
        dummy_field: bool,
    }

    struct SHORT has drop {
        dummy_field: bool,
    }

    struct VaultName<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct VaultAmountConfigKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct PauseAuthorityKey has copy, drop, store {
        dummy_field: bool,
    }

    struct KeepersKey has copy, drop, store {
        dummy_field: bool,
    }

    struct VaultPriceTimestampKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct SymbolPriceTimestampKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct LpActionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct LpAction has drop, store {
        digest: vector<u8>,
        kind: u8,
    }

    struct ValuationUpdateKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SwapPriceTimestampConfigKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SwapImpactConfigKey has copy, drop, store {
        dummy_field: bool,
    }

    struct SwapImpactConfig has store, key {
        id: 0x2::object::UID,
        enabled: bool,
        impact_multiplier: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        max_impact_rate: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
    }

    struct EmaVolatilityFeeConfigKey has copy, drop, store {
        dummy_field: bool,
    }

    struct EmaVolatilityFeeConfig has store, key {
        id: 0x2::object::UID,
        enabled: bool,
        multiplier: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        max_fee_rate: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
    }

    struct LossProtectionVaultName<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct SymbolName<phantom T0, phantom T1> has copy, drop, store {
        dummy_field: bool,
    }

    struct PositionName<phantom T0, phantom T1, phantom T2> has copy, drop, store {
        id: 0x2::object::ID,
        owner: address,
    }

    struct OrderName<phantom T0, phantom T1, phantom T2, phantom T3> has copy, drop, store {
        id: 0x2::object::ID,
        owner: address,
        position_id: 0x1::option::Option<0x2::object::ID>,
    }

    struct MarketCreated has copy, drop {
        referrals_parent: 0x2::object::ID,
        vaults_parent: 0x2::object::ID,
        symbols_parent: 0x2::object::ID,
        positions_parent: 0x2::object::ID,
        orders_parent: 0x2::object::ID,
    }

    struct MarketFunMaskUpdated has copy, drop {
        fun_mask: u256,
    }

    struct VaultCreated<phantom T0> has copy, drop {
        dummy_field: bool,
    }

    struct LossProtectionVaultCreated<phantom T0> has copy, drop {
        liquidation_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
        loss_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
    }

    struct LossProtectionVaultConfigUpdated<phantom T0> has copy, drop {
        liquidation_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
        loss_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
    }

    struct LossProtectionVaultEnabledUpdated<phantom T0> has copy, drop {
        enabled: bool,
    }

    struct SymbolCreated<phantom T0, phantom T1> has copy, drop {
        dummy_field: bool,
    }

    struct SymbolRemoved<phantom T0, phantom T1> has copy, drop {
        dummy_field: bool,
    }

    struct VaultRemoved<phantom T0> has copy, drop {
        dummy_field: bool,
    }

    struct VaultEmptied<phantom T0> has copy, drop {
        withdrawn_amount: u64,
    }

    struct CollateralAdded<phantom T0, phantom T1, phantom T2> has copy, drop {
        dummy_field: bool,
    }

    struct CollateralRemoved<phantom T0, phantom T1, phantom T2> has copy, drop {
        dummy_field: bool,
    }

    struct SymbolStatusUpdated<phantom T0, phantom T1> has copy, drop {
        open_enabled: bool,
        decrease_enabled: bool,
        liquidate_enabled: bool,
    }

    struct VaultStatusUpdated<phantom T0> has copy, drop {
        enabled: bool,
    }

    struct VaultWeightUpdated<phantom T0> has copy, drop {
        weight: u256,
    }

    struct VaultAmountConfigUpdated<phantom T0> has copy, drop {
        min_amount: u64,
        max_amount: u64,
    }

    struct VaultAggPriceConfigParamsUpdated<phantom T0> has copy, drop {
        max_interval: u64,
        max_price_confidence: u64,
    }

    struct SwapPriceTimestampConfigUpdated has copy, drop {
        max_interval: u64,
    }

    struct FeeConfigUpdated<phantom T0> has copy, drop {
        fee_rate_percent: u8,
        fee_collector: address,
    }

    struct LiquidationFeeConfigUpdated<phantom T0> has copy, drop {
        fee_rate: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate,
        fee_collector: address,
    }

    struct MarketVersionUpdated<phantom T0> has copy, drop {
        old_version: u64,
        new_version: u64,
    }

    struct OrderConfigUpdated<phantom T0> has copy, drop {
        min_fee: u64,
        min_collateral_value: u64,
    }

    struct PositionConfigReplaced<phantom T0, phantom T1> has copy, drop {
        max_leverage: u64,
        min_holding_duration: u64,
        max_reserved_multiplier: u64,
        min_collateral_value: u256,
        open_fee_bps: u128,
        decrease_fee_bps: u128,
        liquidation_threshold: u128,
        liquidation_bonus: u128,
    }

    struct PositionClaimed<T0: copy + drop, T1: copy + drop> has copy, drop {
        position_name: 0x1::option::Option<T0>,
        event: T1,
    }

    struct Deposited<phantom T0> has copy, drop {
        minter: address,
        price: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        deposit_amount: u64,
        mint_amount: u64,
        fee_value: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    struct AdminLiquidityAdded<phantom T0> has copy, drop {
        depositer: address,
        deposit_amount: u64,
        after_liquidity: u64,
    }

    struct LossProtectionVaultDeposited<phantom T0> has copy, drop {
        depositer: address,
        deposit_amount: u64,
        after_balance: u64,
    }

    struct LossProtectionVaultWithdrawn<phantom T0> has copy, drop {
        withdrawer: address,
        withdraw_amount: u64,
        after_balance: u64,
    }

    struct Withdrawn<phantom T0> has copy, drop {
        burner: address,
        price: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        withdraw_amount: u64,
        burn_amount: u64,
        fee_value: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    struct Swapped<phantom T0, phantom T1> has copy, drop {
        swapper: address,
        source_price: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        dest_price: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        source_amount: u64,
        dest_amount: u64,
        fee_value: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    struct OrderCreated<T0: copy + drop, T1: copy + drop> has copy, drop {
        order_name: T0,
        event: T1,
    }

    struct OrderExecuted<T0: copy + drop, T1: copy + drop> has copy, drop {
        executor: address,
        order_name: T0,
        claim: T1,
    }

    struct OrderCleared<T0: copy + drop> has copy, drop {
        order_name: T0,
    }

    struct VaultInfo has drop {
        price: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice,
        value: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    struct VaultsValuation {
        timestamp: u64,
        num: u64,
        handled: 0x2::vec_map::VecMap<0x1::type_name::TypeName, VaultInfo>,
        total_weight: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        value: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    struct SymbolsValuation {
        timestamp: u64,
        num: u64,
        lp_supply_amount: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
        handled: 0x2::vec_set::VecSet<0x1::type_name::TypeName>,
        value: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::SDecimal,
    }

    struct TradingFeederKey has copy, drop, store {
        id: 0x2::object::ID,
    }

    struct TradingFeederPriceConfig has store, key {
        id: 0x2::object::UID,
        max_interval: u64,
        max_confidence: u64,
        use_confidence_adjusted_price: bool,
        confidence_adjust_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    struct VaultRRFeederKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct VaultRRPythProKey<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct TradingPythProKeyV1<phantom T0> has copy, drop, store {
        dummy_field: bool,
    }

    struct TradingPythProConfigV1 has store, key {
        id: 0x2::object::UID,
        max_interval: u64,
        max_confidence: u64,
        use_confidence_adjusted_price: bool,
        confidence_adjust_percentage: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal,
    }

    public fun swap<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun add_collateral_to_symbol<T0, T1, T2, T3>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = SymbolName<T2, T3>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::add_collateral_to_symbol<T1>(0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v0));
        let v1 = CollateralAdded<T1, T2, T3>{dummy_field: false};
        0x2::event::emit<CollateralAdded<T1, T2, T3>>(v1);
    }

    entry fun add_keeper<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: address) {
        let v0 = KeepersKey{dummy_field: false};
        if (!0x2::dynamic_field::exists_<KeepersKey>(&arg1.id, v0)) {
            0x2::dynamic_field::add<KeepersKey, 0x2::vec_set::VecSet<address>>(&mut arg1.id, v0, 0x2::vec_set::empty<address>());
        };
        let v1 = 0x2::dynamic_field::borrow_mut<KeepersKey, 0x2::vec_set::VecSet<address>>(&mut arg1.id, v0);
        if (!0x2::vec_set::contains<address>(v1, &arg2)) {
            0x2::vec_set::insert<address>(v1, arg2);
        };
    }

    public entry fun add_new_referral<T0>(arg0: &mut Market<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 1 == 0, 1);
        let v0 = 0x2::tx_context::sender(arg2);
        assert!(!0x2::table::contains<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>(&arg0.referrals, v0), 3);
        0x2::table::add<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>(&mut arg0.referrals, v0, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::new_referral(arg1, arg0.rebate_rate));
    }

    public entry fun add_new_symbol<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64, arg4: &0x2::coin::CoinMetadata<T1>, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: u256, arg7: u128, arg8: u64, arg9: u64, arg10: u64, arg11: u256, arg12: u128, arg13: u128, arg14: u128, arg15: u128, arg16: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun add_new_symbol_v1_1<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64, arg4: &0x2::coin::CoinMetadata<T1>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: u256, arg7: u128, arg8: u64, arg9: u64, arg10: u64, arg11: u256, arg12: u128, arg13: u128, arg14: u128, arg15: u128, arg16: &mut 0x2::tx_context::TxContext) {
        let v0 = WrappedPositionConfig<T1, T2>{
            id      : 0x2::object::new(arg16),
            enabled : true,
            inner   : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::new_position_config(arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15),
        };
        0x2::transfer::share_object<WrappedPositionConfig<T1, T2>>(v0);
        let v1 = SymbolName<T1, T2>{dummy_field: false};
        0x2::bag::add<SymbolName<T1, T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v1, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_symbol(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::create_funding_fee_model(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg6), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg7), arg16), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::new_agg_price_config_v1_1<T1>(arg2, arg3, arg4, arg5)));
        let v2 = SymbolCreated<T1, T2>{dummy_field: false};
        0x2::event::emit<SymbolCreated<T1, T2>>(v2);
    }

    public entry fun add_new_symbol_v1_1_with_currency<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64, arg4: &0x2::coin_registry::Currency<T1>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: u256, arg7: u128, arg8: u64, arg9: u64, arg10: u64, arg11: u256, arg12: u128, arg13: u128, arg14: u128, arg15: u128, arg16: &mut 0x2::tx_context::TxContext) {
        let v0 = WrappedPositionConfig<T1, T2>{
            id      : 0x2::object::new(arg16),
            enabled : true,
            inner   : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::new_position_config(arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15),
        };
        0x2::transfer::share_object<WrappedPositionConfig<T1, T2>>(v0);
        let v1 = SymbolName<T1, T2>{dummy_field: false};
        0x2::bag::add<SymbolName<T1, T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v1, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_symbol(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::create_funding_fee_model(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg6), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg7), arg16), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::new_agg_price_config_v1_1_from_currency<T1>(arg2, arg3, arg4, arg5)));
        let v2 = SymbolCreated<T1, T2>{dummy_field: false};
        0x2::event::emit<SymbolCreated<T1, T2>>(v2);
    }

    public entry fun add_new_vault<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: u64, arg4: u64, arg5: &0x2::coin::CoinMetadata<T1>, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: u256, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun add_new_vault_v1_1<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: u64, arg4: u64, arg5: &0x2::coin::CoinMetadata<T1>, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u256, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = VaultName<T1>{dummy_field: false};
        0x2::bag::add<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_vault<T1>(arg2, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::create_reserving_fee_model(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg7), arg8), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::new_agg_price_config_v1_1<T1>(arg3, arg4, arg5, arg6)));
        let v1 = VaultCreated<T1>{dummy_field: false};
        0x2::event::emit<VaultCreated<T1>>(v1);
    }

    public entry fun add_new_vault_v1_1_with_currency<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: u64, arg4: u64, arg5: &0x2::coin_registry::Currency<T1>, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u256, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = VaultName<T1>{dummy_field: false};
        0x2::bag::add<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_vault<T1>(arg2, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::create_reserving_fee_model(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg7), arg8), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::new_agg_price_config_v1_1_from_currency<T1>(arg3, arg4, arg5, arg6)));
        let v1 = VaultCreated<T1>{dummy_field: false};
        0x2::event::emit<VaultCreated<T1>>(v1);
    }

    public fun admin_add_liquidity_to_vault<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: 0x2::coin::Coin<T1>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 1099511627776 == 0, 1);
        let v0 = VaultName<T1>{dummy_field: false};
        let (_, v2) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::admin_add_liquidity_to_vault<T1>(arg0, 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0), 0x2::coin::into_balance<T1>(arg2));
        let v3 = AdminLiquidityAdded<T1>{
            depositer       : 0x2::tx_context::sender(arg3),
            deposit_amount  : 0x2::coin::value<T1>(&arg2),
            after_liquidity : v2,
        };
        0x2::event::emit<AdminLiquidityAdded<T1>>(v3);
    }

    public entry fun admin_clear_closed_position<T0, T1, T2, T3>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: address, arg2: &mut Market<T0>, arg3: PositionCap<T1, T2, T3>, arg4: &0x2::tx_context::TxContext) {
        assert!(arg2.fun_mask & 17179869184 == 0, 1);
        let PositionCap { id: v0 } = arg3;
        let v1 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&v0),
            owner : arg1,
        };
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::destroy_position<T1>(0x2::bag::remove<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg2.positions, v1));
        0x2::object::delete(v0);
    }

    public entry fun admin_clear_closed_position_v1_1<T0, T1, T2, T3>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: address, arg2: &mut Market<T0>, arg3: address, arg4: &0x2::tx_context::TxContext) {
        assert!(arg2.fun_mask & 68719476736 == 0, 1);
        let v0 = PositionName<T1, T2, T3>{
            id    : 0x2::object::id_from_address(arg3),
            owner : arg1,
        };
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::destroy_position<T1>(0x2::bag::remove<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg2.positions, v0));
    }

    public entry fun admin_decrease_position_v1_2<T0, T1, T2, T3, T4>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &0x2::clock::Clock, arg2: &mut Market<T0>, arg3: &mut PositionCap<T1, T2, T3>, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg5: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u256, arg12: address, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun admin_decrease_position_v1_3<T0, T1, T2, T3, T4>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &0x2::clock::Clock, arg2: &mut Market<T0>, arg3: address, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg5: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u256, arg12: address, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun admin_decrease_position_v3_1<T0, T1, T2, T3, T4>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &0x2::clock::Clock, arg2: &mut Market<T0>, arg3: address, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg5: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg6: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg9: 0x2::coin::Coin<T4>, arg10: u8, arg11: u64, arg12: u256, arg13: address, arg14: &mut 0x2::tx_context::TxContext) {
        assert!(arg2.fun_mask & 316912650057057350374175801344 == 0, 1);
        assert!(!arg2.vaults_locked && !arg2.symbols_locked, 2);
        assert!(0x1::type_name::get<0x2::sui::SUI>() == 0x1::type_name::get<T4>(), 15);
        check_version<T0>(arg2);
        let v0 = vault_rr_config<T0, T1>(arg2);
        let v1 = 0x2::clock::timestamp_ms(arg1) / 1000;
        let v2 = update_oi_funding<T0, T2>(arg2, v1);
        let v3 = parse_direction<T3>();
        let v4 = SymbolName<T2, T3>{dummy_field: false};
        let v5 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg2.symbols, v4);
        let v6 = PositionName<T1, T2, T3>{
            id    : 0x2::object::id_from_address(arg3),
            owner : arg13,
        };
        let (v7, v8) = referral_data(&arg2.referrals, &arg2.id, arg2.rebate_rate, arg13);
        assert!(arg10 > 0, 6);
        let v9 = index_price_pyth<T2>(&arg2.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v5), arg8, arg6, arg7, arg1, v3);
        let v10 = VaultName<T1>{dummy_field: false};
        let v11 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg2.vaults, v10);
        let v12 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v11), v0, arg6, arg8, arg7, arg1);
        let v13 = 0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&arg2.id, 10001);
        let v14 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_loss_protection_vault<T1>();
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::destroy_empty_loss_protection_vault<T1>(v14);
        let (v15, v16, v17, v18, v19) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::unwrap_decrease_position_result_v2<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::decrease_position_v2_1<T1>(v11, v5, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_rate(v13), 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg2.positions, v6), arg4, arg5, &v12, &v9, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg12), v7, 0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(), v3, arg11, lp_supply_amount<T0>(arg2), v1, v8, v2, &mut v14, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero()));
        pay_from_balance<T1>(v15, arg13, arg14);
        pay_from_balance<T1>(v16, v8, arg14);
        pay_from_balance<T1>(v17, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v13), arg14);
        pay_from_balance<T1>(v18, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v13), arg14);
        0x2::transfer::public_transfer<0x2::coin::Coin<T4>>(arg9, arg13);
        let v20 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v6),
            event         : v19,
        };
        0x2::event::emit<PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>>(v20);
    }

    public entry fun admin_deposit_to_loss_protection_vault<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: 0x2::coin::Coin<T1>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 9444732965739290427392 == 0, 1);
        let v0 = 0x2::coin::value<T1>(&arg2);
        assert!(v0 > 0, 35);
        let v1 = LossProtectionVaultName<T1>{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists_<LossProtectionVaultName<T1>>(&arg1.id, v1), 31);
        let v2 = 0x2::dynamic_object_field::borrow_mut<LossProtectionVaultName<T1>, LossProtectionVaultConfig<T1>>(&mut arg1.id, v1);
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::deposit_to_loss_protection_vault<T1>(&mut v2.vault, 0x2::coin::into_balance<T1>(arg2));
        let v3 = LossProtectionVaultDeposited<T1>{
            depositer      : 0x2::tx_context::sender(arg3),
            deposit_amount : v0,
            after_balance  : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::loss_protection_vault_value<T1>(&v2.vault),
        };
        0x2::event::emit<LossProtectionVaultDeposited<T1>>(v3);
    }

    public entry fun admin_empty_vault<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun admin_empty_vault_v3_1<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg3: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 2535301200456458802993406410752 == 0, 1);
        let v0 = VaultName<T1>{dummy_field: false};
        let v1 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0);
        let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_liquidity_amount<T1>(v1);
        assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_reserved_amount<T1>(v1) == 0, 19);
        if (v2 > 0) {
            let v3 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v1), vault_rr_config<T0, T1>(arg1), arg2, arg3, arg4, arg5);
            let v4 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v3, v2);
            let v5 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(1);
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::le(&v4, &v5), 18);
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::withdraw_all<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_liquidity<T1>(v1)), arg6), 0x2::tx_context::sender(arg6));
        };
        let v6 = VaultEmptied<T1>{withdrawn_amount: v2};
        0x2::event::emit<VaultEmptied<T1>>(v6);
    }

    public entry fun admin_remove_symbol_from_bag<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 137438953472 == 0, 1);
        let v0 = SymbolName<T1, T2>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::use_price_config(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::destroy_symbol(0x2::bag::remove<SymbolName<T1, T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v0)));
        let v1 = SymbolRemoved<T1, T2>{dummy_field: false};
        0x2::event::emit<SymbolRemoved<T1, T2>>(v1);
    }

    public entry fun admin_remove_vault_from_bag<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 274877906944 == 0, 1);
        let v0 = VaultName<T1>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::use_price_config(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::destroy_vault<T1>(0x2::bag::remove<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0)));
        let v1 = VaultRemoved<T1>{dummy_field: false};
        0x2::event::emit<VaultRemoved<T1>>(v1);
    }

    public entry fun admin_set_loss_protection_vault_enabled<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool) {
        assert!(arg1.fun_mask & 75557863725914323419136 == 0, 1);
        let v0 = LossProtectionVaultName<T1>{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists_<LossProtectionVaultName<T1>>(&arg1.id, v0), 31);
        0x2::dynamic_object_field::borrow_mut<LossProtectionVaultName<T1>, LossProtectionVaultConfig<T1>>(&mut arg1.id, v0).enabled = arg2;
        let v1 = LossProtectionVaultEnabledUpdated<T1>{enabled: arg2};
        0x2::event::emit<LossProtectionVaultEnabledUpdated<T1>>(v1);
    }

    public entry fun admin_update_loss_protection_vault_config<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u128, arg3: u128) {
        assert!(arg1.fun_mask & 37778931862957161709568 == 0, 1);
        let v0 = LossProtectionVaultName<T1>{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists_<LossProtectionVaultName<T1>>(&arg1.id, v0), 31);
        let v1 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg2);
        let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg3);
        let v3 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero();
        let v4 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::ge(&v1, &v3)) {
            let v5 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::one();
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::le(&v1, &v5)
        } else {
            false
        };
        assert!(v4, 34);
        let v6 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero();
        let v7 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::ge(&v2, &v6)) {
            let v8 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::one();
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::le(&v2, &v8)
        } else {
            false
        };
        assert!(v7, 34);
        let v9 = 0x2::dynamic_object_field::borrow_mut<LossProtectionVaultName<T1>, LossProtectionVaultConfig<T1>>(&mut arg1.id, v0);
        v9.liquidation_percentage = v1;
        v9.loss_percentage = v2;
        let v10 = LossProtectionVaultConfigUpdated<T1>{
            liquidation_percentage : v1,
            loss_percentage        : v2,
        };
        0x2::event::emit<LossProtectionVaultConfigUpdated<T1>>(v10);
    }

    public entry fun admin_withdraw_from_loss_protection_vault<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 18889465931478580854784 == 0, 1);
        assert!(0x2::dynamic_object_field::exists_<u64>(&arg1.id, 10001), 48);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&arg1.id, 10001));
        assert!(arg2 > 0, 36);
        let v1 = LossProtectionVaultName<T1>{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists_<LossProtectionVaultName<T1>>(&arg1.id, v1), 31);
        let v2 = 0x2::dynamic_object_field::borrow_mut<LossProtectionVaultName<T1>, LossProtectionVaultConfig<T1>>(&mut arg1.id, v1);
        assert!(arg2 <= 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::loss_protection_vault_value<T1>(&v2.vault), 33);
        0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::withdraw_from_loss_protection_vault<T1>(&mut v2.vault, arg2), arg3), v0);
        let v3 = LossProtectionVaultWithdrawn<T1>{
            withdrawer      : v0,
            withdraw_amount : arg2,
            after_balance   : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::loss_protection_vault_value<T1>(&v2.vault),
        };
        0x2::event::emit<LossProtectionVaultWithdrawn<T1>>(v3);
    }

    fun apply_price_impact(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg1: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, arg2: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg3: bool, arg4: bool) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice {
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::apply_price_impact(arg0, arg1, arg2, arg3, arg4)
    }

    fun apply_symbol_status<T0, T1, T2>(arg0: &mut Market<T0>, arg1: bool, arg2: bool, arg3: bool) {
        let v0 = SymbolName<T1, T2>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::set_symbol_status(0x2::bag::borrow_mut<SymbolName<T1, T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg0.symbols, v0), arg1, arg2, arg3);
        let v1 = SymbolStatusUpdated<T1, T2>{
            open_enabled      : arg1,
            decrease_enabled  : arg2,
            liquidate_enabled : arg3,
        };
        0x2::event::emit<SymbolStatusUpdated<T1, T2>>(v1);
    }

    fun apply_vault_status<T0, T1>(arg0: &mut Market<T0>, arg1: bool) {
        let v0 = VaultName<T1>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::set_vault_status<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg0.vaults, v0), arg1);
        let v1 = VaultStatusUpdated<T1>{enabled: arg1};
        0x2::event::emit<VaultStatusUpdated<T1>>(v1);
    }

    fun assert_fresh_price<T0: copy + drop + store>(arg0: &mut 0x2::object::UID, arg1: T0, arg2: u64, arg3: u64) {
        if (0x2::dynamic_field::exists_<T0>(arg0, arg1)) {
            let v0 = 0x2::dynamic_field::borrow_mut<T0, u64>(arg0, arg1);
            assert!(arg2 >= *v0, arg3);
            *v0 = arg2;
        } else {
            0x2::dynamic_field::add<T0, u64>(arg0, arg1, arg2);
        };
    }

    fun assert_keeper<T0>(arg0: &Market<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = KeepersKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<KeepersKey>(&arg0.id, v0)) {
            let v1 = 0x2::tx_context::sender(arg1);
            assert!(0x2::vec_set::contains<address>(0x2::dynamic_field::borrow<KeepersKey, 0x2::vec_set::VecSet<address>>(&arg0.id, v0), &v1), 44);
        };
    }

    fun assert_pause_authority<T0>(arg0: &Market<T0>, arg1: &0x2::tx_context::TxContext) {
        let v0 = PauseAuthorityKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists_<PauseAuthorityKey>(&arg0.id, v0), 42);
        assert!(0x2::tx_context::sender(arg1) == *0x2::dynamic_field::borrow<PauseAuthorityKey, address>(&arg0.id, v0), 43);
    }

    fun assert_valuation_update<T0>(arg0: &mut Market<T0>, arg1: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update) {
        let v0 = ValuationUpdateKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<ValuationUpdateKey>(&arg0.id, v0)) {
            assert!(*0x2::dynamic_field::borrow<ValuationUpdateKey, u64>(&arg0.id, v0) == 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::timestamp(arg1), 49);
        } else {
            0x2::dynamic_field::add<ValuationUpdateKey, u64>(&mut arg0.id, v0, 0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::timestamp(arg1));
        };
    }

    fun begin_valuation<T0>(arg0: &mut Market<T0>) {
        if (arg0.vaults_locked || arg0.symbols_locked) {
            return
        };
        let v0 = ValuationUpdateKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<ValuationUpdateKey>(&arg0.id, v0)) {
            0x2::dynamic_field::remove<ValuationUpdateKey, u64>(&mut arg0.id, v0);
        };
    }

    fun both_sides_oi<T0, T1>(arg0: &Market<T0>) : (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal) {
        let v0 = SymbolName<T1, LONG>{dummy_field: false};
        let v1 = if (0x2::bag::contains<SymbolName<T1, LONG>>(&arg0.symbols, v0)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_opening_size(0x2::bag::borrow<SymbolName<T1, LONG>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&arg0.symbols, v0))
        } else {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        let v2 = SymbolName<T1, SHORT>{dummy_field: false};
        let v3 = if (0x2::bag::contains<SymbolName<T1, SHORT>>(&arg0.symbols, v2)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_opening_size(0x2::bag::borrow<SymbolName<T1, SHORT>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&arg0.symbols, v2))
        } else {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        (v1, v3)
    }

    entry fun bump_market_version<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::dynamic_object_field::exists_<u64>(&arg1.id, 10002)) {
            let v0 = 0x2::dynamic_object_field::borrow_mut<u64, MarketVersion>(&mut arg1.id, 10002);
            let v1 = v0.version;
            let v2 = v1 + 1;
            assert!(v2 <= 51, 28);
            v0.version = v2;
            let v3 = MarketVersionUpdated<T0>{
                old_version : v1,
                new_version : v2,
            };
            0x2::event::emit<MarketVersionUpdated<T0>>(v3);
        } else {
            let v4 = MarketVersion{
                id      : 0x2::object::new(arg2),
                version : 51,
            };
            0x2::dynamic_object_field::add<u64, MarketVersion>(&mut arg1.id, 10002, v4);
            let v5 = MarketVersionUpdated<T0>{
                old_version : 0,
                new_version : 51,
            };
            0x2::event::emit<MarketVersionUpdated<T0>>(v5);
        };
    }

    fun card_rebate_rate(arg0: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate {
        let v0 = tier_start_rebate(0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::get_tier(arg0));
        let v1 = (0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::get_level(arg0) as u64);
        let v2 = 25;
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::to_rate(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(v0), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64((tier_max_rebate(0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::get_tier(arg0)) - v0) * 0x2::math::min(v1 * v1, v2 * v2)), v2 * v2)), 100))
    }

    fun check_fee_rate(arg0: u256) {
        assert!(arg0 >= 10000000000000000 && arg0 <= 1000000000000000000, 22);
    }

    fun check_lp_action<T0>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: &0x2::tx_context::TxContext, arg3: u8) {
        assert!(0x2::object::id<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel>(arg1) == arg0.rebase_fee_model, 12);
        check_version<T0>(arg0);
        let v0 = *0x2::tx_context::digest(arg2);
        let v1 = LpActionKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<LpActionKey>(&arg0.id, v1)) {
            let v2 = 0x2::dynamic_field::borrow_mut<LpActionKey, LpAction>(&mut arg0.id, v1);
            if (v2.digest == v0) {
                assert!(v2.kind == arg3, 47);
            } else {
                v2.digest = v0;
                v2.kind = arg3;
            };
        } else {
            let v3 = LpAction{
                digest : v0,
                kind   : arg3,
            };
            0x2::dynamic_field::add<LpActionKey, LpAction>(&mut arg0.id, v1, v3);
        };
    }

    public fun check_version<T0>(arg0: &Market<T0>) {
        assert!(get_market_version<T0>(arg0) <= 51, 29);
    }

    public entry fun clear_closed_position<T0, T1, T2, T3>(arg0: &mut Market<T0>, arg1: PositionCap<T1, T2, T3>, arg2: &0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 128 == 0, 1);
        let PositionCap { id: v0 } = arg1;
        let v1 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&v0),
            owner : 0x2::tx_context::sender(arg2),
        };
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::destroy_position<T1>(0x2::bag::remove<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg0.positions, v1));
        0x2::object::delete(v0);
    }

    public entry fun clear_decrease_market_order<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun clear_decrease_position_order<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun clear_decrease_position_order_unified<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 72057594037927936 == 0, 1);
        check_version<T0>(arg0);
        let v0 = 0x2::tx_context::sender(arg2);
        let OrderCap {
            id          : v1,
            position_id : v2,
        } = arg1;
        let v3 = v1;
        let v4 = OrderName<T1, T2, T3, T4>{
            id          : 0x2::object::uid_to_inner(&v3),
            owner       : v0,
            position_id : v2,
        };
        let v5 = if (0x2::bag::contains_with_type<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreasePositionOrderV2<T4>>(&arg0.orders, v4)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::destroy_decrease_position_order_v2<T4>(0x2::bag::remove<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreasePositionOrderV2<T4>>(&mut arg0.orders, v4))
        } else if (0x2::bag::contains_with_type<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreaseMarketOrder<T4>>(&arg0.orders, v4)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::destroy_decrease_market_order<T4>(0x2::bag::remove<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreaseMarketOrder<T4>>(&mut arg0.orders, v4))
        } else {
            0x2::balance::zero<T4>()
        };
        0x2::object::delete(v3);
        let v6 = OrderCleared<OrderName<T1, T2, T3, T4>>{order_name: v4};
        0x2::event::emit<OrderCleared<OrderName<T1, T2, T3, T4>>>(v6);
        pay_from_balance<T4>(v5, v0, arg2);
    }

    public entry fun clear_decrease_position_order_v1_1<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun clear_decrease_position_order_v2<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    entry fun clear_keepers<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) {
        let v0 = KeepersKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<KeepersKey>(&arg1.id, v0)) {
            0x2::dynamic_field::remove<KeepersKey, 0x2::vec_set::VecSet<address>>(&mut arg1.id, v0);
        };
    }

    public entry fun clear_open_market_order<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun clear_open_position_order<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun clear_open_position_order_unified<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 36028797018963968 == 0, 1);
        check_version<T0>(arg0);
        let v0 = 0x2::tx_context::sender(arg2);
        let OrderCap {
            id          : v1,
            position_id : v2,
        } = arg1;
        let v3 = v1;
        let v4 = OrderName<T1, T2, T3, T4>{
            id          : 0x2::object::uid_to_inner(&v3),
            owner       : v0,
            position_id : v2,
        };
        let (v5, v6) = if (0x2::bag::contains_with_type<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenPositionOrderV2<T1, T4>>(&arg0.orders, v4)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::destroy_open_position_order_v2<T1, T4>(0x2::bag::remove<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenPositionOrderV2<T1, T4>>(&mut arg0.orders, v4))
        } else if (0x2::bag::contains_with_type<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenMarketOrder<T1, T4>>(&arg0.orders, v4)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::destroy_open_market_order<T1, T4>(0x2::bag::remove<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenMarketOrder<T1, T4>>(&mut arg0.orders, v4))
        } else {
            (0x2::balance::zero<T1>(), 0x2::balance::zero<T4>())
        };
        0x2::object::delete(v3);
        let v7 = OrderCleared<OrderName<T1, T2, T3, T4>>{order_name: v4};
        0x2::event::emit<OrderCleared<OrderName<T1, T2, T3, T4>>>(v7);
        pay_from_balance<T1>(v5, v0, arg2);
        pay_from_balance<T4>(v6, v0, arg2);
    }

    public entry fun clear_open_position_order_v1_1<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun clear_open_position_order_v2<T0, T1, T2, T3, T4>(arg0: &mut Market<T0>, arg1: OrderCap<T1, T2, T3, T4>, arg2: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    fun collateral_price_with_ts<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg1: 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>, arg2: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg3: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock) : (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice, u64) {
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::max_interval_of(arg0) * 1000;
        if (0x1::option::is_some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(&arg1)) {
            let v3 = *0x1::option::borrow<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(&arg1);
            let v4 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::VaultRr<T0>>(arg2, arg3, arg4, arg5, v0);
            let v5 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<0x2::sui::SUI>(arg2, arg3, arg4, arg5, v0);
            let v6 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::normalized_price_timestamp(&v4);
            let v7 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::normalized_price_timestamp(&v5);
            let v8 = if (v6 < v7) {
                v6
            } else {
                v7
            };
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::parse_rr_from_normalized_prices(arg0, &v4, &v3, &v5), v8)
        } else {
            let v9 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<T0>(arg2, arg3, arg4, arg5, v0);
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::from_normalized_price(arg0, &v9), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::normalized_price_timestamp(&v9))
        }
    }

    public(friend) fun create_market<T0>(arg0: 0x2::balance::Supply<T0>, arg1: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = Market<T0>{
            id               : 0x2::object::new(arg2),
            fun_mask         : 0,
            vaults_locked    : false,
            symbols_locked   : false,
            rebate_rate      : arg1,
            rebase_fee_model : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::create_rebase_fee_model(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_permyriad(1), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(10000000000000000), arg2),
            referrals        : 0x2::table::new<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>(arg2),
            vaults           : 0x2::bag::new(arg2),
            symbols          : 0x2::bag::new(arg2),
            positions        : 0x2::bag::new(arg2),
            orders           : 0x2::bag::new(arg2),
            lp_supply        : arg0,
        };
        let v1 = MarketCreated{
            referrals_parent : 0x2::object::id<0x2::table::Table<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>>(&v0.referrals),
            vaults_parent    : 0x2::object::id<0x2::bag::Bag>(&v0.vaults),
            symbols_parent   : 0x2::object::id<0x2::bag::Bag>(&v0.symbols),
            positions_parent : 0x2::object::id<0x2::bag::Bag>(&v0.positions),
            orders_parent    : 0x2::object::id<0x2::bag::Bag>(&v0.orders),
        };
        0x2::event::emit<MarketCreated>(v1);
        0x2::transfer::share_object<Market<T0>>(v0);
    }

    entry fun create_symbol_funding<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: u256, arg4: u128, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let (v0, v1) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::create_funding_state<T1>(arg5, arg2, arg3, arg4, arg6);
        0x2::dynamic_object_field::add<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingStateKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingState>(&mut arg1.id, v1, v0);
    }

    public fun create_symbols_valuation<T0>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>) : SymbolsValuation {
        assert!(arg1.fun_mask & 65536 == 0, 1);
        assert!(!arg1.symbols_locked, 2);
        begin_valuation<T0>(arg1);
        arg1.symbols_locked = true;
        SymbolsValuation{
            timestamp        : 0x2::clock::timestamp_ms(arg0) / 1000,
            num              : 0x2::bag::length(&arg1.symbols),
            lp_supply_amount : lp_supply_amount<T0>(arg1),
            handled          : 0x2::vec_set::empty<0x1::type_name::TypeName>(),
            value            : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::zero(),
        }
    }

    public fun create_vaults_valuation<T0>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>) : VaultsValuation {
        assert!(arg1.fun_mask & 32768 == 0, 1);
        assert!(!arg1.vaults_locked, 2);
        begin_valuation<T0>(arg1);
        arg1.vaults_locked = true;
        VaultsValuation{
            timestamp    : 0x2::clock::timestamp_ms(arg0) / 1000,
            num          : 0x2::bag::length(&arg1.vaults),
            handled      : 0x2::vec_map::empty<0x1::type_name::TypeName, VaultInfo>(),
            total_weight : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(),
            value        : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(),
        }
    }

    public entry fun decrease_position<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &mut PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    fun decrease_position_common<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg6: 0x2::coin::Coin<T4>, arg7: u8, arg8: bool, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>, arg14: 0x1::option::Option<0x2::object::ID>, arg15: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 39614081257132168796771975168 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        assert!(arg9 > 0, 25);
        assert!(0x2::coin::value<T4>(&arg6) > 0, 26);
        assert!(0x1::type_name::get<T1>() == 0x1::type_name::get<T4>(), 27);
        check_version<T0>(arg1);
        let v0 = 0x2::tx_context::sender(arg15);
        let v1 = parse_direction<T3>();
        let (v2, v3) = both_sides_oi<T0, T2>(arg1);
        let v4 = SymbolName<T2, T3>{dummy_field: false};
        let v5 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v4);
        let v6 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&arg2.id),
            owner : v0,
        };
        let v7 = index_price_pyth<T2>(&arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v5), arg5, arg3, arg4, arg0, v1);
        let v8 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg11);
        let (_, v10) = referral_data(&arg1.referrals, &arg1.id, arg1.rebate_rate, v0);
        let v11 = if (v1) {
            let v12 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v7);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::lt(&v12, &v8)
        } else {
            let v13 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v7);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::gt(&v13, &v8)
        };
        if (v11 || !arg8) {
            assert!(arg7 < 2, 5);
            let v14 = VaultName<T1>{dummy_field: false};
            let v15 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v14)), vault_rr_config<T0, T1>(arg1), arg3, arg5, arg4, arg0);
            let v16 = 0x2::coin::into_balance<T4>(arg6);
            let v17 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v15, 0x2::balance::value<T4>(&v16));
            0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v6);
            let v18 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(order_min_fee<T0>(arg1)), 1000000000);
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::ge(&v17, &v18), 16);
            let v19 = 0x2::object::new(arg15);
            let v20 = OrderName<T1, T2, T3, T4>{
                id          : 0x2::object::uid_to_inner(&v19),
                owner       : v0,
                position_id : 0x1::option::some<0x2::object::ID>(v6.id),
            };
            let (v21, v22) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::new_decrease_position_order_v2<T4>(0x2::clock::timestamp_ms(arg0) / 1000, arg8, arg9, v8, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg10), v16, arg14, arg13, v10);
            0x2::bag::add<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreasePositionOrderV2<T4>>(&mut arg1.orders, v20, v21);
            let v23 = OrderCap<T1, T2, T3, T4>{
                id          : v19,
                position_id : v20.position_id,
            };
            0x2::transfer::transfer<OrderCap<T1, T2, T3, T4>>(v23, v0);
            let v24 = OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateDecreasePositionOrderV2Event>{
                order_name : v20,
                event      : v22,
            };
            0x2::event::emit<OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateDecreasePositionOrderV2Event>>(v24);
        } else {
            assert!(arg7 > 0, 6);
            let v25 = VaultName<T1>{dummy_field: false};
            let v26 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v25)), vault_rr_config<T0, T1>(arg1), arg3, arg5, arg4, arg0);
            let v27 = 0x2::coin::into_balance<T4>(arg6);
            let v28 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v26, 0x2::balance::value<T4>(&v27));
            0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v6);
            let v29 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(order_min_fee<T0>(arg1)), 1000000000);
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::ge(&v28, &v29), 16);
            let v30 = execution_price<T2>(&arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v5), &v7, v2, v3, arg9, !v1, v1, false);
            let v31 = 0x2::object::new(arg15);
            let v32 = OrderName<T1, T2, T3, T4>{
                id          : 0x2::object::uid_to_inner(&v31),
                owner       : v0,
                position_id : 0x1::option::some<0x2::object::ID>(v6.id),
            };
            let (v33, v34) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::new_decrease_market_order<T4>(0x2::clock::timestamp_ms(arg0) / 1000, arg8, arg9, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v30), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg12), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg10), v27, arg14, arg13, v10);
            0x2::bag::add<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreaseMarketOrder<T4>>(&mut arg1.orders, v32, v33);
            let v35 = OrderCap<T1, T2, T3, T4>{
                id          : v31,
                position_id : v32.position_id,
            };
            0x2::transfer::transfer<OrderCap<T1, T2, T3, T4>>(v35, v0);
            let v36 = OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateDecreaseMarketOrderEvent>{
                order_name : v32,
                event      : v34,
            };
            0x2::event::emit<OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateDecreaseMarketOrderEvent>>(v36);
        };
    }

    public entry fun decrease_position_v1_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &mut PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_v1_2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &mut PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: bool, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_v1_3<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &mut PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: bool, arg14: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg15: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_v2_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_v3<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: 0x2::coin::Coin<T4>, arg6: u8, arg7: bool, arg8: u64, arg9: u256, arg10: u256, arg11: u256, arg12: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun decrease_position_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg6: 0x2::coin::Coin<T4>, arg7: u8, arg8: bool, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 79228162514264337593543950336 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        decrease_position_common<T0, T1, T2, T3, T4>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, 0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(), 0x1::option::none<0x2::object::ID>(), arg13);
    }

    public entry fun decrease_position_with_scard<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_with_scard_v1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: bool, arg10: u64, arg11: u256, arg12: u256, arg13: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun decrease_position_with_scard_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: 0x2::coin::Coin<T4>, arg6: u8, arg7: bool, arg8: u64, arg9: u256, arg10: u256, arg11: u256, arg12: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun decrease_position_with_scard_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg6: 0x2::coin::Coin<T4>, arg7: u8, arg8: bool, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg14: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 158456325028528675187087900672 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        assert!(arg9 > 0, 25);
        assert!(0x2::coin::value<T4>(&arg6) > 0, 26);
        decrease_position_common<T0, T1, T2, T3, T4>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, 0x1::option::some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(card_rebate_rate(arg13)), 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard>(arg13)), arg14);
    }

    public entry fun decrease_reserved_from_position<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 8 == 0, 1);
        check_version<T0>(arg1);
        let v0 = VaultName<T1>{dummy_field: false};
        let v1 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&arg2.id),
            owner : 0x2::tx_context::sender(arg5),
        };
        let v2 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreaseReservedFromPositionEvent>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v1),
            event         : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::decrease_reserved_from_position<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0), 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v1), arg3, arg4, 0x2::clock::timestamp_ms(arg0) / 1000),
        };
        0x2::event::emit<PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreaseReservedFromPositionEvent>>(v2);
    }

    public fun deposit<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: SymbolsValuation, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 4096 == 0, 1);
        let v0 = 0x2::tx_context::sender(arg6);
        let v1 = deposit_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        pay_from_balance<T0>(0x2::coin::into_balance<T0>(v1), v0, arg6);
    }

    fun deposit_inner<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: SymbolsValuation, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        check_lp_action<T0>(arg0, arg1, arg6, 1);
        extend_lp_redemption_cooldown<T0>(arg0, arg4.timestamp);
        let v0 = 0x2::balance::supply_value<T0>(&arg0.lp_supply);
        let (v1, v2, v3, v4) = end_market_valuation<T0>(arg0, arg4, arg5);
        let v5 = v1;
        let v6 = 0x1::type_name::get<VaultName<T1>>();
        let (_, v8) = 0x2::vec_map::remove<0x1::type_name::TypeName, VaultInfo>(&mut v5, &v6);
        let VaultInfo {
            price : v9,
            value : v10,
        } = v8;
        let v11 = v9;
        let v12 = VaultName<T1>{dummy_field: false};
        let (v13, v14) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::deposit<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg0.vaults, v12), arg1, &v11, 0x2::coin::into_balance<T1>(arg2), arg3, v0, v4, v10, v3, v2, vault_amount_config<T0, T1>(arg0));
        let v15 = Deposited<T1>{
            minter         : 0x2::tx_context::sender(arg6),
            price          : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v11),
            deposit_amount : 0x2::coin::value<T1>(&arg2),
            mint_amount    : v13,
            fee_value      : v14,
        };
        0x2::event::emit<Deposited<T1>>(v15);
        0x2::coin::from_balance<T0>(0x2::balance::increase_supply<T0>(&mut arg0.lp_supply, v13), arg6)
    }

    public fun deposit_ptb<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: SymbolsValuation, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert!(arg0.fun_mask & 562949953421312 == 0, 1);
        deposit_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
    }

    fun ema_vol_fee_from_divergence<T0>(arg0: &Market<T0>, arg1: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg2: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg3: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal {
        let v0 = EmaVolatilityFeeConfigKey{dummy_field: false};
        if (!0x2::dynamic_object_field::exists_<EmaVolatilityFeeConfigKey>(&arg0.id, v0)) {
            return 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        let v1 = 0x2::dynamic_object_field::borrow<EmaVolatilityFeeConfigKey, EmaVolatilityFeeConfig>(&arg0.id, v0);
        if (!v1.enabled) {
            return 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        let v2 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::gt(&arg1, &arg2)) {
            arg1
        } else {
            arg2
        };
        let v3 = v2;
        if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::is_zero(&v3)) {
            return 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        let v4 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::to_rate(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::mul_with_rate(v1.multiplier, v3));
        let v5 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::gt(&v4, &v1.max_fee_rate)) {
            v1.max_fee_rate
        } else {
            v4
        };
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::mul_with_rate(arg3, v5)
    }

    fun ema_vol_fee_value<T0>(arg0: &Market<T0>, arg1: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg2: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg3: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg4: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg5: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal {
        let v0 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::gt(&arg1, &arg2)) {
            arg1
        } else {
            arg2
        };
        let v1 = v0;
        let v2 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::gt(&arg3, &arg4)) {
            arg3
        } else {
            arg4
        };
        let v3 = v2;
        let v4 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::gt(&v1, &v3)) {
            v1
        } else {
            v3
        };
        ema_vol_fee_from_divergence<T0>(arg0, v4, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero(), arg5)
    }

    fun end_market_valuation<T0>(arg0: &mut Market<T0>, arg1: VaultsValuation, arg2: SymbolsValuation) : (0x2::vec_map::VecMap<0x1::type_name::TypeName, VaultInfo>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal) {
        let (v0, v1, v2) = end_vaults_valuation<T0>(arg0, arg1);
        let v3 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::add_with_decimal(end_symbols_valuation<T0>(arg0, arg2), v2);
        assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::is_positive(&v3), 11);
        (v0, v1, v2, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::value(&v3))
    }

    fun end_symbols_valuation<T0>(arg0: &mut Market<T0>, arg1: SymbolsValuation) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::SDecimal {
        let SymbolsValuation {
            timestamp        : _,
            num              : v1,
            lp_supply_amount : _,
            handled          : v3,
            value            : v4,
        } = arg1;
        let v5 = v3;
        assert!(0x2::vec_set::size<0x1::type_name::TypeName>(&v5) == v1, 10);
        arg0.symbols_locked = false;
        v4
    }

    fun end_vaults_valuation<T0>(arg0: &mut Market<T0>, arg1: VaultsValuation) : (0x2::vec_map::VecMap<0x1::type_name::TypeName, VaultInfo>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal) {
        let VaultsValuation {
            timestamp    : _,
            num          : v1,
            handled      : v2,
            total_weight : v3,
            value        : v4,
        } = arg1;
        let v5 = v2;
        assert!(0x2::vec_map::size<0x1::type_name::TypeName, VaultInfo>(&v5) == v1, 9);
        arg0.vaults_locked = false;
        (v5, v3, v4)
    }

    public entry fun execute_decrease_market_order<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_decrease_market_order_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: address, arg9: address, arg10: address, arg11: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun execute_decrease_market_order_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: address, arg8: address, arg9: address, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 154742504910672534362390528 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        assert_keeper<T0>(arg1, arg10);
        let v0 = vault_rr_config<T0, T1>(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) / 1000;
        let v2 = update_oi_funding<T0, T2>(arg1, v1);
        let v3 = 0x2::tx_context::sender(arg10);
        let v4 = parse_direction<T3>();
        let (v5, v6) = both_sides_oi<T0, T2>(arg1);
        let v7 = PositionName<T1, T2, T3>{
            id    : 0x2::object::id_from_address(arg9),
            owner : arg7,
        };
        let v8 = OrderName<T1, T2, T3, T4>{
            id          : 0x2::object::id_from_address(arg8),
            owner       : arg7,
            position_id : 0x1::option::some<0x2::object::ID>(v7.id),
        };
        let v9 = 0x2::bag::borrow_mut<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreaseMarketOrder<T4>>(&mut arg1.orders, v8);
        let v10 = VaultName<T1>{dummy_field: false};
        let v11 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v10);
        let v12 = SymbolName<T2, T3>{dummy_field: false};
        let v13 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v12);
        let v14 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v11), v0, arg4, arg6, arg5, arg0);
        let v15 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v13);
        let v16 = index_price_pyth<T2>(&arg1.id, v15, arg6, arg4, arg5, arg0, v4);
        let v17 = execution_price<T2>(&arg1.id, v15, &v16, v5, v6, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_decrease_amount_market_order<T4>(0x2::bag::borrow<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreaseMarketOrder<T4>>(&arg1.orders, v8)), !v4, v4, false);
        let v18 = 0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&arg1.id, 10001);
        let v19 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_rate(v18);
        let v20 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v18);
        let (v21, v22) = referral_data(&arg1.referrals, &arg1.id, arg1.rebate_rate, arg7);
        let v23 = loss_pct_on_decrease<T1>(&arg1.id);
        let (v24, v25) = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::is_zero(&v23)) {
            let v26 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_loss_protection_vault<T1>();
            let (v27, v28) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::execute_decrease_market_order<T1, T4>(v9, v11, v13, v19, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v7), arg2, arg3, &v14, &v17, v21, v4, lp_supply_amount<T0>(arg1), v1, v2, &mut v26, v23);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::destroy_empty_loss_protection_vault<T1>(v26);
            (v27, v28)
        } else {
            let v29 = &mut arg1.id;
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::execute_decrease_market_order<T1, T4>(v9, v11, v13, v19, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v7), arg2, arg3, &v14, &v17, v21, v4, lp_supply_amount<T0>(arg1), v1, v2, loss_vault_mut<T1>(v29), v23)
        };
        let (v30, v31, v32, v33, v34) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::unwrap_decrease_position_result_v2<T1>(v24);
        let v35 = v33;
        pay_from_balance<T1>(v30, arg7, arg10);
        pay_from_balance<T1>(v31, v22, arg10);
        pay_from_balance<T1>(v32, v20, arg10);
        if (0x2::balance::value<T1>(&v35) > 0) {
            if (0x1::option::is_some<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_decrease_market_order<T4>(v9))) {
                let v36 = *0x1::option::borrow<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_decrease_market_order<T4>(v9));
                pay_from_balance<T1>(v35, 0x2::object::id_to_address(&v36), arg10);
            } else {
                pay_from_balance<T1>(v35, v20, arg10);
            };
        } else {
            pay_from_balance<T1>(v35, v20, arg10);
        };
        let v37 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v7),
            event         : v34,
        };
        let v38 = OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>>{
            executor   : v3,
            order_name : v8,
            claim      : v37,
        };
        0x2::event::emit<OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>>>(v38);
        pay_from_balance<T4>(v25, v3, arg10);
    }

    public entry fun execute_decrease_position_order<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_decrease_position_order_v1_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_decrease_position_order_v1_2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg7: address, arg8: address, arg9: address, arg10: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_decrease_position_order_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_decrease_position_order_v2_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_decrease_position_order_v3<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: address, arg9: address, arg10: address, arg11: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun execute_decrease_position_order_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: address, arg8: address, arg9: address, arg10: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 309485009821345068724781056 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        assert_keeper<T0>(arg1, arg10);
        let v0 = vault_rr_config<T0, T1>(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) / 1000;
        let v2 = update_oi_funding<T0, T2>(arg1, v1);
        let v3 = 0x2::tx_context::sender(arg10);
        let v4 = parse_direction<T3>();
        let (v5, v6) = both_sides_oi<T0, T2>(arg1);
        let v7 = PositionName<T1, T2, T3>{
            id    : 0x2::object::id_from_address(arg9),
            owner : arg7,
        };
        let v8 = OrderName<T1, T2, T3, T4>{
            id          : 0x2::object::id_from_address(arg8),
            owner       : arg7,
            position_id : 0x1::option::some<0x2::object::ID>(v7.id),
        };
        let v9 = 0x2::bag::borrow_mut<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreasePositionOrderV2<T4>>(&mut arg1.orders, v8);
        let v10 = VaultName<T1>{dummy_field: false};
        let v11 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v10);
        let v12 = SymbolName<T2, T3>{dummy_field: false};
        let v13 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v12);
        let v14 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v11), v0, arg4, arg6, arg5, arg0);
        let v15 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v13);
        let v16 = index_price_pyth<T2>(&arg1.id, v15, arg6, arg4, arg5, arg0, v4);
        let v17 = execution_price<T2>(&arg1.id, v15, &v16, v5, v6, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_decrease_amount<T4>(0x2::bag::borrow<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::DecreasePositionOrderV2<T4>>(&arg1.orders, v8)), !v4, v4, false);
        let v18 = 0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&arg1.id, 10001);
        let v19 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_rate(v18);
        let v20 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v18);
        let (v21, v22) = referral_data(&arg1.referrals, &arg1.id, arg1.rebate_rate, arg7);
        let v23 = loss_pct_on_decrease<T1>(&arg1.id);
        let (v24, v25) = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::is_zero(&v23)) {
            let v26 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_loss_protection_vault<T1>();
            let (v27, v28) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::execute_decrease_position_order_v2_2<T1, T4>(v9, v11, v13, v19, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v7), arg2, arg3, &v14, &v16, &v17, v21, v4, lp_supply_amount<T0>(arg1), v1, v2, &mut v26, v23);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::destroy_empty_loss_protection_vault<T1>(v26);
            (v27, v28)
        } else {
            let v29 = &mut arg1.id;
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::execute_decrease_position_order_v2_2<T1, T4>(v9, v11, v13, v19, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v7), arg2, arg3, &v14, &v16, &v17, v21, v4, lp_supply_amount<T0>(arg1), v1, v2, loss_vault_mut<T1>(v29), v23)
        };
        let (v30, v31, v32, v33, v34) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::unwrap_decrease_position_result_v2<T1>(v24);
        let v35 = v33;
        pay_from_balance<T1>(v30, arg7, arg10);
        pay_from_balance<T1>(v31, v22, arg10);
        pay_from_balance<T1>(v32, v20, arg10);
        if (0x2::balance::value<T1>(&v35) > 0) {
            if (0x1::option::is_some<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_decrease_order_v2<T4>(v9))) {
                let v36 = *0x1::option::borrow<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_decrease_order_v2<T4>(v9));
                pay_from_balance<T1>(v35, 0x2::object::id_to_address(&v36), arg10);
            } else {
                pay_from_balance<T1>(v35, v20, arg10);
            };
        } else {
            pay_from_balance<T1>(v35, v20, arg10);
        };
        let v37 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v7),
            event         : v34,
        };
        let v38 = OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>>{
            executor   : v3,
            order_name : v8,
            claim      : v37,
        };
        0x2::event::emit<OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::DecreasePositionSuccessEventV2>>>(v38);
        pay_from_balance<T4>(v25, v3, arg10);
    }

    public entry fun execute_open_market_order<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_open_market_order_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: address, arg9: address, arg10: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun execute_open_market_order_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 77371252455336267181195264 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        assert_keeper<T0>(arg1, arg9);
        let v0 = vault_rr_config<T0, T1>(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) / 1000;
        let v2 = update_oi_funding<T0, T2>(arg1, v1);
        let v3 = 0x2::tx_context::sender(arg9);
        let v4 = parse_direction<T3>();
        let (v5, v6) = both_sides_oi<T0, T2>(arg1);
        let v7 = OrderName<T1, T2, T3, T4>{
            id          : 0x2::object::id_from_address(arg8),
            owner       : arg7,
            position_id : 0x1::option::none<0x2::object::ID>(),
        };
        let v8 = 0x2::bag::borrow_mut<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenMarketOrder<T1, T4>>(&mut arg1.orders, v7);
        let v9 = VaultName<T1>{dummy_field: false};
        let v10 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v9);
        let v11 = SymbolName<T2, T3>{dummy_field: false};
        let v12 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v11);
        let v13 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v10), v0, arg4, arg6, arg5, arg0);
        let v14 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v12);
        let v15 = index_price_pyth<T2>(&arg1.id, v14, arg6, arg4, arg5, arg0, !v4);
        let v16 = execution_price<T2>(&arg1.id, v14, &v15, v5, v6, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_open_amount_market_order<T1, T4>(0x2::bag::borrow<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenMarketOrder<T1, T4>>(&arg1.orders, v7)), v4, v4, true);
        let v17 = 0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&arg1.id, 10001);
        let v18 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_rate(v17);
        let v19 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v17);
        let (v20, v21) = referral_data(&arg1.referrals, &arg1.id, arg1.rebate_rate, arg7);
        let (v22, v23) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::execute_open_market_order<T1, T4>(v8, v10, v12, v18, arg2, arg3, &v13, &v16, v20, v4, lp_supply_amount<T0>(arg1), v1, v2);
        let (v24, v25, v26, v27, v28) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::unwrap_open_position_result_v2<T1>(v22);
        let v29 = v27;
        let v30 = 0x2::object::new(arg9);
        let v31 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&v30),
            owner : arg7,
        };
        0x2::bag::add<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v31, v24);
        let v32 = PositionCap<T1, T2, T3>{id: v30};
        0x2::transfer::transfer<PositionCap<T1, T2, T3>>(v32, arg7);
        pay_from_balance<T1>(v25, v21, arg9);
        pay_from_balance<T1>(v26, v19, arg9);
        if (0x2::balance::value<T1>(&v29) > 0) {
            if (0x1::option::is_some<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_open_market_order<T1, T4>(v8))) {
                let v33 = *0x1::option::borrow<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_open_market_order<T1, T4>(v8));
                pay_from_balance<T1>(v29, 0x2::object::id_to_address(&v33), arg9);
            } else {
                pay_from_balance<T1>(v29, v19, arg9);
            };
        } else {
            pay_from_balance<T1>(v29, v19, arg9);
        };
        let v34 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::OpenPositionSuccessEventV2>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v31),
            event         : v28,
        };
        let v35 = OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::OpenPositionSuccessEventV2>>{
            executor   : v3,
            order_name : v7,
            claim      : v34,
        };
        0x2::event::emit<OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::OpenPositionSuccessEventV2>>>(v35);
        pay_from_balance<T4>(v23, v3, arg9);
    }

    public entry fun execute_open_position_order<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_open_position_order_v1_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_open_position_order_v1_2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_open_position_order_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_open_position_order_v2_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun execute_open_position_order_v3<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: address, arg9: address, arg10: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun execute_open_position_order_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 38685626227668133590597632 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        assert_keeper<T0>(arg1, arg9);
        let v0 = vault_rr_config<T0, T1>(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) / 1000;
        let v2 = update_oi_funding<T0, T2>(arg1, v1);
        let v3 = 0x2::tx_context::sender(arg9);
        let v4 = parse_direction<T3>();
        let (v5, v6) = both_sides_oi<T0, T2>(arg1);
        let v7 = OrderName<T1, T2, T3, T4>{
            id          : 0x2::object::id_from_address(arg8),
            owner       : arg7,
            position_id : 0x1::option::none<0x2::object::ID>(),
        };
        let v8 = 0x2::bag::borrow_mut<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenPositionOrderV2<T1, T4>>(&mut arg1.orders, v7);
        let v9 = VaultName<T1>{dummy_field: false};
        let v10 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v9);
        let v11 = SymbolName<T2, T3>{dummy_field: false};
        let v12 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v11);
        let v13 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v10), v0, arg4, arg6, arg5, arg0);
        let v14 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v12);
        let v15 = index_price_pyth<T2>(&arg1.id, v14, arg6, arg4, arg5, arg0, !v4);
        let v16 = execution_price<T2>(&arg1.id, v14, &v15, v5, v6, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_open_amount<T1, T4>(0x2::bag::borrow<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenPositionOrderV2<T1, T4>>(&arg1.orders, v7)), v4, v4, true);
        let v17 = 0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&arg1.id, 10001);
        let v18 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_rate(v17);
        let v19 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v17);
        let (v20, v21) = referral_data(&arg1.referrals, &arg1.id, arg1.rebate_rate, arg7);
        let (v22, v23) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::execute_open_position_order_v2_2<T1, T4>(v8, v10, v12, v18, arg2, arg3, &v13, &v15, &v16, v20, v4, lp_supply_amount<T0>(arg1), v1, v2);
        let (v24, v25, v26, v27, v28) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::unwrap_open_position_result_v2<T1>(v22);
        let v29 = v27;
        let v30 = 0x2::object::new(arg9);
        let v31 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&v30),
            owner : arg7,
        };
        0x2::bag::add<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v31, v24);
        let v32 = PositionCap<T1, T2, T3>{id: v30};
        0x2::transfer::transfer<PositionCap<T1, T2, T3>>(v32, arg7);
        pay_from_balance<T1>(v25, v21, arg9);
        pay_from_balance<T1>(v26, v19, arg9);
        if (0x2::balance::value<T1>(&v29) > 0) {
            if (0x1::option::is_some<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_open_order_v2<T1, T4>(v8))) {
                let v33 = *0x1::option::borrow<0x2::object::ID>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::get_scard_id_from_open_order_v2<T1, T4>(v8));
                pay_from_balance<T1>(v29, 0x2::object::id_to_address(&v33), arg9);
            } else {
                pay_from_balance<T1>(v29, v19, arg9);
            };
        } else {
            pay_from_balance<T1>(v29, v19, arg9);
        };
        let v34 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::OpenPositionSuccessEventV2>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v31),
            event         : v28,
        };
        let v35 = OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::OpenPositionSuccessEventV2>>{
            executor   : v3,
            order_name : v7,
            claim      : v34,
        };
        0x2::event::emit<OrderExecuted<OrderName<T1, T2, T3, T4>, PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::OpenPositionSuccessEventV2>>>(v35);
        pay_from_balance<T4>(v23, v3, arg9);
    }

    fun execution_price<T0>(arg0: &0x2::object::UID, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice, arg3: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, arg4: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, arg5: u64, arg6: bool, arg7: bool, arg8: bool) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice {
        let v0 = price_impact_if_enabled<T0>(arg0);
        if (0x1::option::is_some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(&v0)) {
            apply_price_impact(arg1, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(arg2), price_impact_spread<T0>(arg0, arg2, arg3, arg4, arg5, arg6), arg7, arg8)
        } else {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::from_price(arg1, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(arg2))
        }
    }

    fun extend_lp_redemption_cooldown<T0>(arg0: &mut Market<T0>, arg1: u64) {
        let v0 = (arg1 + 1) * 1000000;
        let v1 = valuation_update_time_us<T0>(arg0);
        if (v1 >= v0) {
            return
        };
        let v2 = v0 + v0 - v1;
        let v3 = 10007;
        if (0x2::dynamic_field::exists_<u64>(&arg0.id, v3)) {
            let v4 = 0x2::dynamic_field::borrow_mut<u64, u64>(&mut arg0.id, v3);
            if (v2 > *v4) {
                *v4 = v2;
            };
        } else {
            0x2::dynamic_field::add<u64, u64>(&mut arg0.id, v3, v2);
        };
    }

    public fun get_market_version<T0>(arg0: &Market<T0>) : u64 {
        if (0x2::dynamic_object_field::exists_<u64>(&arg0.id, 10002)) {
            0x2::dynamic_object_field::borrow<u64, MarketVersion>(&arg0.id, 10002).version
        } else {
            0
        }
    }

    fun has_trading_price_config<T0>(arg0: &0x2::object::UID) : bool {
        let v0 = TradingPythProKeyV1<T0>{dummy_field: false};
        0x2::dynamic_object_field::exists_<TradingPythProKeyV1<T0>>(arg0, v0)
    }

    fun index_price_pyth<T0>(arg0: &0x2::object::UID, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg2: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock, arg6: bool) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice {
        let (v0, _) = index_price_with_np<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        v0
    }

    fun index_price_with_np<T0>(arg0: &0x2::object::UID, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg2: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock, arg6: bool) : (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice, 0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::NormalizedPrice) {
        if (has_trading_price_config<T0>(arg0)) {
            let v2 = trading_price_config<T0>(arg0);
            let v3 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<T0>(arg3, arg2, arg4, arg5, (v2.max_interval as u64) * 1000);
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::from_normalized_price_with_trading_price_config(arg1, &v3, v2.max_confidence, v2.use_confidence_adjusted_price, v2.confidence_adjust_percentage, arg6), v3)
        } else {
            let v4 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<T0>(arg3, arg2, arg4, arg5, (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::max_interval_of(arg1) as u64) * 1000);
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::from_normalized_price(arg1, &v4), v4)
        }
    }

    entry fun init_symbol_config<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = SymbolName<T1, T2>{dummy_field: false};
        if (!0x2::dynamic_object_field::exists_<SymbolName<T1, T2>>(&arg1.id, v0)) {
            let v1 = SymbolConfig{
                id                                    : 0x2::object::new(arg2),
                max_opening_size                      : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(),
                max_opening_size_enabled              : false,
                max_opening_size_per_position         : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(),
                max_opening_size_per_position_enabled : false,
                instant_exit_fee_config               : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::default_position_instant_exit_fee_config(),
            };
            0x2::dynamic_object_field::add<SymbolName<T1, T2>, SymbolConfig>(&mut arg1.id, v0, v1);
        };
    }

    public entry fun initialize_loss_protection_vault<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u128, arg3: u128, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = LossProtectionVaultName<T1>{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists_<LossProtectionVaultName<T1>>(&arg1.id, v0), 32);
        let v1 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg2);
        let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg3);
        let v3 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero();
        let v4 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::ge(&v1, &v3)) {
            let v5 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::one();
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::le(&v1, &v5)
        } else {
            false
        };
        assert!(v4, 34);
        let v6 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero();
        let v7 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::ge(&v2, &v6)) {
            let v8 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::one();
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::le(&v2, &v8)
        } else {
            false
        };
        assert!(v7, 34);
        let v9 = LossProtectionVaultConfig<T1>{
            id                     : 0x2::object::new(arg4),
            enabled                : false,
            vault                  : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_loss_protection_vault<T1>(),
            liquidation_percentage : v1,
            loss_percentage        : v2,
        };
        0x2::dynamic_object_field::add<LossProtectionVaultName<T1>, LossProtectionVaultConfig<T1>>(&mut arg1.id, v0, v9);
        let v10 = LossProtectionVaultCreated<T1>{
            liquidation_percentage : v1,
            loss_percentage        : v2,
        };
        0x2::event::emit<LossProtectionVaultCreated<T1>>(v10);
    }

    public entry fun liquidate_position<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun liquidate_position_v1_1<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: address, arg7: address, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun liquidate_position_v3_1<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg5: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: address, arg8: address, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 618970019642690137449562112 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        let v0 = vault_rr_config<T0, T1>(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) / 1000;
        let v2 = update_oi_funding<T0, T2>(arg1, v1);
        let v3 = 0x2::tx_context::sender(arg9);
        let v4 = parse_direction<T3>();
        let v5 = VaultName<T1>{dummy_field: false};
        let v6 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v5);
        let v7 = SymbolName<T2, T3>{dummy_field: false};
        let v8 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v7);
        let v9 = PositionName<T1, T2, T3>{
            id    : 0x2::object::id_from_address(arg8),
            owner : arg7,
        };
        let v10 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v6), v0, arg4, arg6, arg5, arg0);
        let v11 = index_price_pyth<T2>(&arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v8), arg6, arg4, arg5, arg0, v4);
        let (v12, v13) = if (0x2::dynamic_object_field::exists_<u64>(&arg1.id, 10004)) {
            let v14 = 0x2::dynamic_object_field::borrow<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::LiquidationFeeConfig>(&arg1.id, 10004);
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_liquidation_fee_rate(v14), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_liquidation_fee_collector(v14))
        } else {
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero(), @0x0)
        };
        let v15 = loss_pct_on_liquidation<T1>(&arg1.id);
        let (v16, v17, v18) = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::is_zero(&v15)) {
            let v19 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_loss_protection_vault<T1>();
            let (v20, v21, v22) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::liquidate_position_v1_2<T1>(v6, v8, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v9), arg2, arg3, &v10, &v11, v4, lp_supply_amount<T0>(arg1), v1, v3, v2, v12, v13, &mut v19, v15);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::destroy_empty_loss_protection_vault<T1>(v19);
            (v20, v21, v22)
        } else {
            let v23 = &mut arg1.id;
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::liquidate_position_v1_2<T1>(v6, v8, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v9), arg2, arg3, &v10, &v11, v4, lp_supply_amount<T0>(arg1), v1, v3, v2, v12, v13, loss_vault_mut<T1>(v23), v15)
        };
        pay_from_balance<T1>(v16, v3, arg9);
        pay_from_balance<T1>(v17, v13, arg9);
        let v24 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::LiquidatePositionEventV1_1>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v9),
            event         : v18,
        };
        0x2::event::emit<PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::LiquidatePositionEventV1_1>>(v24);
    }

    fun loss_pct_on_decrease<T0>(arg0: &0x2::object::UID) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate {
        let v0 = LossProtectionVaultName<T0>{dummy_field: false};
        if (!0x2::dynamic_object_field::exists_<LossProtectionVaultName<T0>>(arg0, v0)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero()
        } else {
            let v2 = 0x2::dynamic_object_field::borrow<LossProtectionVaultName<T0>, LossProtectionVaultConfig<T0>>(arg0, v0);
            if (!v2.enabled) {
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero()
            } else {
                v2.loss_percentage
            }
        }
    }

    fun loss_pct_on_liquidation<T0>(arg0: &0x2::object::UID) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate {
        let v0 = LossProtectionVaultName<T0>{dummy_field: false};
        if (!0x2::dynamic_object_field::exists_<LossProtectionVaultName<T0>>(arg0, v0)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero()
        } else {
            let v2 = 0x2::dynamic_object_field::borrow<LossProtectionVaultName<T0>, LossProtectionVaultConfig<T0>>(arg0, v0);
            if (!v2.enabled) {
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero()
            } else {
                v2.liquidation_percentage
            }
        }
    }

    fun loss_vault_mut<T0>(arg0: &mut 0x2::object::UID) : &mut 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::LossProtectionVault<T0> {
        let v0 = LossProtectionVaultName<T0>{dummy_field: false};
        &mut 0x2::dynamic_object_field::borrow_mut<LossProtectionVaultName<T0>, LossProtectionVaultConfig<T0>>(arg0, v0).vault
    }

    public fun lp_supply_amount<T0>(arg0: &Market<T0>) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal {
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(0x2::balance::supply_value<T0>(&arg0.lp_supply)), 1000000)
    }

    public entry fun open_position<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    fun open_position_common<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &WrappedPositionConfig<T2, T3>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg6: 0x2::coin::Coin<T1>, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: u64, arg10: u64, arg11: u256, arg12: u256, arg13: u256, arg14: 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>, arg15: 0x1::option::Option<0x2::object::ID>, arg16: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 4951760157141521099596496896 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        assert!(arg9 > 0, 23);
        assert!(0x2::coin::value<T1>(&arg6) > 0, 24);
        assert!(0x2::coin::value<T4>(&arg7) > 0, 26);
        assert!(0x1::type_name::get<T1>() == 0x1::type_name::get<T4>(), 27);
        check_version<T0>(arg1);
        let v0 = 0x2::tx_context::sender(arg16);
        let v1 = parse_direction<T3>();
        let (v2, v3) = both_sides_oi<T0, T2>(arg1);
        let v4 = SymbolName<T2, T3>{dummy_field: false};
        let v5 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v4);
        let (v6, v7, v8, v9) = if (0x2::dynamic_object_field::exists_<SymbolName<T2, T3>>(&arg1.id, v4)) {
            let v10 = 0x2::dynamic_object_field::borrow<SymbolName<T2, T3>, SymbolConfig>(&arg1.id, v4);
            (v10.max_opening_size, v10.max_opening_size_enabled, v10.max_opening_size_per_position, v10.max_opening_size_per_position_enabled)
        } else {
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(), false, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(), false)
        };
        let v11 = v8;
        let v12 = v6;
        let v13 = index_price_pyth<T2>(&arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v5), arg5, arg3, arg4, arg0, !v1);
        let v14 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg12);
        let (_, v16) = referral_data(&arg1.referrals, &arg1.id, arg1.rebate_rate, v0);
        let v17 = if (v7) {
            let v18 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero();
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::gt(&v12, &v18)
        } else {
            false
        };
        if (v17) {
            let v19 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_opening_size(v5), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v13, arg9));
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::le(&v19, &v12), 20);
        };
        let v20 = if (v9) {
            let v21 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero();
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::gt(&v11, &v21)
        } else {
            false
        };
        if (v20) {
            let v22 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v13, arg9);
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::le(&v22, &v11), 21);
        };
        let v23 = if (v1) {
            let v24 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v13);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::gt(&v24, &v14)
        } else {
            let v25 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v13);
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::lt(&v25, &v14)
        };
        if (v23) {
            assert!(arg8 < 2, 5);
            let v26 = VaultName<T1>{dummy_field: false};
            let v27 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v26)), vault_rr_config<T0, T1>(arg1), arg3, arg5, arg4, arg0);
            let v28 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v27, 0x2::coin::value<T1>(&arg6));
            let v29 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(order_min_collateral_value<T0>(arg1));
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::ge(&v28, &v29), 14);
            let v30 = 0x2::coin::into_balance<T4>(arg7);
            let v31 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v27, 0x2::balance::value<T4>(&v30));
            let v32 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(order_min_fee<T0>(arg1)), 1000000000);
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::ge(&v31, &v32), 16);
            let v33 = 0x2::object::new(arg16);
            let v34 = OrderName<T1, T2, T3, T4>{
                id          : 0x2::object::uid_to_inner(&v33),
                owner       : v0,
                position_id : 0x1::option::none<0x2::object::ID>(),
            };
            let (v35, v36) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::new_open_position_order_v2<T1, T4>(0x2::clock::timestamp_ms(arg0) / 1000, arg9, arg10, v14, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg11), arg2.inner, 0x2::coin::into_balance<T1>(arg6), v30, arg15, arg14, v16);
            0x2::bag::add<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenPositionOrderV2<T1, T4>>(&mut arg1.orders, v34, v35);
            let v37 = OrderCap<T1, T2, T3, T4>{
                id          : v33,
                position_id : v34.position_id,
            };
            0x2::transfer::transfer<OrderCap<T1, T2, T3, T4>>(v37, v0);
            let v38 = OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateOpenPositionOrderV2Event>{
                order_name : v34,
                event      : v36,
            };
            0x2::event::emit<OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateOpenPositionOrderV2Event>>(v38);
        } else {
            assert!(arg8 > 0, 6);
            let v39 = VaultName<T1>{dummy_field: false};
            let v40 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v39)), vault_rr_config<T0, T1>(arg1), arg3, arg5, arg4, arg0);
            let v41 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v40, 0x2::coin::value<T1>(&arg6));
            let v42 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(order_min_collateral_value<T0>(arg1));
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::ge(&v41, &v42), 14);
            let v43 = 0x2::coin::into_balance<T4>(arg7);
            let v44 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(&v40, 0x2::balance::value<T4>(&v43));
            let v45 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div_by_u64(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(order_min_fee<T0>(arg1)), 1000000000);
            assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::ge(&v44, &v45), 16);
            let v46 = execution_price<T2>(&arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v5), &v13, v2, v3, arg9, v1, v1, true);
            let v47 = 0x2::object::new(arg16);
            let v48 = OrderName<T1, T2, T3, T4>{
                id          : 0x2::object::uid_to_inner(&v47),
                owner       : v0,
                position_id : 0x1::option::none<0x2::object::ID>(),
            };
            let (v49, v50) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::new_open_market_order<T1, T4>(0x2::clock::timestamp_ms(arg0) / 1000, arg9, arg10, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v46), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg13), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg11), arg2.inner, 0x2::coin::into_balance<T1>(arg6), v43, arg15, arg14, v16);
            0x2::bag::add<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::OpenMarketOrder<T1, T4>>(&mut arg1.orders, v48, v49);
            let v51 = OrderCap<T1, T2, T3, T4>{
                id          : v47,
                position_id : v48.position_id,
            };
            0x2::transfer::transfer<OrderCap<T1, T2, T3, T4>>(v51, v0);
            let v52 = OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateOpenMarketOrderEvent>{
                order_name : v48,
                event      : v50,
            };
            0x2::event::emit<OrderCreated<OrderName<T1, T2, T3, T4>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::orders::CreateOpenMarketOrderEvent>>(v52);
        };
    }

    public entry fun open_position_v1_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_v1_2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: bool, arg15: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_v1_3<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: bool, arg15: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg16: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_v2_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_v3<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &WrappedPositionConfig<T2, T3>, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: 0x2::coin::Coin<T1>, arg6: 0x2::coin::Coin<T4>, arg7: u8, arg8: u64, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun open_position_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &WrappedPositionConfig<T2, T3>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg6: 0x2::coin::Coin<T1>, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: u64, arg10: u64, arg11: u256, arg12: u256, arg13: u256, arg14: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 9903520314283042199192993792 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        open_position_common<T0, T1, T2, T3, T4>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, 0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(), 0x1::option::none<0x2::object::ID>(), arg14);
    }

    public entry fun open_position_with_scard<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg15: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_with_scard_v1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg4: &WrappedPositionConfig<T2, T3>, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: 0x2::coin::Coin<T1>, arg8: 0x2::coin::Coin<T4>, arg9: u8, arg10: u64, arg11: u64, arg12: u256, arg13: u256, arg14: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg15: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun open_position_with_scard_v2<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &WrappedPositionConfig<T2, T3>, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg5: 0x2::coin::Coin<T1>, arg6: 0x2::coin::Coin<T4>, arg7: u8, arg8: u64, arg9: u64, arg10: u256, arg11: u256, arg12: u256, arg13: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg14: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun open_position_with_scard_v3_1<T0, T1, T2, T3, T4>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &WrappedPositionConfig<T2, T3>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg6: 0x2::coin::Coin<T1>, arg7: 0x2::coin::Coin<T4>, arg8: u8, arg9: u64, arg10: u64, arg11: u256, arg12: u256, arg13: u256, arg14: &0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard, arg15: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 19807040628566084398385987584 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        assert!(arg9 > 0, 23);
        assert!(0x2::coin::value<T1>(&arg6) > 0, 24);
        assert!(0x2::coin::value<T4>(&arg7) > 0, 26);
        open_position_common<T0, T1, T2, T3, T4>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, 0x1::option::some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(card_rebate_rate(arg14)), 0x1::option::some<0x2::object::ID>(0x2::object::id<0xe7e651e4974fe367aa2837712d68081efb299c470242a15e2b9c26ea326159ec::card::SudoCard>(arg14)), arg15);
    }

    public fun order_min_collateral_value<T0>(arg0: &Market<T0>) : u64 {
        if (0x2::dynamic_object_field::exists_<u64>(&arg0.id, 10003)) {
            0x2::dynamic_object_field::borrow<u64, OrderConfig>(&arg0.id, 10003).min_collateral_value
        } else {
            10
        }
    }

    public fun order_min_fee<T0>(arg0: &Market<T0>) : u64 {
        if (0x2::dynamic_object_field::exists_<u64>(&arg0.id, 10003)) {
            0x2::dynamic_object_field::borrow<u64, OrderConfig>(&arg0.id, 10003).min_fee
        } else {
            10000000
        }
    }

    public fun parse_direction<T0>() : bool {
        let v0 = 0x1::type_name::get<T0>();
        if (v0 == 0x1::type_name::get<LONG>()) {
            true
        } else {
            assert!(v0 == 0x1::type_name::get<SHORT>(), 4);
            false
        }
    }

    fun pay_from_balance<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg0) > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg2), arg1);
        } else {
            0x2::balance::destroy_zero<T0>(arg0);
        };
    }

    public entry fun pledge_in_position<T0, T1, T2, T3>(arg0: &mut Market<T0>, arg1: &PositionCap<T1, T2, T3>, arg2: 0x2::coin::Coin<T1>, arg3: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 16 == 0, 1);
        check_version<T0>(arg0);
        let v0 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&arg1.id),
            owner : 0x2::tx_context::sender(arg3),
        };
        let v1 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::PledgeInPositionEvent>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v0),
            event         : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::pledge_in_position<T1>(0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg0.positions, v0), 0x2::coin::into_balance<T1>(arg2)),
        };
        0x2::event::emit<PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::PledgeInPositionEvent>>(v1);
    }

    public fun position<T0, T1, T2, T3>(arg0: &Market<T0>, arg1: 0x2::object::ID, arg2: address) : &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1> {
        let v0 = PositionName<T1, T2, T3>{
            id    : arg1,
            owner : arg2,
        };
        0x2::bag::borrow<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&arg0.positions, v0)
    }

    fun price_impact_if_enabled<T0>(arg0: &0x2::object::UID) : 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate> {
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::new_config_key<T0>();
        if (!0x2::dynamic_object_field::exists_<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T0>>(arg0, v0)) {
            return 0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>()
        };
        if (!0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::is_enabled(0x2::dynamic_object_field::borrow<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T0>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfig>(arg0, v0))) {
            return 0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>()
        };
        0x1::option::some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero())
    }

    fun price_impact_spread<T0>(arg0: &0x2::object::UID, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice, arg2: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, arg3: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, arg4: u64, arg5: bool) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate {
        let v0 = 0x2::dynamic_object_field::borrow<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T0>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfig>(arg0, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::new_config_key<T0>());
        let v1 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::max_oi_long(v0);
        let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::max_oi_short(v0);
        let v3 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::is_zero(&v1)) {
            let v4 = SymbolName<T0, LONG>{dummy_field: false};
            if (0x2::dynamic_object_field::exists_<SymbolName<T0, LONG>>(arg0, v4)) {
                0x2::dynamic_object_field::borrow<SymbolName<T0, LONG>, SymbolConfig>(arg0, v4).max_opening_size
            } else {
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
            }
        } else {
            v1
        };
        let v5 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::is_zero(&v2)) {
            let v6 = SymbolName<T0, SHORT>{dummy_field: false};
            if (0x2::dynamic_object_field::exists_<SymbolName<T0, SHORT>>(arg0, v6)) {
                0x2::dynamic_object_field::borrow<SymbolName<T0, SHORT>, SymbolConfig>(arg0, v6).max_opening_size
            } else {
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
            }
        } else {
            v2
        };
        let (v7, v8, v9, v10) = if (arg5) {
            (arg2, arg3, v3, v5)
        } else {
            (arg3, arg2, v5, v3)
        };
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::compute_average_spread_rate(v0, v7, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::coins_to_value(arg1, arg4), v8, v9, v10)
    }

    public fun rebase_fee_model<T0>(arg0: &Market<T0>) : &0x2::object::ID {
        &arg0.rebase_fee_model
    }

    public entry fun redeem_from_position<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg6: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public entry fun redeem_from_position_v1_1<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun redeem_from_position_v3_1<T0, T1, T2, T3>(arg0: &0x2::clock::Clock, arg1: &mut Market<T0>, arg2: &PositionCap<T1, T2, T3>, arg3: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg4: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg5: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg6: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg7: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(arg1.fun_mask & 633825300114114700748351602688 == 0, 1);
        assert!(!arg1.vaults_locked && !arg1.symbols_locked, 2);
        check_version<T0>(arg1);
        let v0 = vault_rr_config<T0, T1>(arg1);
        let v1 = 0x2::clock::timestamp_ms(arg0) / 1000;
        let v2 = 0x2::tx_context::sender(arg9);
        let v3 = lp_supply_amount<T0>(arg1);
        let v4 = update_oi_funding<T0, T2>(arg1, v1);
        let v5 = VaultName<T1>{dummy_field: false};
        let v6 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v5);
        let v7 = SymbolName<T2, T3>{dummy_field: false};
        let v8 = 0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v7);
        let v9 = PositionName<T1, T2, T3>{
            id    : 0x2::object::uid_to_inner(&arg2.id),
            owner : v2,
        };
        let v10 = vault_collateral_price<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v6), v0, arg5, arg7, arg6, arg0);
        let v11 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v8);
        let v12 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<T2>(arg5, arg7, arg6, arg0, (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::max_interval_of(v11) as u64) * 1000);
        let v13 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::from_normalized_price(v11, &v12);
        let (v14, v15) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::redeem_from_position_v1<T1>(v6, v8, 0x2::bag::borrow_mut<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::Position<T1>>(&mut arg1.positions, v9), arg3, arg4, &v10, &v13, parse_direction<T3>(), arg8, v3, v1, v4);
        pay_from_balance<T1>(v14, v2, arg9);
        let v16 = PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::RedeemFromPositionEvent>{
            position_name : 0x1::option::some<PositionName<T1, T2, T3>>(v9),
            event         : v15,
        };
        0x2::event::emit<PositionClaimed<PositionName<T1, T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::RedeemFromPositionEvent>>(v16);
    }

    fun referral_data(arg0: &0x2::table::Table<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>, arg1: &0x2::object::UID, arg2: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg3: address) : (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, address) {
        if (0x2::table::contains<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>(arg0, arg3)) {
            let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::get_referrer(0x2::table::borrow<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::referral::Referral>(arg0, arg3));
            (referrer_rate(arg1, arg2, v2), v2)
        } else {
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero(), @0x0)
        }
    }

    fun referrer_rate(arg0: &0x2::object::UID, arg1: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, arg2: address) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate {
        if (0x2::dynamic_field::exists_<u64>(arg0, 10006)) {
            let v0 = 0x2::dynamic_field::borrow<u64, 0x2::table::Table<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>>(arg0, 10006);
            if (0x2::table::contains<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(v0, arg2)) {
                return *0x2::table::borrow<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(v0, arg2)
            };
        };
        arg1
    }

    public entry fun register_rr_vault_feeder<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: u64, arg5: u64) {
        abort 0
    }

    entry fun register_rr_vault_feeder_v2<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64) {
        check_version<T0>(arg1);
        let v0 = VaultName<T1>{dummy_field: false};
        0x2::bag::borrow<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&arg1.vaults, v0);
        let v1 = VaultRRPythProKey<T1>{dummy_field: false};
        if (0x2::dynamic_field::exists_<VaultRRPythProKey<T1>>(&arg1.id, v1)) {
            *0x2::dynamic_field::borrow_mut<VaultRRPythProKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(&mut arg1.id, v1) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::new_rr_pyth_pro_config(arg2, arg3);
        } else {
            0x2::dynamic_field::add<VaultRRPythProKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(&mut arg1.id, v1, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::new_rr_pyth_pro_config(arg2, arg3));
        };
    }

    public entry fun remove_collateral_from_symbol<T0, T1, T2, T3>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &mut 0x2::tx_context::TxContext) {
        let v0 = SymbolName<T2, T3>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::remove_collateral_from_symbol<T1>(0x2::bag::borrow_mut<SymbolName<T2, T3>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg1.symbols, v0));
        let v1 = CollateralRemoved<T1, T2, T3>{dummy_field: false};
        0x2::event::emit<CollateralRemoved<T1, T2, T3>>(v1);
    }

    public fun remove_ema_volatility_fee_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) : EmaVolatilityFeeConfig {
        check_version<T0>(arg1);
        let v0 = EmaVolatilityFeeConfigKey{dummy_field: false};
        0x2::dynamic_object_field::remove<EmaVolatilityFeeConfigKey, EmaVolatilityFeeConfig>(&mut arg1.id, v0)
    }

    entry fun remove_keeper<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: address) {
        let v0 = KeepersKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<KeepersKey>(&arg1.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow_mut<KeepersKey, 0x2::vec_set::VecSet<address>>(&mut arg1.id, v0);
            if (0x2::vec_set::contains<address>(v1, &arg2)) {
                0x2::vec_set::remove<address>(v1, &arg2);
            };
        };
    }

    public entry fun remove_rr_vault_feeder<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) {
        abort 0
    }

    entry fun remove_rr_vault_feeder_v2<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) {
        check_version<T0>(arg1);
        let v0 = VaultRRPythProKey<T1>{dummy_field: false};
        0x2::dynamic_field::remove<VaultRRPythProKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(&mut arg1.id, v0);
    }

    public fun remove_swap_impact_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) : SwapImpactConfig {
        check_version<T0>(arg1);
        let v0 = SwapImpactConfigKey{dummy_field: false};
        0x2::dynamic_object_field::remove<SwapImpactConfigKey, SwapImpactConfig>(&mut arg1.id, v0)
    }

    public fun remove_trading_price_config_for_feeder<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject) : TradingFeederPriceConfig {
        abort 0
    }

    entry fun remove_trading_price_config_for_pyth_pro<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) : TradingPythProConfigV1 {
        check_version<T0>(arg1);
        let v0 = TradingPythProKeyV1<T1>{dummy_field: false};
        0x2::dynamic_object_field::remove<TradingPythProKeyV1<T1>, TradingPythProConfigV1>(&mut arg1.id, v0)
    }

    public entry fun replace_position_config<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut WrappedPositionConfig<T0, T1>, arg2: u64, arg3: u64, arg4: u64, arg5: u256, arg6: u128, arg7: u128, arg8: u128, arg9: u128) {
        arg1.inner = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::new_position_config(arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        let v0 = PositionConfigReplaced<T0, T1>{
            max_leverage            : arg2,
            min_holding_duration    : arg3,
            max_reserved_multiplier : arg4,
            min_collateral_value    : arg5,
            open_fee_bps            : arg6,
            decrease_fee_bps        : arg7,
            liquidation_threshold   : arg8,
            liquidation_bonus       : arg9,
        };
        0x2::event::emit<PositionConfigReplaced<T0, T1>>(v0);
    }

    public entry fun replace_symbol_feeder<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject) {
        abort 0
    }

    public entry fun replace_vault_feeder<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject) {
        abort 0
    }

    public entry fun reset_symbol_funding_rate<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>) {
        abort 0
    }

    entry fun set_ema_volatility_fee_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool, arg3: u256, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg3);
        assert!(!0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::is_zero(&v0), 40);
        assert!(arg4 <= 100000000000000000, 41);
        let v1 = EmaVolatilityFeeConfigKey{dummy_field: false};
        if (0x2::dynamic_object_field::exists_<EmaVolatilityFeeConfigKey>(&arg1.id, v1)) {
            let v2 = 0x2::dynamic_object_field::borrow_mut<EmaVolatilityFeeConfigKey, EmaVolatilityFeeConfig>(&mut arg1.id, v1);
            v2.enabled = arg2;
            v2.multiplier = v0;
            v2.max_fee_rate = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg4);
        } else {
            let v3 = EmaVolatilityFeeConfig{
                id           : 0x2::object::new(arg5),
                enabled      : arg2,
                multiplier   : v0,
                max_fee_rate : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg4),
            };
            0x2::dynamic_object_field::add<EmaVolatilityFeeConfigKey, EmaVolatilityFeeConfig>(&mut arg1.id, v1, v3);
        };
    }

    entry fun set_fee_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u8, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_percent(arg2);
        check_fee_rate((0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::to_raw(v0) as u256));
        if (0x2::dynamic_object_field::exists_<u64>(&arg1.id, 10001)) {
            let v1 = 0x2::dynamic_object_field::borrow_mut<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&mut arg1.id, 10001);
            if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::to_raw(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_rate(v1)) != 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::to_raw(v0) || 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::get_fee_collector(v1) != arg3) {
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::set_fee_config_rate(v1, v0, arg3);
                let v2 = FeeConfigUpdated<T0>{
                    fee_rate_percent : arg2,
                    fee_collector    : arg3,
                };
                0x2::event::emit<FeeConfigUpdated<T0>>(v2);
            };
        } else {
            0x2::dynamic_object_field::add<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::FeeConfig>(&mut arg1.id, 10001, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::new_fee_config(v0, arg3, arg4));
            let v3 = FeeConfigUpdated<T0>{
                fee_rate_percent : arg2,
                fee_collector    : arg3,
            };
            0x2::event::emit<FeeConfigUpdated<T0>>(v3);
        };
    }

    entry fun set_liquidation_fee_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u128, arg3: address, arg4: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg2);
        if (0x2::dynamic_object_field::exists_<u64>(&arg1.id, 10004)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::set_liquidation_fee_config_rate(0x2::dynamic_object_field::borrow_mut<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::LiquidationFeeConfig>(&mut arg1.id, 10004), v0, arg3);
        } else {
            0x2::dynamic_object_field::add<u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::LiquidationFeeConfig>(&mut arg1.id, 10004, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::fee::new_liquidation_fee_config(v0, arg3, arg4));
        };
        let v1 = LiquidationFeeConfigUpdated<T0>{
            fee_rate      : v0,
            fee_collector : arg3,
        };
        0x2::event::emit<LiquidationFeeConfigUpdated<T0>>(v1);
    }

    entry fun set_order_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) {
        assert!(arg2 > 0, 26);
        assert!(arg3 > 0, 24);
        if (0x2::dynamic_object_field::exists_<u64>(&arg1.id, 10003)) {
            let v0 = 0x2::dynamic_object_field::borrow_mut<u64, OrderConfig>(&mut arg1.id, 10003);
            if (v0.min_fee != arg2 || v0.min_collateral_value != arg3) {
                v0.min_fee = arg2;
                v0.min_collateral_value = arg3;
                let v1 = OrderConfigUpdated<T0>{
                    min_fee              : arg2,
                    min_collateral_value : arg3,
                };
                0x2::event::emit<OrderConfigUpdated<T0>>(v1);
            };
        } else {
            let v2 = OrderConfig{
                id                   : 0x2::object::new(arg4),
                min_fee              : arg2,
                min_collateral_value : arg3,
            };
            0x2::dynamic_object_field::add<u64, OrderConfig>(&mut arg1.id, 10003, v2);
            let v3 = OrderConfigUpdated<T0>{
                min_fee              : arg2,
                min_collateral_value : arg3,
            };
            0x2::event::emit<OrderConfigUpdated<T0>>(v3);
        };
    }

    public entry fun set_pause_authority<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: 0x1::option::Option<address>) {
        let v0 = PauseAuthorityKey{dummy_field: false};
        if (0x1::option::is_some<address>(&arg2)) {
            if (0x2::dynamic_field::exists_<PauseAuthorityKey>(&arg1.id, v0)) {
                *0x2::dynamic_field::borrow_mut<PauseAuthorityKey, address>(&mut arg1.id, v0) = *0x1::option::borrow<address>(&arg2);
            } else {
                0x2::dynamic_field::add<PauseAuthorityKey, address>(&mut arg1.id, v0, *0x1::option::borrow<address>(&arg2));
            };
        } else if (0x2::dynamic_field::exists_<PauseAuthorityKey>(&arg1.id, v0)) {
            0x2::dynamic_field::remove<PauseAuthorityKey, address>(&mut arg1.id, v0);
        };
    }

    entry fun set_price_impact_config<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u128, arg3: u128, arg4: u128, arg5: u256, arg6: u256, arg7: u256, arg8: u256, arg9: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::new_config_key<T1>();
        if (0x2::dynamic_object_field::exists_<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>>(&arg1.id, v0)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::update_config(0x2::dynamic_object_field::borrow_mut<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfig>(&mut arg1.id, v0), arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        } else {
            0x2::dynamic_object_field::add<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfig>(&mut arg1.id, v0, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::new_price_impact_config(arg9, true, arg2, arg3, arg4, arg5, arg6, arg7, arg8));
        };
    }

    entry fun set_price_impact_enabled<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool) {
        check_version<T0>(arg1);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::new_config_key<T1>();
        if (0x2::dynamic_object_field::exists_<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>>(&arg1.id, v0)) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::set_enabled(0x2::dynamic_object_field::borrow_mut<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfig>(&mut arg1.id, v0), arg2);
        };
    }

    entry fun set_referrer_rebate<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: address, arg3: u128, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg3);
        let v1 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::one();
        assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::le(&v0, &v1), 52);
        if (!0x2::dynamic_field::exists_<u64>(&arg1.id, 10006)) {
            0x2::dynamic_field::add<u64, 0x2::table::Table<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>>(&mut arg1.id, 10006, 0x2::table::new<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(arg4));
        };
        let v2 = 0x2::dynamic_field::borrow_mut<u64, 0x2::table::Table<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>>(&mut arg1.id, 10006);
        if (0x2::table::contains<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(v2, arg2)) {
            *0x2::table::borrow_mut<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(v2, arg2) = v0;
        } else {
            0x2::table::add<address, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate>(v2, arg2, v0);
        };
    }

    entry fun set_swap_impact_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool, arg3: u256, arg4: u128, arg5: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg3);
        assert!(!0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::is_zero(&v0), 38);
        assert!(arg4 <= 100000000000000000, 39);
        let v1 = SwapImpactConfigKey{dummy_field: false};
        if (0x2::dynamic_object_field::exists_<SwapImpactConfigKey>(&arg1.id, v1)) {
            let v2 = 0x2::dynamic_object_field::borrow_mut<SwapImpactConfigKey, SwapImpactConfig>(&mut arg1.id, v1);
            v2.enabled = arg2;
            v2.impact_multiplier = v0;
            v2.max_impact_rate = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg4);
        } else {
            let v3 = SwapImpactConfig{
                id                : 0x2::object::new(arg5),
                enabled           : arg2,
                impact_multiplier : v0,
                max_impact_rate   : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::from_raw(arg4),
            };
            0x2::dynamic_object_field::add<SwapImpactConfigKey, SwapImpactConfig>(&mut arg1.id, v1, v3);
        };
    }

    public entry fun set_swap_price_timestamp_config<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64) {
        let v0 = SwapPriceTimestampConfig{max_interval: arg2};
        let v1 = SwapPriceTimestampConfigKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<SwapPriceTimestampConfigKey>(&arg1.id, v1)) {
            *0x2::dynamic_field::borrow_mut<SwapPriceTimestampConfigKey, SwapPriceTimestampConfig>(&mut arg1.id, v1) = v0;
        } else {
            0x2::dynamic_field::add<SwapPriceTimestampConfigKey, SwapPriceTimestampConfig>(&mut arg1.id, v1, v0);
        };
        let v2 = SwapPriceTimestampConfigUpdated{max_interval: arg2};
        0x2::event::emit<SwapPriceTimestampConfigUpdated>(v2);
    }

    entry fun set_swap_v4_allowlist<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: vector<address>) {
        check_version<T0>(arg1);
        let v0 = 0x2::vec_set::empty<address>();
        while (!0x1::vector::is_empty<address>(&arg2)) {
            0x2::vec_set::insert<address>(&mut v0, 0x1::vector::pop_back<address>(&mut arg2));
        };
        let v1 = 10005;
        if (0x2::dynamic_field::exists_<u64>(&arg1.id, v1)) {
            *0x2::dynamic_field::borrow_mut<u64, 0x2::vec_set::VecSet<address>>(&mut arg1.id, v1) = v0;
        } else {
            0x2::dynamic_field::add<u64, 0x2::vec_set::VecSet<address>>(&mut arg1.id, v1, v0);
        };
    }

    entry fun set_symbol_funding_enabled<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool) {
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::set_funding_state_enabled(0x2::dynamic_object_field::borrow_mut<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingStateKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingState>(&mut arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::new_funding_state_key<T1>()), arg2);
    }

    public entry fun set_symbol_funding_rate_to_value<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u128, arg3: bool) {
        abort 0
    }

    entry fun set_symbol_max_opening_size<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = SymbolName<T1, T2>{dummy_field: false};
        if (0x2::dynamic_object_field::exists_<SymbolName<T1, T2>>(&arg1.id, v0)) {
            let v1 = 0x2::dynamic_object_field::borrow_mut<SymbolName<T1, T2>, SymbolConfig>(&mut arg1.id, v0);
            v1.max_opening_size = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg2);
            v1.max_opening_size_enabled = arg3;
        } else {
            let v2 = SymbolConfig{
                id                                    : 0x2::object::new(arg4),
                max_opening_size                      : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg2),
                max_opening_size_enabled              : arg3,
                max_opening_size_per_position         : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(),
                max_opening_size_per_position_enabled : false,
                instant_exit_fee_config               : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::default_position_instant_exit_fee_config(),
            };
            0x2::dynamic_object_field::add<SymbolName<T1, T2>, SymbolConfig>(&mut arg1.id, v0, v2);
        };
    }

    entry fun set_symbol_max_opening_size_per_position<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) {
        let v0 = SymbolName<T1, T2>{dummy_field: false};
        if (0x2::dynamic_object_field::exists_<SymbolName<T1, T2>>(&arg1.id, v0)) {
            let v1 = 0x2::dynamic_object_field::borrow_mut<SymbolName<T1, T2>, SymbolConfig>(&mut arg1.id, v0);
            v1.max_opening_size_per_position = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg2);
            v1.max_opening_size_per_position_enabled = arg3;
        } else {
            let v2 = SymbolConfig{
                id                                    : 0x2::object::new(arg4),
                max_opening_size                      : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(),
                max_opening_size_enabled              : false,
                max_opening_size_per_position         : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg2),
                max_opening_size_per_position_enabled : arg3,
                instant_exit_fee_config               : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::position::default_position_instant_exit_fee_config(),
            };
            0x2::dynamic_object_field::add<SymbolName<T1, T2>, SymbolConfig>(&mut arg1.id, v0, v2);
        };
    }

    public entry fun set_symbol_status<T0, T1, T2>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool, arg3: bool, arg4: bool) {
        apply_symbol_status<T0, T1, T2>(arg1, arg2, arg3, arg4);
    }

    public entry fun set_symbol_status_delegate<T0, T1, T2>(arg0: &mut Market<T0>, arg1: bool, arg2: bool, arg3: bool, arg4: &0x2::tx_context::TxContext) {
        assert_pause_authority<T0>(arg0, arg4);
        apply_symbol_status<T0, T1, T2>(arg0, arg1, arg2, arg3);
    }

    entry fun set_trading_price_config_for_pyth_pro<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64, arg4: bool, arg5: u256, arg6: &mut 0x2::tx_context::TxContext) {
        check_version<T0>(arg1);
        let v0 = TradingPythProKeyV1<T1>{dummy_field: false};
        let v1 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_raw(arg5);
        let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::from_u64(1);
        assert!(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::le(&v1, &v2), 30);
        if (0x2::dynamic_object_field::exists_<TradingPythProKeyV1<T1>>(&arg1.id, v0)) {
            let v3 = 0x2::dynamic_object_field::borrow_mut<TradingPythProKeyV1<T1>, TradingPythProConfigV1>(&mut arg1.id, v0);
            v3.max_interval = arg2;
            v3.max_confidence = arg3;
            v3.use_confidence_adjusted_price = arg4;
            v3.confidence_adjust_percentage = v1;
        } else {
            let v4 = TradingPythProConfigV1{
                id                            : 0x2::object::new(arg6),
                max_interval                  : arg2,
                max_confidence                : arg3,
                use_confidence_adjusted_price : arg4,
                confidence_adjust_percentage  : v1,
            };
            0x2::dynamic_object_field::add<TradingPythProKeyV1<T1>, TradingPythProConfigV1>(&mut arg1.id, v0, v4);
        };
    }

    public entry fun set_vault_amount_config<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64) {
        let v0 = VaultAmountConfigKey<T1>{dummy_field: false};
        if (0x2::dynamic_field::exists_<VaultAmountConfigKey<T1>>(&arg1.id, v0)) {
            *0x2::dynamic_field::borrow_mut<VaultAmountConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::VaultAmountConfig>(&mut arg1.id, v0) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_vault_amount_config(arg2, arg3);
        } else {
            0x2::dynamic_field::add<VaultAmountConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::VaultAmountConfig>(&mut arg1.id, v0, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::new_vault_amount_config(arg2, arg3));
        };
        let v1 = VaultAmountConfigUpdated<T1>{
            min_amount : arg2,
            max_amount : arg3,
        };
        0x2::event::emit<VaultAmountConfigUpdated<T1>>(v1);
    }

    public entry fun set_vault_status<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: bool) {
        apply_vault_status<T0, T1>(arg1, arg2);
    }

    public entry fun set_vault_status_delegate<T0, T1>(arg0: &mut Market<T0>, arg1: bool, arg2: &0x2::tx_context::TxContext) {
        assert_pause_authority<T0>(arg0, arg2);
        apply_vault_status<T0, T1>(arg0, arg1);
    }

    public entry fun set_vault_weight<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256) {
        let v0 = VaultName<T1>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::set_vault_weight<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0), arg2);
        let v1 = VaultWeightUpdated<T1>{weight: arg2};
        0x2::event::emit<VaultWeightUpdated<T1>>(v1);
    }

    fun swap_impact_fee<T0>(arg0: &Market<T0>, arg1: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal, arg2: 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::Decimal {
        let v0 = SwapImpactConfigKey{dummy_field: false};
        if (!0x2::dynamic_object_field::exists_<SwapImpactConfigKey>(&arg0.id, v0)) {
            return 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        let v1 = 0x2::dynamic_object_field::borrow<SwapImpactConfigKey, SwapImpactConfig>(&arg0.id, v0);
        if (!v1.enabled) {
            return 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
        };
        let v2 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::to_rate(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::mul_with_rate(v1.impact_multiplier, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::to_rate(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::div(arg1, arg2))));
        let v3 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::gt(&v2, &v1.max_impact_rate)) {
            v1.max_impact_rate
        } else {
            v2
        };
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::mul_with_rate(arg1, v3)
    }

    fun swap_leg_price<T0>(arg0: &0x2::object::UID, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg2: &0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>, arg3: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg4: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg5: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg6: &0x2::clock::Clock, arg7: bool) : (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice, u64, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::Rate) {
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::max_interval_of(arg1) * 1000;
        if (0x1::option::is_some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(arg2)) {
            let v5 = *0x1::option::borrow<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(arg2);
            let v6 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::VaultRr<T0>>(arg3, arg4, arg5, arg6, v0);
            let v7 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<0x2::sui::SUI>(arg3, arg4, arg5, arg6, v0);
            (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::parse_rr_from_normalized_prices(arg1, &v6, &v5, &v7), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::normalized_price_timestamp(&v6), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::rate::zero(), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::compute_confidence_rate(&v6))
        } else {
            let (v8, v9) = index_price_with_np<T0>(arg0, arg1, arg4, arg3, arg5, arg6, arg7);
            let v10 = v9;
            (v8, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::normalized_price_timestamp(&v10), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::compute_ema_divergence_rate_from_pyth_pro_update<T0>(arg3, arg4), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::compute_confidence_rate(&v10))
        }
    }

    fun swap_ts_config<T0>(arg0: &Market<T0>) : 0x1::option::Option<SwapPriceTimestampConfig> {
        let v0 = SwapPriceTimestampConfigKey{dummy_field: false};
        if (0x2::dynamic_field::exists_<SwapPriceTimestampConfigKey>(&arg0.id, v0)) {
            0x1::option::some<SwapPriceTimestampConfig>(*0x2::dynamic_field::borrow<SwapPriceTimestampConfigKey, SwapPriceTimestampConfig>(&arg0.id, v0))
        } else {
            0x1::option::none<SwapPriceTimestampConfig>()
        }
    }

    public fun swap_v2<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun swap_v2_ptb<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        abort 0
    }

    public fun swap_v3<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg8: &mut 0x2::tx_context::TxContext) {
        abort 0
    }

    public fun swap_v3_ptb<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg6: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg7: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        abort 0
    }

    public fun swap_v4<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::tx_context::sender(arg9);
        let v1 = swap_v4_ptb<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        pay_from_balance<T2>(0x2::coin::into_balance<T2>(v1), v0, arg9);
    }

    public fun swap_v4_ptb<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: VaultsValuation, arg5: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg6: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg7: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        assert!(arg0.fun_mask & 2475880078570760549798248448 == 0, 1);
        check_version<T0>(arg0);
        assert!(0x2::dynamic_field::exists_<u64>(&arg0.id, 10005), 51);
        let v0 = 0x2::tx_context::sender(arg9);
        assert!(0x2::vec_set::contains<address>(0x2::dynamic_field::borrow<u64, 0x2::vec_set::VecSet<address>>(&arg0.id, 10005), &v0), 51);
        assert!(0x2::object::id<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel>(arg1) == arg0.rebase_fee_model, 12);
        assert!(0x1::type_name::get<T1>() != 0x1::type_name::get<T2>(), 13);
        assert_valuation_update<T0>(arg0, arg6);
        let (v1, v2, v3) = end_vaults_valuation<T0>(arg0, arg4);
        let v4 = v1;
        let v5 = 0x1::type_name::get<VaultName<T1>>();
        let (_, v7) = 0x2::vec_map::remove<0x1::type_name::TypeName, VaultInfo>(&mut v4, &v5);
        let VaultInfo {
            price : _,
            value : v9,
        } = v7;
        let v10 = 0x1::type_name::get<VaultName<T2>>();
        let (_, v12) = 0x2::vec_map::remove<0x1::type_name::TypeName, VaultInfo>(&mut v4, &v10);
        let VaultInfo {
            price : _,
            value : v14,
        } = v12;
        let v15 = &arg0.id;
        let v16 = vault_rr_config<T0, T1>(arg0);
        let v17 = vault_rr_config<T0, T2>(arg0);
        let v18 = VaultName<T1>{dummy_field: false};
        let (v19, v20, v21, v22) = swap_leg_price<T1>(v15, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(0x2::bag::borrow<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&arg0.vaults, v18)), &v16, arg5, arg6, arg7, arg8, true);
        let v23 = v19;
        let v24 = VaultName<T2>{dummy_field: false};
        let (v25, v26, v27, v28) = swap_leg_price<T2>(v15, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T2>(0x2::bag::borrow<VaultName<T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T2>>(&arg0.vaults, v24)), &v17, arg5, arg6, arg7, arg8, false);
        let v29 = v25;
        let v30 = swap_ts_config<T0>(arg0);
        assert!(0x1::option::is_some<SwapPriceTimestampConfig>(&v30), 50);
        let v31 = *0x1::option::borrow<SwapPriceTimestampConfig>(&v30);
        let v32 = if (v20 > v26) {
            v20 - v26
        } else {
            v26 - v20
        };
        assert!(v32 <= v31.max_interval, 37);
        let v33 = VaultName<T1>{dummy_field: false};
        let (v34, v35) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::swap_in<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg0.vaults, v33), arg1, &v23, 0x2::coin::into_balance<T1>(arg2), v9, v3, v2, vault_amount_config<T0, T1>(arg0));
        let v36 = swap_impact_fee<T0>(arg0, v34, v3);
        let v37 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::sub(v34, v36);
        let v38 = ema_vol_fee_value<T0>(arg0, v21, v27, v22, v28, v37);
        let v39 = VaultName<T2>{dummy_field: false};
        let (v40, v41) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::swap_out<T2>(0x2::bag::borrow_mut<VaultName<T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T2>>(&mut arg0.vaults, v39), arg1, &v29, arg3, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::sub(v37, v38), v14, v3, v2, vault_amount_config<T0, T2>(arg0));
        let v42 = v40;
        let v43 = Swapped<T1, T2>{
            swapper       : 0x2::tx_context::sender(arg9),
            source_price  : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v23),
            dest_price    : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v29),
            source_amount : 0x2::coin::value<T1>(&arg2),
            dest_amount   : 0x2::balance::value<T2>(&v42),
            fee_value     : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(v35, v41), v36), v38),
        };
        0x2::event::emit<Swapped<T1, T2>>(v43);
        0x2::coin::from_balance<T2>(v42, arg9)
    }

    public fun symbol<T0, T1, T2>(arg0: &Market<T0>) : &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol {
        let v0 = SymbolName<T1, T2>{dummy_field: false};
        0x2::bag::borrow<SymbolName<T1, T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&arg0.symbols, v0)
    }

    fun tier_max_rebate(arg0: u8) : u64 {
        if (arg0 == 0) {
            50
        } else if (arg0 == 1) {
            45
        } else if (arg0 == 2) {
            35
        } else {
            0
        }
    }

    fun tier_start_rebate(arg0: u8) : u64 {
        if (arg0 == 0) {
            20
        } else if (arg0 == 1) {
            15
        } else if (arg0 == 2) {
            12
        } else {
            0
        }
    }

    fun trading_price_config<T0>(arg0: &0x2::object::UID) : &TradingPythProConfigV1 {
        let v0 = TradingPythProKeyV1<T0>{dummy_field: false};
        0x2::dynamic_object_field::borrow<TradingPythProKeyV1<T0>, TradingPythProConfigV1>(arg0, v0)
    }

    public entry fun update_market_fun_mask<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: &mut 0x2::tx_context::TxContext) {
        arg1.fun_mask = arg2;
        let v0 = MarketFunMaskUpdated{fun_mask: arg2};
        0x2::event::emit<MarketFunMaskUpdated>(v0);
    }

    fun update_oi_funding<T0, T1>(arg0: &mut Market<T0>, arg1: u64) : bool {
        let v0 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::new_funding_state_key<T1>();
        if (0x2::dynamic_object_field::exists_<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingStateKey<T1>>(&arg0.id, v0)) {
            let v1 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::new_config_key<T1>();
            let (v2, v3) = if (0x2::dynamic_object_field::exists_<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>>(&arg0.id, v1)) {
                let v4 = 0x2::dynamic_object_field::borrow<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::PriceImpactConfig>(&arg0.id, v1);
                (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::max_oi_long(v4), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::price_impact::max_oi_short(v4))
            } else {
                (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero(), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero())
            };
            let v5 = v3;
            let v6 = v2;
            let v7 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::is_zero(&v6)) {
                let v8 = SymbolName<T1, LONG>{dummy_field: false};
                if (0x2::dynamic_object_field::exists_<SymbolName<T1, LONG>>(&arg0.id, v8)) {
                    0x2::dynamic_object_field::borrow<SymbolName<T1, LONG>, SymbolConfig>(&arg0.id, v8).max_opening_size
                } else {
                    0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
                }
            } else {
                v6
            };
            let v9 = if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::is_zero(&v5)) {
                let v10 = SymbolName<T1, SHORT>{dummy_field: false};
                if (0x2::dynamic_object_field::exists_<SymbolName<T1, SHORT>>(&arg0.id, v10)) {
                    0x2::dynamic_object_field::borrow<SymbolName<T1, SHORT>, SymbolConfig>(&arg0.id, v10).max_opening_size
                } else {
                    0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::zero()
                }
            } else {
                v5
            };
            let v11 = 0x2::dynamic_object_field::borrow_mut<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingStateKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingState>(&mut arg0.id, v0);
            if (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::is_enabled(v11)) {
                let v12 = SymbolName<T1, LONG>{dummy_field: false};
                let v13 = SymbolName<T1, SHORT>{dummy_field: false};
                let v14 = 0x2::bag::borrow<SymbolName<T1, LONG>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&arg0.symbols, v12);
                let v15 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_unrealised_funding_fee_value(v14, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::srate::zero());
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_last_update(v14);
                let v16 = 0x2::bag::borrow<SymbolName<T1, SHORT>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&arg0.symbols, v13);
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_last_update(v16);
                let v17 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::compute_oi_funding(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_opening_size(v14), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_acc_funding_rate(v14, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::srate::zero()), v15, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_opening_size(v16), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_acc_funding_rate(v16, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::srate::zero()), 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_unrealised_funding_fee_value(v16, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::srate::zero()), v7, v9, v11, arg1);
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::refresh_symbol_oi_funding(v17, 0x2::bag::borrow_mut<SymbolName<T1, LONG>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg0.symbols, v12), true);
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::refresh_symbol_oi_funding(v17, 0x2::bag::borrow_mut<SymbolName<T1, SHORT>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg0.symbols, v13), false);
                0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::set_funding_state_last_update(v11, arg1);
                return true
            };
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::set_funding_state_last_update(v11, arg1);
        };
        false
    }

    entry fun update_symbol_funding_params<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u256, arg3: u256, arg4: u128) {
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::update_funding_model_params(0x2::dynamic_object_field::borrow_mut<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingStateKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::FundingState>(&mut arg1.id, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::funding::new_funding_state_key<T1>()), arg2, arg3, arg4);
    }

    entry fun update_vault_price_config_params<T0, T1>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::admin::AdminCap, arg1: &mut Market<T0>, arg2: u64, arg3: u64) {
        check_version<T0>(arg1);
        let v0 = VaultName<T1>{dummy_field: false};
        0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::update_agg_price_config_params(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::mut_vault_price_config<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg1.vaults, v0)), arg2, arg3);
        let v1 = VaultAggPriceConfigParamsUpdated<T1>{
            max_interval         : arg2,
            max_price_confidence : arg3,
        };
        0x2::event::emit<VaultAggPriceConfigParamsUpdated<T1>>(v1);
    }

    public fun valuate_symbol<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg2: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg3: &mut SymbolsValuation) {
        abort 0
    }

    public fun valuate_symbol_v1_1<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: &mut SymbolsValuation) {
        abort 0
    }

    public fun valuate_symbol_v2<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: &mut SymbolsValuation) {
        abort 0
    }

    public fun valuate_symbol_v3<T0, T1, T2>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::FundingFeeModel, arg2: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg3: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock, arg6: &mut SymbolsValuation) {
        assert!(arg0.fun_mask & 1267650600228229401496703205376 == 0, 1);
        check_version<T0>(arg0);
        assert_valuation_update<T0>(arg0, arg3);
        let v0 = arg6.timestamp;
        let v1 = update_oi_funding<T0, T1>(arg0, v0);
        let v2 = SymbolName<T1, T2>{dummy_field: false};
        let v3 = 0x2::bag::borrow_mut<SymbolName<T1, T2>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Symbol>(&mut arg0.symbols, v2);
        let v4 = 0x1::type_name::get<SymbolName<T1, T2>>();
        assert!(!0x2::vec_set::contains<0x1::type_name::TypeName>(&arg6.handled, &v4), 8);
        let v5 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::symbol_price_config(v3);
        let v6 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::oracle_adapter::get_validated_pyth_pro_price_v2<T1>(arg2, arg3, arg4, arg5, (0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::max_interval_of(v5) as u64) * 1000);
        let v7 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::from_normalized_price(v5, &v6);
        let v8 = &mut arg0.id;
        let v9 = SymbolPriceTimestampKey<T1>{dummy_field: false};
        assert_fresh_price<SymbolPriceTimestampKey<T1>>(v8, v9, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::normalized_price_timestamp(&v6), 46);
        let v10 = if (v1) {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::valuate_symbol_after_oi_funding_update(v3)
        } else {
            0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::valuate_symbol(v3, arg1, &v7, parse_direction<T2>(), arg6.lp_supply_amount, v0)
        };
        arg6.value = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::sdecimal::add(arg6.value, v10);
        0x2::vec_set::insert<0x1::type_name::TypeName>(&mut arg6.handled, v4);
    }

    public fun valuate_vault<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg2: &0xb53b0f4174108627fbee72e2498b58d6a2714cded53fac537034c220d26302::price_info::PriceInfoObject, arg3: &mut VaultsValuation) {
        abort 0
    }

    public fun valuate_vault_v1_1<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: &mut VaultsValuation) {
        abort 0
    }

    public fun valuate_vault_v2<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg2: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg3: &0x8d97f1cd6ac663735be08d1d2b6d02a159e711586461306ce60a2b7a6a565a9e::price_info::PriceInfoObject, arg4: &mut VaultsValuation) {
        abort 0
    }

    public fun valuate_vault_v3<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::ReservingFeeModel, arg2: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg3: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock, arg6: &mut VaultsValuation) {
        assert!(arg0.fun_mask & 1237940039285380274899124224 == 0, 1);
        check_version<T0>(arg0);
        assert_valuation_update<T0>(arg0, arg3);
        let v0 = 0x1::type_name::get<VaultName<T1>>();
        assert!(!0x2::vec_map::contains<0x1::type_name::TypeName, VaultInfo>(&arg6.handled, &v0), 7);
        let v1 = VaultName<T1>{dummy_field: false};
        let v2 = 0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg0.vaults, v1);
        let (v3, v4) = collateral_price_with_ts<T1>(0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_price_config<T1>(v2), vault_rr_config<T0, T1>(arg0), arg2, arg3, arg4, arg5);
        let v5 = v3;
        let v6 = &mut arg0.id;
        let v7 = VaultPriceTimestampKey<T1>{dummy_field: false};
        assert_fresh_price<VaultPriceTimestampKey<T1>>(v6, v7, v4, 45);
        let v8 = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::valuate_vault<T1>(v2, arg1, &v5, arg6.timestamp);
        arg6.value = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(arg6.value, v8);
        arg6.total_weight = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::decimal::add(arg6.total_weight, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::vault_weight<T1>(v2));
        let v9 = VaultInfo{
            price : v5,
            value : v8,
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, VaultInfo>(&mut arg6.handled, v0, v9);
    }

    fun valuation_update_time_us<T0>(arg0: &Market<T0>) : u64 {
        let v0 = ValuationUpdateKey{dummy_field: false};
        *0x2::dynamic_field::borrow<ValuationUpdateKey, u64>(&arg0.id, v0)
    }

    public fun vault<T0, T1>(arg0: &Market<T0>) : &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1> {
        let v0 = VaultName<T1>{dummy_field: false};
        0x2::bag::borrow<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&arg0.vaults, v0)
    }

    fun vault_amount_config<T0, T1>(arg0: &Market<T0>) : 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::VaultAmountConfig> {
        let v0 = VaultAmountConfigKey<T1>{dummy_field: false};
        if (0x2::dynamic_field::exists_<VaultAmountConfigKey<T1>>(&arg0.id, v0)) {
            0x1::option::some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::VaultAmountConfig>(*0x2::dynamic_field::borrow<VaultAmountConfigKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::VaultAmountConfig>(&arg0.id, v0))
        } else {
            0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::VaultAmountConfig>()
        }
    }

    fun vault_collateral_price<T0>(arg0: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPriceConfig, arg1: 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>, arg2: &0x460fe6da5e82b6633a57cbb17bb09e61252d2db836f133f9188b2835f9d2824::core::OracleRegistry, arg3: &0x7b502c8a7bcb3915892347f11086745570e759fe9708d03c03accf4c90bbf580::update_v2::Update, arg4: &0xbc96aa8e79e0831131f00e7d9568fb40f283e6b96c2516dd99aa26b67459b60a::state::StorkState, arg5: &0x2::clock::Clock) : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::AggPrice {
        let (v0, _) = collateral_price_with_ts<T0>(arg0, arg1, arg2, arg3, arg4, arg5);
        v0
    }

    fun vault_rr_config<T0, T1>(arg0: &Market<T0>) : 0x1::option::Option<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig> {
        let v0 = VaultRRPythProKey<T1>{dummy_field: false};
        if (0x2::dynamic_field::exists_<VaultRRPythProKey<T1>>(&arg0.id, v0)) {
            0x1::option::some<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(*0x2::dynamic_field::borrow<VaultRRPythProKey<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>(&arg0.id, v0))
        } else {
            0x1::option::none<0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::RRPythProConfig>()
        }
    }

    public fun withdraw<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: VaultsValuation, arg5: SymbolsValuation, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg0.fun_mask & 8192 == 0, 1);
        let v0 = withdraw_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        let v1 = 0x2::tx_context::sender(arg6);
        pay_from_balance<T1>(0x2::coin::into_balance<T1>(v0), v1, arg6);
    }

    fun withdraw_inner<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: VaultsValuation, arg5: SymbolsValuation, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        check_lp_action<T0>(arg0, arg1, arg6, 2);
        let v0 = 10007;
        if (0x2::dynamic_field::exists_<u64>(&arg0.id, v0)) {
            let v1 = 0x2::dynamic_field::borrow<u64, u64>(&arg0.id, v0);
            assert!(arg4.timestamp * 1000000 >= *v1 && valuation_update_time_us<T0>(arg0) >= *v1, 53);
        };
        let v2 = 0x2::balance::supply_value<T0>(&arg0.lp_supply);
        let (v3, v4, v5, v6) = end_market_valuation<T0>(arg0, arg4, arg5);
        let v7 = v3;
        let v8 = 0x1::type_name::get<VaultName<T1>>();
        let (_, v10) = 0x2::vec_map::remove<0x1::type_name::TypeName, VaultInfo>(&mut v7, &v8);
        let VaultInfo {
            price : v11,
            value : v12,
        } = v10;
        let v13 = v11;
        let v14 = 0x2::balance::decrease_supply<T0>(&mut arg0.lp_supply, 0x2::coin::into_balance<T0>(arg2));
        let v15 = VaultName<T1>{dummy_field: false};
        let (v16, v17) = 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::withdraw<T1>(0x2::bag::borrow_mut<VaultName<T1>, 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::pool::Vault<T1>>(&mut arg0.vaults, v15), arg1, &v13, v14, arg3, v2, v6, v12, v5, v4, vault_amount_config<T0, T1>(arg0));
        let v18 = v16;
        let v19 = Withdrawn<T1>{
            burner          : 0x2::tx_context::sender(arg6),
            price           : 0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::agg_price::price_of(&v13),
            withdraw_amount : 0x2::balance::value<T1>(&v18),
            burn_amount     : v14,
            fee_value       : v17,
        };
        0x2::event::emit<Withdrawn<T1>>(v19);
        0x2::coin::from_balance<T1>(v18, arg6)
    }

    public fun withdraw_ptb<T0, T1>(arg0: &mut Market<T0>, arg1: &0xc44d97a4bc4e5a33ca847b72b123172c88a6328196b71414f32c3070233604b2::model::RebaseFeeModel, arg2: 0x2::coin::Coin<T0>, arg3: u64, arg4: VaultsValuation, arg5: SymbolsValuation, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert!(arg0.fun_mask & 1125899906842624 == 0, 1);
        withdraw_inner<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
    }

    // decompiled from Move bytecode v7
}

