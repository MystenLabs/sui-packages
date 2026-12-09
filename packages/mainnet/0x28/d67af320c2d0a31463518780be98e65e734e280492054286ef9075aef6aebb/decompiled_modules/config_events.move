module 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::config_events {
    struct StrikeExposureTemplateConfigUpdated has copy, drop, store {
        backing_buffer_lambda: u64,
        base_fee: u64,
        min_fee: u64,
        min_entry_probability: u64,
        max_entry_probability: u64,
        expiry_fee_window_ms: u64,
        expiry_fee_max_multiplier: u64,
        inventory_impact_max_rate: u64,
        onchain_timestamp_ms: u64,
    }

    struct FeeBandsUpdated has copy, drop, store {
        bands: vector<u64>,
        onchain_timestamp_ms: u64,
    }

    struct UnderlyingFeesUpdated has copy, drop, store {
        propbook_underlying_id: u32,
        fees: vector<u64>,
        fee_bands: vector<u64>,
        onchain_timestamp_ms: u64,
    }

    struct PricingConfigUpdated has copy, drop, store {
        use_pyth_spot_for_forward: bool,
        pyth_spot_freshness_ms: u64,
        block_scholes_price_freshness_ms: u64,
        block_scholes_svi_freshness_ms: u64,
        onchain_timestamp_ms: u64,
    }

    struct EwmaConfigUpdated has copy, drop, store {
        alpha: u64,
        z_score_threshold: u64,
        penalty_rate: u64,
        enabled: bool,
        onchain_timestamp_ms: u64,
    }

    struct PlpFeeRatesUpdated has copy, drop, store {
        plp_supply_fee_rate: u64,
        plp_withdraw_fee_rate: u64,
        onchain_timestamp_ms: u64,
    }

    struct NoTradeWindowUpdated has copy, drop, store {
        no_trade_window_ms: u64,
        onchain_timestamp_ms: u64,
    }

    struct FeeIncentiveSubsidyRateUpdated has copy, drop, store {
        fee_incentive_subsidy_rate: u64,
        onchain_timestamp_ms: u64,
    }

    struct BuilderFeeCapUpdated has copy, drop, store {
        builder_fee_cap: u64,
        onchain_timestamp_ms: u64,
    }

    struct FeeIncentiveAllocationRatesUpdated has copy, drop, store {
        fee_incentive_live_target_rate: u64,
        fee_incentive_lifetime_cap_rate: u64,
        onchain_timestamp_ms: u64,
    }

    struct TradingPausedUpdated has copy, drop, store {
        protocol_config_id: 0x2::object::ID,
        paused: bool,
    }

    struct ProtocolFrozenUpdated has copy, drop, store {
        protocol_config_id: 0x2::object::ID,
        frozen: bool,
    }

    struct SettledRedeemKeeperUpdated has copy, drop, store {
        keeper: address,
        allowed: bool,
    }

    struct FlushOperatorUpdated has copy, drop, store {
        operator: address,
        added: bool,
        onchain_timestamp_ms: u64,
    }

    struct OrderFlowUpdated has copy, drop, store {
        order_flow: 0x1::type_name::TypeName,
        enabled: bool,
        onchain_timestamp_ms: u64,
    }

    struct MarketCreated has copy, drop, store {
        expiry_market_id: 0x2::object::ID,
        pool_vault_id: 0x2::object::ID,
        propbook_underlying_id: u32,
        expiry: u64,
        tick_size: u64,
        admission_tick_size: u64,
        max_expiry_allocation: u64,
        initial_expiry_cash: u64,
        backing_buffer_lambda: u64,
        base_fee: u64,
        min_fee: u64,
        min_entry_probability: u64,
        max_entry_probability: u64,
        expiry_fee_window_ms: u64,
        expiry_fee_max_multiplier: u64,
        inventory_impact_max_rate: u64,
    }

    struct CadenceConfigUpdated has copy, drop, store {
        registry_id: 0x2::object::ID,
        propbook_underlying_id: u32,
        cadence_id: u8,
        tick_size: u64,
        admission_tick_size: u64,
        max_expiry_allocation: u64,
        initial_expiry_cash: u64,
        window_size: u64,
    }

    struct CadenceAdded has copy, drop, store {
        registry_id: 0x2::object::ID,
        cadence_id: u8,
        period_ms: u64,
    }

    struct ExpiryMarketMintPausedUpdated has copy, drop, store {
        expiry_market_id: 0x2::object::ID,
        paused: bool,
    }

    struct ReferenceTickSet has copy, drop, store {
        expiry_market_id: 0x2::object::ID,
        propbook_underlying_id: u32,
        source_timestamp_ms: u64,
        spot: u64,
        tick: u64,
        onchain_timestamp_ms: u64,
    }

    struct MarketSettled has copy, drop, store {
        expiry_market_id: 0x2::object::ID,
        propbook_underlying_id: u32,
        expiry: u64,
        settlement_price: u64,
        settlement_source: u8,
        onchain_timestamp_ms: u64,
    }

    public(friend) fun bc_upd(arg0: u64, arg1: u64) {
        let v0 = BuilderFeeCapUpdated{
            builder_fee_cap      : arg0,
            onchain_timestamp_ms : arg1,
        };
        0x2::event::emit<BuilderFeeCapUpdated>(v0);
    }

    public(friend) fun bd_upd(arg0: vector<u64>, arg1: u64) {
        let v0 = FeeBandsUpdated{
            bands                : arg0,
            onchain_timestamp_ms : arg1,
        };
        0x2::event::emit<FeeBandsUpdated>(v0);
    }

    public(friend) fun cd_add(arg0: 0x2::object::ID, arg1: u8, arg2: u64) {
        let v0 = CadenceAdded{
            registry_id : arg0,
            cadence_id  : arg1,
            period_ms   : arg2,
        };
        0x2::event::emit<CadenceAdded>(v0);
    }

    public(friend) fun cd_upd(arg0: 0x2::object::ID, arg1: u32, arg2: u8, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        let v0 = CadenceConfigUpdated{
            registry_id            : arg0,
            propbook_underlying_id : arg1,
            cadence_id             : arg2,
            tick_size              : arg3,
            admission_tick_size    : arg4,
            max_expiry_allocation  : arg5,
            initial_expiry_cash    : arg6,
            window_size            : arg7,
        };
        0x2::event::emit<CadenceConfigUpdated>(v0);
    }

    public(friend) fun fe_upd(arg0: u64, arg1: u64, arg2: u64) {
        let v0 = PlpFeeRatesUpdated{
            plp_supply_fee_rate   : arg0,
            plp_withdraw_fee_rate : arg1,
            onchain_timestamp_ms  : arg2,
        };
        0x2::event::emit<PlpFeeRatesUpdated>(v0);
    }

    public(friend) fun fl_upd(arg0: 0x1::type_name::TypeName, arg1: bool, arg2: u64) {
        let v0 = OrderFlowUpdated{
            order_flow           : arg0,
            enabled              : arg1,
            onchain_timestamp_ms : arg2,
        };
        0x2::event::emit<OrderFlowUpdated>(v0);
    }

    public(friend) fun fz_upd(arg0: 0x2::object::ID, arg1: bool) {
        let v0 = ProtocolFrozenUpdated{
            protocol_config_id : arg0,
            frozen             : arg1,
        };
        0x2::event::emit<ProtocolFrozenUpdated>(v0);
    }

    public(friend) fun mk_new(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: u32, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: &0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::StrikeExposureConfig, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64) {
        let v0 = MarketCreated{
            expiry_market_id          : arg0,
            pool_vault_id             : arg1,
            propbook_underlying_id    : arg2,
            expiry                    : arg3,
            tick_size                 : arg4,
            admission_tick_size       : arg5,
            max_expiry_allocation     : arg6,
            initial_expiry_cash       : arg7,
            backing_buffer_lambda     : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::bb_lam(arg8),
            base_fee                  : arg9,
            min_fee                   : arg10,
            min_entry_probability     : arg13,
            max_entry_probability     : arg14,
            expiry_fee_window_ms      : arg11,
            expiry_fee_max_multiplier : arg12,
            inventory_impact_max_rate : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::iim_rt(arg8),
        };
        0x2::event::emit<MarketCreated>(v0);
    }

    public(friend) fun mk_ps(arg0: 0x2::object::ID, arg1: bool) {
        let v0 = ExpiryMarketMintPausedUpdated{
            expiry_market_id : arg0,
            paused           : arg1,
        };
        0x2::event::emit<ExpiryMarketMintPausedUpdated>(v0);
    }

    public(friend) fun mk_stl(arg0: 0x2::object::ID, arg1: u32, arg2: u64, arg3: u64, arg4: u8, arg5: u64) {
        let v0 = MarketSettled{
            expiry_market_id       : arg0,
            propbook_underlying_id : arg1,
            expiry                 : arg2,
            settlement_price       : arg3,
            settlement_source      : arg4,
            onchain_timestamp_ms   : arg5,
        };
        0x2::event::emit<MarketSettled>(v0);
    }

    public(friend) fun nt_upd(arg0: u64, arg1: u64) {
        let v0 = NoTradeWindowUpdated{
            no_trade_window_ms   : arg0,
            onchain_timestamp_ms : arg1,
        };
        0x2::event::emit<NoTradeWindowUpdated>(v0);
    }

    public(friend) fun op_upd(arg0: address, arg1: bool, arg2: u64) {
        let v0 = FlushOperatorUpdated{
            operator             : arg0,
            added                : arg1,
            onchain_timestamp_ms : arg2,
        };
        0x2::event::emit<FlushOperatorUpdated>(v0);
    }

    public(friend) fun pr_upd(arg0: &0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing_config::PricingConfig, arg1: u64) {
        let v0 = PricingConfigUpdated{
            use_pyth_spot_for_forward        : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing_config::py_fwd(arg0),
            pyth_spot_freshness_ms           : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing_config::py_age(arg0),
            block_scholes_price_freshness_ms : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing_config::bs_age(arg0),
            block_scholes_svi_freshness_ms   : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::pricing_config::sv_age(arg0),
            onchain_timestamp_ms             : arg1,
        };
        0x2::event::emit<PricingConfigUpdated>(v0);
    }

    public(friend) fun ps_upd(arg0: 0x2::object::ID, arg1: bool) {
        let v0 = TradingPausedUpdated{
            protocol_config_id : arg0,
            paused             : arg1,
        };
        0x2::event::emit<TradingPausedUpdated>(v0);
    }

    public(friend) fun rf_set(arg0: 0x2::object::ID, arg1: u32, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = ReferenceTickSet{
            expiry_market_id       : arg0,
            propbook_underlying_id : arg1,
            source_timestamp_ms    : arg2,
            spot                   : arg3,
            tick                   : arg4,
            onchain_timestamp_ms   : arg5,
        };
        0x2::event::emit<ReferenceTickSet>(v0);
    }

    public(friend) fun rt_upd(arg0: u64, arg1: u64, arg2: u64) {
        let v0 = FeeIncentiveAllocationRatesUpdated{
            fee_incentive_live_target_rate  : arg0,
            fee_incentive_lifetime_cap_rate : arg1,
            onchain_timestamp_ms            : arg2,
        };
        0x2::event::emit<FeeIncentiveAllocationRatesUpdated>(v0);
    }

    public(friend) fun sb_upd(arg0: u64, arg1: u64) {
        let v0 = FeeIncentiveSubsidyRateUpdated{
            fee_incentive_subsidy_rate : arg0,
            onchain_timestamp_ms       : arg1,
        };
        0x2::event::emit<FeeIncentiveSubsidyRateUpdated>(v0);
    }

    public(friend) fun se_upd(arg0: &0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::StrikeExposureConfig, arg1: u64) {
        let v0 = StrikeExposureTemplateConfigUpdated{
            backing_buffer_lambda     : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::bb_lam(arg0),
            base_fee                  : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::base_fee(arg0),
            min_fee                   : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::min_fee(arg0),
            min_entry_probability     : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::mn_prb(arg0),
            max_entry_probability     : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::mx_prb(arg0),
            expiry_fee_window_ms      : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::efw_ms(arg0),
            expiry_fee_max_multiplier : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::efm_ml(arg0),
            inventory_impact_max_rate : 0x89aea622e7bb3bdd598bde87dde40ee31c9eed4971b9546e23ec83de3c48bbba::strike_exposure_config::iim_rt(arg0),
            onchain_timestamp_ms      : arg1,
        };
        0x2::event::emit<StrikeExposureTemplateConfigUpdated>(v0);
    }

    public(friend) fun uf_upd(arg0: u32, arg1: vector<u64>, arg2: vector<u64>, arg3: u64) {
        let v0 = UnderlyingFeesUpdated{
            propbook_underlying_id : arg0,
            fees                   : arg1,
            fee_bands              : arg2,
            onchain_timestamp_ms   : arg3,
        };
        0x2::event::emit<UnderlyingFeesUpdated>(v0);
    }

    // decompiled from Move bytecode v7
}

