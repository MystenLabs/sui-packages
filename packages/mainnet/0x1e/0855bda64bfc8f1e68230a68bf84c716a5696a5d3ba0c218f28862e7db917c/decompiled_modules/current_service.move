module 0x1e0855bda64bfc8f1e68230a68bf84c716a5696a5d3ba0c218f28862e7db917c::current_service {
    struct ServiceCreated has copy, drop {
        service_id: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        market_id: 0x2::object::ID,
        price_feed_id: 0x2::object::ID,
        platform_fee_bps: u64,
        strategy_fee_bps: u64,
        deposit_cap: u64,
        loss_pause_bps: u64,
        swap_slippage_bps: u64,
        dust_value_usd: u256,
        depeg_band_bps: u64,
        borrowing_enabled: bool,
        peak_exchange_rate: u256,
        timestamp_ms: u64,
    }

    struct BucketCreated has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        obligation_id: 0x2::object::ID,
        strategist_max_bps: 0x1::option::Option<u64>,
        timestamp_ms: u64,
    }

    struct Deposited has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        amount: u64,
        shares_minted: u64,
        user_shares: u64,
        principal_added: u64,
        user_principal: u64,
        bucket_shares: u64,
        dead_shares: u64,
        bucket_ctokens: u64,
        supply: u64,
        equity: u64,
        total_ctokens: u64,
        timestamp_ms: u64,
        depositor: address,
    }

    struct RebalanceDeposit has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        amount: u64,
        shares_minted: u64,
        user_shares: u64,
        principal_added: u64,
        user_principal: u64,
        bucket_shares: u64,
        dead_shares: u64,
        bucket_ctokens: u64,
        supply: u64,
        equity: u64,
        total_ctokens: u64,
        timestamp_ms: u64,
    }

    struct Withdrawn has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        shares_burned: u64,
        amount: u64,
        ctokens_redeemed: u64,
        principal_removed: u64,
        user_shares: u64,
        user_principal: u64,
        bucket_shares: u64,
        bucket_ctokens: u64,
        supply: u64,
        equity: u64,
        total_ctokens: u64,
        timestamp_ms: u64,
        withdrawer: address,
    }

    struct RebalanceWithdrawal has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        shares_burned: u64,
        amount: u64,
        ctokens_redeemed: u64,
        principal_removed: u64,
        user_shares: u64,
        user_principal: u64,
        bucket_shares: u64,
        bucket_ctokens: u64,
        supply: u64,
        equity: u64,
        total_ctokens: u64,
        timestamp_ms: u64,
    }

    struct RebalanceRefreshed has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        value: u64,
        user_shares: u64,
        bucket_shares: u64,
        supply: u64,
        debt: u64,
        ratio_bps: u64,
        equity: u64,
        p_t: u128,
        p_b: u128,
        peak_exchange_rate: u256,
        timestamp_ms: u64,
    }

    struct FeesBooked has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        gain: u64,
        fee: u64,
        strategy_fee: u64,
        protocol_fee: u64,
        strategy_fee_owed: u64,
        protocol_fee_owed: u64,
        last_fee_rate: u128,
        timestamp_ms: u64,
    }

    struct StrategyFeesCollected has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        amount: u64,
        ctokens_redeemed: u64,
        strategy_fee_owed: u64,
        returned_to_holders: u64,
        total_ctokens: u64,
        timestamp_ms: u64,
        collector: address,
    }

    struct ProtocolFeesCollected has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        amount: u64,
        ctokens_redeemed: u64,
        protocol_fee_owed: u64,
        returned_to_holders: u64,
        total_ctokens: u64,
        timestamp_ms: u64,
        collector: address,
    }

    struct FeeBpsUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_platform_bps: u64,
        new_platform_bps: u64,
        old_strategy_bps: u64,
        new_strategy_bps: u64,
        timestamp_ms: u64,
    }

    struct RewardEntryAdded has copy, drop {
        service_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        side: u8,
        reward_index: u64,
        reward_coin: 0x1::type_name::TypeName,
        end_ms: u64,
        keep: bool,
        replaced: bool,
        timestamp_ms: u64,
    }

    struct RewardEntryRemoved has copy, drop {
        service_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        side: u8,
        reward_index: u64,
        timestamp_ms: u64,
    }

    struct RewardProgramClaimed has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        side: u8,
        reward_index: u64,
        reward_coin: 0x1::type_name::TypeName,
        amount: u64,
        price: u128,
        dust_added: u64,
        parked: bool,
        dust_total: u64,
        kept: bool,
        kept_total: u64,
        timestamp_ms: u64,
    }

    struct DustValueUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_value: u256,
        new_value: u256,
        timestamp_ms: u64,
    }

    struct RewardsCompounded has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        claimed_value: u256,
        amount: u64,
        price: u128,
        ctokens_minted: u64,
        bucket_ctokens: u64,
        supply: u64,
        debt: u64,
        p_b: u128,
        equity: u64,
        total_ctokens: u64,
        peak_exchange_rate: u256,
        timestamp_ms: u64,
        caller: address,
    }

    struct ServicePaused has copy, drop {
        service_id: 0x2::object::ID,
        automatic: bool,
        rate: u256,
        peak_exchange_rate: u256,
        loss_pause_bps: u64,
        timestamp_ms: u64,
    }

    struct ServiceUnpaused has copy, drop {
        service_id: 0x2::object::ID,
        old_peak_exchange_rate: u256,
        peak_exchange_rate: u256,
        timestamp_ms: u64,
    }

    struct BucketDepositsPaused has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        paused: bool,
        actor: u8,
        caller: address,
        timestamp_ms: u64,
    }

    struct EmergencyExited has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        actor: u8,
        caller: address,
        ctokens_redeemed: u64,
        amount: u64,
        reserve: u64,
        equity: u64,
        strategy_fee_owed: u64,
        protocol_fee_owed: u64,
        total_ctokens: u64,
        peak_exchange_rate: u256,
        timestamp_ms: u64,
    }

    struct BucketResumed has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        actor: u8,
        caller: address,
        amount: u64,
        ctokens_minted: u64,
        bucket_ctokens: u64,
        total_ctokens: u64,
        peak_exchange_rate: u256,
        timestamp_ms: u64,
    }

    struct LossSettingsUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_pause_bps: u64,
        new_pause_bps: u64,
        timestamp_ms: u64,
    }

    struct SwapSlippageUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_bps: u64,
        new_bps: u64,
        timestamp_ms: u64,
    }

    struct DepositCapUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_cap: u64,
        new_cap: u64,
        timestamp_ms: u64,
    }

    struct BorrowTableUpdated has copy, drop {
        service_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        old_max_bps: 0x1::option::Option<u64>,
        new_max_bps: u64,
        old_min_debt: 0x1::option::Option<u64>,
        new_min_debt: u64,
        timestamp_ms: u64,
    }

    struct DepegBandUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_bps: u64,
        new_bps: u64,
        timestamp_ms: u64,
    }

    struct BorrowingSwitched has copy, drop {
        service_id: 0x2::object::ID,
        old_enabled: bool,
        new_enabled: bool,
        timestamp_ms: u64,
    }

    struct PriceFeedUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_feed_id: 0x2::object::ID,
        new_feed_id: 0x2::object::ID,
        timestamp_ms: u64,
    }

    struct TargetSet has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        old_target_bps: u64,
        new_target_bps: u64,
        borrow_coin: 0x1::option::Option<0x1::type_name::TypeName>,
        limit_bps: u64,
        setter: u8,
        caller: address,
        timestamp_ms: u64,
    }

    struct BorrowCoinSet has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        old_coin: 0x1::option::Option<0x1::type_name::TypeName>,
        new_coin: 0x1::type_name::TypeName,
        timestamp_ms: u64,
    }

    struct StrategistMaxLowered has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        old_max_bps: 0x1::option::Option<u64>,
        new_max_bps: u64,
        timestamp_ms: u64,
    }

    struct LeverageMoved has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        kind: u8,
        target_bps: u64,
        ratio_before: u64,
        ratio_after: u64,
        equity_before: u64,
        equity: u64,
        supply: u64,
        debt: u64,
        borrow_coin: 0x1::option::Option<0x1::type_name::TypeName>,
        bucket_ctokens: u64,
        total_ctokens: u64,
        swap_out_value: u256,
        swap_in_value: u256,
        p_t: u128,
        p_b: u128,
        peak_exchange_rate: u256,
        caller: address,
        timestamp_ms: u64,
    }

    struct ServiceUpdated<phantom T0> has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        shares: u64,
        dead_shares: u64,
        bucket_ctokens: u64,
        supply: u64,
        debt: u64,
        ratio_bps: 0x1::option::Option<u64>,
        equity: 0x1::option::Option<u64>,
        strategy_fee_owed: u64,
        protocol_fee_owed: u64,
        reserve: u64,
        in_emergency: bool,
        deposits_paused: bool,
        is_paused: bool,
        peak_exchange_rate: u256,
        total_ctokens: u64,
        timestamp_ms: u64,
    }

    struct LeveragePotato<phantom T0> {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        kind: u8,
        position_cap_id: 0x1::option::Option<0x2::object::ID>,
        shares_in: u64,
        deposited: u64,
        equity_before: u64,
        shares_before: u64,
        ratio_before: u64,
        debt_before: u64,
        supply_before: u64,
        debt_due: u64,
        reserve: u64,
        debt_moved: u64,
        rate_before: u256,
        ctokens_before: u64,
        borrow_coin: 0x1::option::Option<0x1::type_name::TypeName>,
        p_t: u128,
        p_b: u128,
        swap_out_value: u256,
        swap_in_value: u256,
        price_gap_bps: u256,
        held: 0x2::balance::Balance<T0>,
    }

    struct BucketValue has copy, drop {
        supply: u64,
        debt: u64,
        ratio_bps: u64,
        equity: u64,
    }

    struct Service<phantom T0> has key {
        id: 0x2::object::UID,
        version: u64,
        service_cap: 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::ServiceCap,
        market_id: 0x2::object::ID,
        buckets: 0x2::object_table::ObjectTable<0x2::object::ID, Bucket<T0>>,
        borrow_table: 0x2::vec_map::VecMap<0x1::type_name::TypeName, BorrowCoin>,
        swap_slippage_bps: u64,
        dust_value_usd: u256,
        depeg_band_bps: u64,
        borrowing_enabled: bool,
        price_feed_id: 0x2::object::ID,
        reward_list: 0x2::vec_map::VecMap<RewardKey, RewardEntry>,
        total_ctokens: u64,
        platform_fee_bps: u64,
        strategy_fee_bps: u64,
        deposit_cap: u64,
        peak_exchange_rate: u256,
        loss_pause_bps: u64,
        is_paused: bool,
    }

    struct Bucket<phantom T0> has store, key {
        id: 0x2::object::UID,
        strategy_id: 0x2::object::ID,
        position: 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::ObligationOwnerCap,
        borrow_coin: 0x1::option::Option<0x1::type_name::TypeName>,
        target_bps: u64,
        strategist_max_bps: 0x1::option::Option<u64>,
        shares: u64,
        dead_shares: u64,
        users: 0x2::table::Table<0x2::object::ID, UserRecord>,
        last_fee_rate: u128,
        reserve: 0x2::balance::Balance<T0>,
        in_emergency: bool,
        strategy_fee_owed: u64,
        protocol_fee_owed: u64,
        last_claimed: 0x2::vec_map::VecMap<RewardKey, u64>,
        reward_dust: 0x2::bag::Bag,
        kept_rewards: 0x2::bag::Bag,
        locked: bool,
        deposits_paused: bool,
        snapshot: BucketSnapshot,
    }

    struct BucketSnapshot has copy, drop, store {
        ctokens: u64,
        supply: u64,
        debt: u64,
        borrow_index: u256,
        timestamp_ms: u64,
    }

    struct UserRecord has store {
        shares: u64,
        principal: u64,
    }

    struct RewardKey has copy, drop, store {
        coin: 0x1::type_name::TypeName,
        side: u8,
        reward_index: u64,
    }

    struct BorrowCoin has copy, drop, store {
        max_bps: u64,
        min_debt: u64,
    }

    struct RewardEntry has copy, drop, store {
        reward_coin: 0x1::type_name::TypeName,
        end_ms: u64,
        keep: bool,
    }

    struct ClaimPotato<phantom T0> {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        claimed_value: u256,
    }

    public fun add_reward_entry<T0, T1, T2>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u8, arg3: u64, arg4: u64, arg5: bool, arg6: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 == 0 || arg2 == 1, 6023);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        let v1 = 0x1::type_name::with_defining_ids<T2>();
        let v2 = RewardKey{
            coin         : v0,
            side         : arg2,
            reward_index : arg3,
        };
        let v3 = 0x2::vec_map::contains<RewardKey, RewardEntry>(&arg1.reward_list, &v2);
        if (v3) {
            let (_, _) = 0x2::vec_map::remove<RewardKey, RewardEntry>(&mut arg1.reward_list, &v2);
        };
        let v6 = RewardEntry{
            reward_coin : v1,
            end_ms      : arg4,
            keep        : arg5,
        };
        0x2::vec_map::insert<RewardKey, RewardEntry>(&mut arg1.reward_list, v2, v6);
        let v7 = RewardEntryAdded{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            coin         : v0,
            side         : arg2,
            reward_index : arg3,
            reward_coin  : v1,
            end_ms       : arg4,
            keep         : arg5,
            replaced     : v3,
            timestamp_ms : 0x2::clock::timestamp_ms(arg6),
        };
        0x2::event::emit<RewardEntryAdded>(v7);
    }

    public fun admin_lower_target<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg1);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg2), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, arg2);
        assert!(arg3 <= v0.target_bps, 6004);
        let v1 = limit_bps<T0>(&arg1.borrow_table, v0);
        store_target<T0>(v0, 0x2::object::id<Service<T0>>(arg1), arg3, v1, 2, arg4, arg5);
    }

    fun applies<T0>(arg0: &Bucket<T0>, arg1: &RewardKey, arg2: 0x1::type_name::TypeName, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) : bool {
        if (arg1.side == 0) {
            return arg1.coin == arg2
        };
        if (arg0.borrow_coin == 0x1::option::some<0x1::type_name::TypeName>(arg1.coin)) {
            let v1 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::debt_types<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::borrow_obligation<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg3, 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::id(&arg0.position)));
            0x1::vector::contains<0x1::type_name::TypeName>(&v1, &arg1.coin)
        } else {
            false
        }
    }

    fun assert_can_borrow<T0>(arg0: &Service<T0>, arg1: u256) {
        assert!(can_borrow<T0>(arg0, arg1), 6005);
    }

    fun assert_market<T0>(arg0: &Service<T0>, arg1: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) {
        assert!(0x2::object::id<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>>(arg1) == arg0.market_id, 6001);
    }

    fun assert_no_debt<T0>(arg0: &Bucket<T0>, arg1: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) {
        assert!(!has_debt<T0>(arg0, arg1), 6027);
    }

    fun assert_potato<T0>(arg0: &Service<T0>, arg1: &LeveragePotato<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) {
        assert_version<T0>(arg0);
        assert!(arg1.service_id == 0x2::object::id<Service<T0>>(arg0), 6026);
        assert_market<T0>(arg0, arg2);
        assert!(0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1.strategy_id).borrow_coin == arg1.borrow_coin, 6006);
    }

    fun assert_rebalance<T0>(arg0: &LeveragePotato<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato) {
        assert!(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg1) == arg0.strategy_id && 0x1::option::some<0x2::object::ID>(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg1)) == arg0.position_cap_id, 6029);
    }

    fun assert_rewards_claimed<T0>(arg0: &Bucket<T0>, arg1: &0x2::vec_map::VecMap<RewardKey, RewardEntry>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg3: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg3);
        let v1 = 0;
        while (v1 < 0x2::vec_map::length<RewardKey, RewardEntry>(arg1)) {
            let (v2, v3) = 0x2::vec_map::get_entry_by_idx<RewardKey, RewardEntry>(arg1, v1);
            if (v3.end_ms > v0 && applies<T0>(arg0, v2, 0x1::type_name::with_defining_ids<T0>(), arg2)) {
                assert!(0x2::vec_map::contains<RewardKey, u64>(&arg0.last_claimed, v2) && *0x2::vec_map::get<RewardKey, u64>(&arg0.last_claimed, v2) == v0, 6016);
            };
            v1 = v1 + 1;
        };
    }

    fun assert_step<T0>(arg0: &Service<T0>, arg1: &LeveragePotato<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) {
        assert!(arg1.p_t > 0, 6024);
        assert_potato<T0>(arg0, arg1, arg2);
    }

    fun assert_version<T0>(arg0: &Service<T0>) {
        assert!(arg0.version <= 1, 6000);
    }

    fun book_fees<T0>(arg0: &mut Bucket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock) : u64 {
        let v0 = arg0.shares;
        if (v0 == 0) {
            return arg4
        };
        let v1 = (arg4 as u128) * 1000000000000000000 / (v0 as u128);
        if (v1 <= arg0.last_fee_rate) {
            return arg4
        };
        let v2 = ((((v1 - arg0.last_fee_rate) as u256) * (v0 as u256) / (1000000000000000000 as u256)) as u64);
        let v3 = shares_value(v2, arg2, 10000);
        let v4 = shares_value(v3, arg3, 10000);
        let v5 = v3 - v4;
        arg0.strategy_fee_owed = arg0.strategy_fee_owed + v4;
        arg0.protocol_fee_owed = arg0.protocol_fee_owed + v5;
        let v6 = arg4 - v3;
        arg0.last_fee_rate = (v6 as u128) * 1000000000000000000 / (v0 as u128);
        let v7 = FeesBooked{
            service_id        : arg1,
            strategy_id       : arg0.strategy_id,
            bucket_id         : 0x2::object::id<Bucket<T0>>(arg0),
            gain              : v2,
            fee               : v3,
            strategy_fee      : v4,
            protocol_fee      : v5,
            strategy_fee_owed : arg0.strategy_fee_owed,
            protocol_fee_owed : arg0.protocol_fee_owed,
            last_fee_rate     : arg0.last_fee_rate,
            timestamp_ms      : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<FeesBooked>(v7);
        v6
    }

    fun borrow_index_now(arg0: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg1: 0x1::type_name::TypeName, arg2: &0x2::clock::Clock) : u256 {
        let v0 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_query::get_asset_market_rates<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg0, arg1, arg2);
        decimal_value(*0x1::vector::borrow<0xf01bf3d01c8f50247fdf597e3f565b865e00b4a20a01b353d44d71c993f36e9a::float::Decimal>(&v0, 1))
    }

    public fun borrow_step<T0, T1>(arg0: &mut LeveragePotato<T0>, arg1: &Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg3: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg5: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_step<T0>(arg1, arg0, arg3);
        assert!(arg0.kind == 2 || is_deposit(arg0.kind), 6024);
        assert_can_borrow<T0>(arg1, arg0.price_gap_bps);
        assert!(arg0.borrow_coin == 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_defining_ids<T1>()), 6006);
        let v0 = arg6;
        if (is_deposit(arg0.kind)) {
            let v1 = 0x1::u64::min(arg6, arg0.debt_due - arg0.debt_moved);
            v0 = v1;
            if (v1 == 0) {
                return 0x2::coin::zero<T1>(arg8)
            };
            arg0.debt_moved = arg0.debt_moved + v1;
        };
        let v2 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id);
        arg0.swap_out_value = arg0.swap_out_value + (0x1::u64::max(v0, debt<T0>(v2, arg3, arg7) - debt<T0>(v2, arg3, arg7)) as u256) * (arg0.p_b as u256);
        0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::borrow::borrow<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T1>(arg2, &v2.position, arg3, arg4, v0, arg5, arg7, arg8)
    }

    fun bucket_value<T0>(arg0: &Bucket<T0>, arg1: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg2: &0x2::clock::Clock, arg3: u128, arg4: u128, arg5: u64) : BucketValue {
        levered_value(supply_value(ctokens<T0>(arg0, arg1) - arg5, exchange_rate<T0>(arg1)) + 0x2::balance::value<T0>(&arg0.reserve), debt<T0>(arg0, arg1, arg2), owed<T0>(arg0), arg3, arg4)
    }

    fun can_borrow<T0>(arg0: &Service<T0>, arg1: u256) : bool {
        if (arg0.borrowing_enabled) {
            if (!arg0.is_paused) {
                arg1 <= (arg0.depeg_band_bps as u256)
            } else {
                false
            }
        } else {
            false
        }
    }

    fun check_rate<T0>(arg0: &mut Service<T0>, arg1: u256, arg2: &0x2::clock::Clock) {
        let v0 = arg0.peak_exchange_rate;
        if (arg1 > v0) {
            arg0.peak_exchange_rate = arg1;
        } else if (!arg0.is_paused && (v0 - arg1) * (10000 as u256) > (arg0.loss_pause_bps as u256) * v0) {
            arg0.is_paused = true;
            let v1 = ServicePaused{
                service_id         : 0x2::object::id<Service<T0>>(arg0),
                automatic          : true,
                rate               : arg1,
                peak_exchange_rate : v0,
                loss_pause_bps     : arg0.loss_pause_bps,
                timestamp_ms       : 0x2::clock::timestamp_ms(arg2),
            };
            0x2::event::emit<ServicePaused>(v1);
        };
    }

    public fun claim_program<T0, T1, T2>(arg0: &mut ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: u8, arg6: u64, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg8: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        assert_version<T0>(arg1);
        let v0 = 0x2::object::id<Service<T0>>(arg1);
        assert!(arg0.service_id == v0, 6026);
        assert_market<T0>(arg1, arg8);
        assert!(0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3) == arg1.price_feed_id, 6002);
        let v1 = 0x1::type_name::with_defining_ids<T1>();
        let v2 = RewardKey{
            coin         : v1,
            side         : arg5,
            reward_index : arg6,
        };
        assert!(0x2::vec_map::contains<RewardKey, RewardEntry>(&arg1.reward_list, &v2), 6017);
        let v3 = *0x2::vec_map::get<RewardKey, RewardEntry>(&arg1.reward_list, &v2);
        let v4 = 0x1::type_name::with_defining_ids<T2>();
        assert!(v3.reward_coin == v4, 6017);
        let v5 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, arg0.strategy_id);
        assert!(applies<T0>(v5, &v2, 0x1::type_name::with_defining_ids<T0>(), arg8), 6018);
        let v6 = 0x2::clock::timestamp_ms(arg9);
        if (0x2::vec_map::contains<RewardKey, u64>(&v5.last_claimed, &v2)) {
            let v7 = 0x2::vec_map::get_mut<RewardKey, u64>(&mut v5.last_claimed, &v2);
            assert!(*v7 < v3.end_ms, 6025);
            *v7 = v6;
        } else {
            0x2::vec_map::insert<RewardKey, u64>(&mut v5.last_claimed, v2, v6);
        };
        let v8 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::liquidity_mining::claim_reward_as_coin<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T1, T2>(arg7, arg8, &v5.position, arg5, arg6, arg9, arg10);
        let v9 = 0x2::coin::value<T2>(&v8);
        let (v10, v11, v12, v13, v14) = if (v3.keep) {
            let v15 = if (0x2::bag::contains<0x1::type_name::TypeName>(&v5.kept_rewards, v4)) {
                0x2::balance::join<T2>(0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T2>>(&mut v5.kept_rewards, v4), 0x2::balance::withdraw_all<T2>(0x2::coin::balance_mut<T2>(&mut v8)))
            } else {
                0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T2>>(&mut v5.kept_rewards, v4, 0x2::balance::withdraw_all<T2>(0x2::coin::balance_mut<T2>(&mut v8)));
                v9
            };
            (0, 0, false, 0, v15)
        } else {
            let v16 = 0;
            if (0x2::bag::contains<0x1::type_name::TypeName>(&v5.reward_dust, v4)) {
                let v17 = 0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T2>>(&mut v5.reward_dust, v4);
                v16 = 0x2::balance::value<T2>(&v17);
                0x2::balance::join<T2>(0x2::coin::balance_mut<T2>(&mut v8), v17);
            };
            let v18 = 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg2, v4, arg4, arg9);
            let v19 = 0x2::coin::value<T2>(&v8);
            let v20 = (v19 as u256) * (v18 as u256);
            let v21 = v20 < arg1.dust_value_usd;
            let v22 = if (v21) {
                if (v19 > 0) {
                    0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T2>>(&mut v5.reward_dust, v4, 0x2::balance::withdraw_all<T2>(0x2::coin::balance_mut<T2>(&mut v8)));
                };
                v19
            } else {
                arg0.claimed_value = arg0.claimed_value + v20;
                0
            };
            (v18, v16, v21, v22, 0)
        };
        let v23 = RewardProgramClaimed{
            service_id   : v0,
            strategy_id  : arg0.strategy_id,
            bucket_id    : 0x2::object::id<Bucket<T0>>(v5),
            coin         : v1,
            side         : arg5,
            reward_index : arg6,
            reward_coin  : v4,
            amount       : v9,
            price        : v10,
            dust_added   : v11,
            parked       : v12,
            dust_total   : v13,
            kept         : v3.keep,
            kept_total   : v14,
            timestamp_ms : v6,
        };
        0x2::event::emit<RewardProgramClaimed>(v23);
        v8
    }

    fun close<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: BucketValue, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, u64) {
        let LeveragePotato {
            service_id      : v0,
            strategy_id     : v1,
            kind            : v2,
            position_cap_id : _,
            shares_in       : _,
            deposited       : _,
            equity_before   : v6,
            shares_before   : _,
            ratio_before    : v8,
            debt_before     : v9,
            supply_before   : v10,
            debt_due        : v11,
            reserve         : v12,
            debt_moved      : _,
            rate_before     : _,
            ctokens_before  : _,
            borrow_coin     : _,
            p_t             : v17,
            p_b             : v18,
            swap_out_value  : v19,
            swap_in_value   : v20,
            price_gap_bps   : _,
            held            : v22,
        } = arg0;
        let v23 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v1);
        v23.locked = false;
        let v24 = v23.target_bps;
        if (v2 == 2) {
            let v25 = if (arg2.ratio_bps > v24) {
                arg2.ratio_bps - v24
            } else {
                v24 - arg2.ratio_bps
            };
            assert!(v25 <= 50, 6009);
            assert!(arg2.ratio_bps <= limit_bps<T0>(&arg1.borrow_table, v23) || arg2.ratio_bps < v8, 6004);
        } else if (is_exit(v2)) {
            assert!(arg2.debt + v11 <= v9, 6031);
        } else {
            assert!(arg2.debt >= v9 + v11, 6031);
            if (v9 > 0) {
                let v26 = owed<T0>(v23);
                let v27 = (net_supply(v10, v26) as u256);
                let v28 = (net_supply(arg2.supply, v26) as u256);
                let v29 = (2 as u256) * v27;
                assert!((arg2.debt as u256) * v27 <= (v9 as u256) * v28 + v29, 6032);
                let v30 = 2 * (v12 as u256);
                let v31 = if (v28 > v30) {
                    v28 - v30
                } else {
                    0
                };
                assert!(v31 * (v9 as u256) <= (arg2.debt as u256) * v27 + v29, 6033);
            } else if (v11 > 0) {
                assert!(arg2.ratio_bps <= v24 + 1, 6032);
            };
        };
        let v32 = if (is_deposit(v2)) {
            arg2.equity
        } else {
            book_fees<T0>(v23, v0, arg1.platform_fee_bps, arg1.strategy_fee_bps, arg2.equity, arg4)
        };
        let v33 = LeverageMoved{
            service_id         : v0,
            strategy_id        : v1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(v23),
            kind               : v2,
            target_bps         : v24,
            ratio_before       : v8,
            ratio_after        : arg2.ratio_bps,
            equity_before      : v6,
            equity             : v32,
            supply             : arg2.supply,
            debt               : arg2.debt,
            borrow_coin        : v23.borrow_coin,
            bucket_ctokens     : ctokens<T0>(v23, arg3),
            total_ctokens      : arg1.total_ctokens,
            swap_out_value     : v19,
            swap_in_value      : v20,
            p_t                : v17,
            p_b                : v18,
            peak_exchange_rate : arg1.peak_exchange_rate,
            caller             : 0x2::tx_context::sender(arg5),
            timestamp_ms       : 0x2::clock::timestamp_ms(arg4),
        };
        0x2::event::emit<LeverageMoved>(v33);
        emit_updated<T0>(arg1, v1, v17, v18, arg3, arg4);
        (v22, v32)
    }

    public fun collect_protocol_fees<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg6: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let (v0, v1, v2, v3, v4) = redeem_owed<T0>(arg1, arg2, false, arg3, arg4, arg5, arg6, arg7, arg8);
        let v5 = v0;
        let v6 = ProtocolFeesCollected{
            service_id          : 0x2::object::id<Service<T0>>(arg1),
            strategy_id         : arg2,
            bucket_id           : v4,
            amount              : 0x2::coin::value<T0>(&v5),
            ctokens_redeemed    : v1,
            protocol_fee_owed   : v2,
            returned_to_holders : v3,
            total_ctokens       : arg1.total_ctokens,
            timestamp_ms        : 0x2::clock::timestamp_ms(arg7),
            collector           : 0x2::tx_context::sender(arg8),
        };
        0x2::event::emit<ProtocolFeesCollected>(v6);
        v5
    }

    public fun collect_strategy_fees<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        let (v0, v1, v2, v3, v4) = redeem_owed<T0>(arg0, arg3, true, arg4, arg5, arg6, arg7, arg8, arg9);
        let v5 = v0;
        let v6 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
        if (v6.shares == v6.dead_shares && v2 == 0) {
            0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::remove_active_service(&arg0.service_cap, arg1, arg3, arg8);
        };
        let v7 = StrategyFeesCollected{
            service_id          : 0x2::object::id<Service<T0>>(arg0),
            strategy_id         : arg3,
            bucket_id           : v4,
            amount              : 0x2::coin::value<T0>(&v5),
            ctokens_redeemed    : v1,
            strategy_fee_owed   : v2,
            returned_to_holders : v3,
            total_ctokens       : arg0.total_ctokens,
            timestamp_ms        : 0x2::clock::timestamp_ms(arg8),
            collector           : 0x2::tx_context::sender(arg9),
        };
        0x2::event::emit<StrategyFeesCollected>(v7);
        v5
    }

    public fun create_service<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 <= 10000, 6023);
        assert!(arg5 <= 10000, 6023);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = exchange_rate<T0>(arg2);
        let v2 = 0x2::object::new(arg7);
        let v3 = 0x2::object::uid_to_inner(&v2);
        let v4 = 0x1::vector::empty<0x1::type_name::TypeName>();
        0x1::vector::push_back<0x1::type_name::TypeName>(&mut v4, v0);
        let v5 = Service<T0>{
            id                 : v2,
            version            : 1,
            service_cap        : 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::create_service_cap(arg0, arg1, v3, v4, arg6, arg7),
            market_id          : 0x2::object::id<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>>(arg2),
            buckets            : 0x2::object_table::new<0x2::object::ID, Bucket<T0>>(arg7),
            borrow_table       : 0x2::vec_map::empty<0x1::type_name::TypeName, BorrowCoin>(),
            swap_slippage_bps  : 0,
            dust_value_usd     : 0,
            depeg_band_bps     : 0,
            borrowing_enabled  : false,
            price_feed_id      : 0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3),
            reward_list        : 0x2::vec_map::empty<RewardKey, RewardEntry>(),
            total_ctokens      : 0,
            platform_fee_bps   : arg4,
            strategy_fee_bps   : arg5,
            deposit_cap        : 18446744073709551615,
            peak_exchange_rate : v1,
            loss_pause_bps     : 50,
            is_paused          : false,
        };
        let v6 = ServiceCreated{
            service_id         : v3,
            coin_type          : v0,
            market_id          : v5.market_id,
            price_feed_id      : v5.price_feed_id,
            platform_fee_bps   : arg4,
            strategy_fee_bps   : arg5,
            deposit_cap        : v5.deposit_cap,
            loss_pause_bps     : v5.loss_pause_bps,
            swap_slippage_bps  : v5.swap_slippage_bps,
            dust_value_usd     : v5.dust_value_usd,
            depeg_band_bps     : v5.depeg_band_bps,
            borrowing_enabled  : v5.borrowing_enabled,
            peak_exchange_rate : v1,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg6),
        };
        0x2::event::emit<ServiceCreated>(v6);
        0x2::transfer::share_object<Service<T0>>(v5);
    }

    fun ctokens<T0>(arg0: &Bucket<T0>, arg1: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) : u64 {
        0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::ctoken_amount_by_coin<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::borrow_obligation<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg1, 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::id(&arg0.position)), 0x1::type_name::with_defining_ids<T0>())
    }

    fun ctokens_for(arg0: u64, arg1: u256) : u64 {
        (((arg0 as u256) * 1000000000000000000 / arg1) as u64)
    }

    fun debt<T0>(arg0: &Bucket<T0>, arg1: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg2: &0x2::clock::Clock) : u64 {
        if (0x1::option::is_none<0x1::type_name::TypeName>(&arg0.borrow_coin)) {
            return 0
        };
        let v0 = *0x1::option::borrow<0x1::type_name::TypeName>(&arg0.borrow_coin);
        let v1 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::borrow_obligation<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg1, 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::id(&arg0.position));
        let v2 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::debt_types<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(v1);
        if (!0x1::vector::contains<0x1::type_name::TypeName>(&v2, &v0)) {
            return 0
        };
        let v3 = 0x2::bcs::new(0x2::bcs::to_bytes<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::debt::Debt>(0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::debt<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(v1, v0)));
        let v4 = 0x2::bcs::peel_u256(&mut v3) * 1000000000000000000;
        (((0x2::bcs::peel_u256(&mut v3) * borrow_index_now(arg1, v0, arg2) + v4 - 1) / v4) as u64)
    }

    fun decimal_value(arg0: 0xf01bf3d01c8f50247fdf597e3f565b865e00b4a20a01b353d44d71c993f36e9a::float::Decimal) : u256 {
        let v0 = 0x2::bcs::new(0x2::bcs::to_bytes<0xf01bf3d01c8f50247fdf597e3f565b865e00b4a20a01b353d44d71c993f36e9a::float::Decimal>(&arg0));
        0x2::bcs::peel_u256(&mut v0)
    }

    public fun deposit<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<T0>, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg6: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        open_deposit<T0>(arg0, arg1, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg2), arg3, arg4, 0, 0, 0, 0, arg5, arg6, arg7, arg8)
    }

    public fun deposit_for_bot_rebalance<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x1::option::Option<u64>, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        open_bot_deposit<T0>(arg0, arg1, arg2, arg3, 0, 0, 0, arg4, arg5, arg6, arg7)
    }

    public fun deposit_for_bot_rebalance_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x1::option::Option<u64>, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg8: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg3), arg4, arg5, arg6, arg9);
        let v2 = price_gap_bps<T0>(arg0, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg3), arg4, v0, v1);
        open_bot_deposit<T0>(arg0, arg1, arg2, arg3, v0, v1, v2, arg7, arg8, arg9, arg10)
    }

    public fun deposit_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<T0>, arg5: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg8: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg9: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, arg3, arg5, arg6, arg7, arg10);
        let v2 = price_gap_bps<T0>(arg0, arg3, arg5, v0, v1);
        open_deposit<T0>(arg0, arg1, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg2), arg3, arg4, 0, v0, v1, v2, arg8, arg9, arg10, arg11)
    }

    fun div_up(arg0: u256, arg1: u256) : u256 {
        (arg0 + arg1 - 1) / arg1
    }

    public fun emergency_exit<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg6: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        exit<T0>(arg1, arg2, 2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun emergency_exit_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        exit<T0>(arg0, arg3, 0, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    fun emit_updated<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u128, arg3: u128, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0x2::clock::Clock) {
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        let v1 = ctokens<T0>(v0, arg4);
        let v2 = supply_value(v1, exchange_rate<T0>(arg4)) + 0x2::balance::value<T0>(&v0.reserve);
        let v3 = debt<T0>(v0, arg4, arg5);
        let v4 = if (v3 > 0) {
            borrow_index_now(arg4, *0x1::option::borrow<0x1::type_name::TypeName>(&v0.borrow_coin), arg5)
        } else {
            0
        };
        let v5 = BucketSnapshot{
            ctokens      : v1,
            supply       : v2,
            debt         : v3,
            borrow_index : v4,
            timestamp_ms : 0x2::clock::timestamp_ms(arg5),
        };
        v0.snapshot = v5;
        let v6 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1);
        let (v7, v8) = if (v3 > 0 && arg2 == 0) {
            (0x1::option::none<u64>(), 0x1::option::none<u64>())
        } else {
            let v9 = levered_value(v2, v3, owed<T0>(v6), arg2, arg3);
            (0x1::option::some<u64>(v9.ratio_bps), 0x1::option::some<u64>(v9.equity))
        };
        let v10 = ServiceUpdated<T0>{
            service_id         : 0x2::object::id<Service<T0>>(arg0),
            strategy_id        : arg1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(v6),
            shares             : v6.shares,
            dead_shares        : v6.dead_shares,
            bucket_ctokens     : v1,
            supply             : v2,
            debt               : v3,
            ratio_bps          : v7,
            equity             : v8,
            strategy_fee_owed  : v6.strategy_fee_owed,
            protocol_fee_owed  : v6.protocol_fee_owed,
            reserve            : 0x2::balance::value<T0>(&v6.reserve),
            in_emergency       : v6.in_emergency,
            deposits_paused    : v6.deposits_paused,
            is_paused          : arg0.is_paused,
            peak_exchange_rate : arg0.peak_exchange_rate,
            total_ctokens      : arg0.total_ctokens,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<ServiceUpdated<T0>>(v10);
    }

    fun exchange_rate<T0>(arg0: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) : u256 {
        decimal_value(0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::exchange_rate<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg0, 0x1::type_name::with_defining_ids<T0>()))
    }

    fun exit<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg6: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg4);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 6015);
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v1.locked, 6028);
        assert!(!v1.in_emergency, 6020);
        assert_no_debt<T0>(v1, arg4);
        let v2 = ctokens<T0>(v1, arg4);
        let v3 = if (v2 > 0) {
            let v4 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::withdraw::withdraw_as_coin<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg3, arg4, &v1.position, arg5, v2, arg6, arg7, arg8);
            0x2::balance::join<T0>(&mut v1.reserve, 0x2::coin::into_balance<T0>(v4));
            0x2::coin::value<T0>(&v4)
        } else {
            0
        };
        v1.in_emergency = true;
        let v5 = bucket_value<T0>(v1, arg4, arg7, 0, 0, 0);
        let v6 = book_fees<T0>(v1, v0, arg0.platform_fee_bps, arg0.strategy_fee_bps, v5.equity, arg7);
        arg0.total_ctokens = arg0.total_ctokens - v2;
        check_rate<T0>(arg0, exchange_rate<T0>(arg4), arg7);
        let v7 = EmergencyExited{
            service_id         : v0,
            strategy_id        : arg1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(v1),
            actor              : arg2,
            caller             : 0x2::tx_context::sender(arg8),
            ctokens_redeemed   : v2,
            amount             : v3,
            reserve            : 0x2::balance::value<T0>(&v1.reserve),
            equity             : v6,
            strategy_fee_owed  : v1.strategy_fee_owed,
            protocol_fee_owed  : v1.protocol_fee_owed,
            total_ctokens      : arg0.total_ctokens,
            peak_exchange_rate : arg0.peak_exchange_rate,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg7),
        };
        0x2::event::emit<EmergencyExited>(v7);
        emit_updated<T0>(arg0, arg1, 0, 0, arg4, arg7);
    }

    public fun finish_bot_deposit<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_rebalance<T0>(&arg0, arg3);
        let v0 = settle_deposit<T0>(arg0, arg1, arg2, 3, arg4, arg5, arg6);
        let v1 = RebalanceDeposit{
            service_id      : v0.service_id,
            strategy_id     : v0.strategy_id,
            bucket_id       : v0.bucket_id,
            position_cap_id : v0.position_cap_id,
            amount          : v0.amount,
            shares_minted   : v0.shares_minted,
            user_shares     : v0.user_shares,
            principal_added : v0.principal_added,
            user_principal  : v0.user_principal,
            bucket_shares   : v0.bucket_shares,
            dead_shares     : v0.dead_shares,
            bucket_ctokens  : v0.bucket_ctokens,
            supply          : v0.supply,
            equity          : v0.equity,
            total_ctokens   : v0.total_ctokens,
            timestamp_ms    : v0.timestamp_ms,
        };
        0x2::event::emit<RebalanceDeposit>(v1);
    }

    public fun finish_bot_withdraw<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert_rebalance<T0>(&arg0, arg3);
        let (v0, v1) = settle_withdraw<T0>(arg0, arg1, arg2, 4, arg4, arg5, arg6, arg7, arg8, arg9);
        let v2 = v1;
        let v3 = RebalanceWithdrawal{
            service_id        : v2.service_id,
            strategy_id       : v2.strategy_id,
            bucket_id         : v2.bucket_id,
            position_cap_id   : v2.position_cap_id,
            shares_burned     : v2.shares_burned,
            amount            : v2.amount,
            ctokens_redeemed  : v2.ctokens_redeemed,
            principal_removed : v2.principal_removed,
            user_shares       : v2.user_shares,
            user_principal    : v2.user_principal,
            bucket_shares     : v2.bucket_shares,
            bucket_ctokens    : v2.bucket_ctokens,
            supply            : v2.supply,
            equity            : v2.equity,
            total_ctokens     : v2.total_ctokens,
            timestamp_ms      : v2.timestamp_ms,
        };
        0x2::event::emit<RebalanceWithdrawal>(v3);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::add_to_potato<T0>(arg3, &arg1.service_cap, 0x2::coin::into_balance<T0>(v0));
    }

    public fun finish_claim<T0>(arg0: ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: 0x2::coin::Coin<T0>, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg8: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg1);
        let ClaimPotato {
            service_id    : v0,
            strategy_id   : v1,
            claimed_value : v2,
        } = arg0;
        assert!(v0 == 0x2::object::id<Service<T0>>(arg1), 6026);
        assert_market<T0>(arg1, arg8);
        let (v3, v4) = if (has_debt<T0>(0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, v1), arg8)) {
            read_prices<T0>(arg1, arg2, v1, arg3, arg4, arg5, arg9)
        } else {
            assert!(0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3) == arg1.price_feed_id, 6002);
            (0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg2, 0x1::type_name::with_defining_ids<T0>(), arg4, arg9), 0)
        };
        let v5 = 0x2::coin::value<T0>(&arg6);
        assert!((v5 as u256) * (v3 as u256) * (10000 as u256) >= v2 * ((10000 - arg1.swap_slippage_bps) as u256), 6010);
        let v6 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v1);
        v6.locked = false;
        assert!(!v6.in_emergency, 6020);
        if (v5 > 0) {
            0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::deposit::deposit<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg7, arg8, &v6.position, arg6, arg9, arg10);
        } else {
            0x2::coin::destroy_zero<T0>(arg6);
        };
        let v7 = ctokens<T0>(v6, arg8);
        let v8 = v7 - ctokens<T0>(v6, arg8);
        let v9 = bucket_value<T0>(v6, arg8, arg9, v3, v4, 0);
        let v10 = book_fees<T0>(v6, v0, arg1.platform_fee_bps, arg1.strategy_fee_bps, v9.equity, arg9);
        arg1.total_ctokens = arg1.total_ctokens + v8;
        check_rate<T0>(arg1, exchange_rate<T0>(arg8), arg9);
        let v11 = RewardsCompounded{
            service_id         : v0,
            strategy_id        : v1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(v6),
            claimed_value      : v2,
            amount             : v5,
            price              : v3,
            ctokens_minted     : v8,
            bucket_ctokens     : v7,
            supply             : v9.supply,
            debt               : v9.debt,
            p_b                : v4,
            equity             : v10,
            total_ctokens      : arg1.total_ctokens,
            peak_exchange_rate : arg1.peak_exchange_rate,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg9),
            caller             : 0x2::tx_context::sender(arg10),
        };
        0x2::event::emit<RewardsCompounded>(v11);
        emit_updated<T0>(arg1, v1, v3, v4, arg8, arg9);
    }

    public fun finish_deposit<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        0x2::event::emit<Deposited>(settle_deposit<T0>(arg0, arg1, arg2, 0, arg3, arg4, arg5));
    }

    public fun finish_move<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg3: &0x2::clock::Clock, arg4: &0x2::tx_context::TxContext) {
        let v0 = revalue<T0>(arg1, &arg0, 2, arg2, arg3);
        let (v1, _) = close<T0>(arg0, arg1, v0, arg2, arg3, arg4);
        0x2::balance::destroy_zero<T0>(v1);
    }

    public fun finish_withdraw<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg6: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let (v0, v1) = settle_withdraw<T0>(arg0, arg1, arg2, 1, arg3, arg4, arg5, arg6, arg7, arg8);
        0x2::event::emit<Withdrawn>(v1);
        v0
    }

    fun first_lever_split(arg0: u64, arg1: u64, arg2: u64, arg3: u128, arg4: u128) : (u64, u64) {
        let v0 = (10000 as u256);
        let v1 = (arg1 as u256);
        let v2 = (((arg0 as u256) * v0 * (v0 - v1) / (v0 * (v0 - v1) + (arg2 as u256) * v1)) as u64);
        (v2, (div_up((v2 as u256) * v1 * (arg3 as u256), (v0 - v1) * (arg4 as u256)) as u64))
    }

    fun has_debt<T0>(arg0: &Bucket<T0>, arg1: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>) : bool {
        let v0 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::debt_types<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::borrow_obligation<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg1, 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::id(&arg0.position)));
        !0x1::vector::is_empty<0x1::type_name::TypeName>(&v0)
    }

    fun is_deposit(arg0: u8) : bool {
        arg0 == 0 || arg0 == 3
    }

    fun is_exit(arg0: u8) : bool {
        arg0 == 1 || arg0 == 4
    }

    fun levered_value(arg0: u64, arg1: u64, arg2: u64, arg3: u128, arg4: u128) : BucketValue {
        if (arg1 == 0) {
            return BucketValue{
                supply    : arg0,
                debt      : arg1,
                ratio_bps : 0,
                equity    : net_supply(arg0, arg2),
            }
        };
        let v0 = (arg1 as u256) * (arg4 as u256);
        let v1 = (net_supply(arg0, arg2) as u256) * (arg3 as u256);
        let v2 = if (v1 == 0) {
            18446744073709551615
        } else {
            0x1::u256::min(div_up(v0 * (10000 as u256), v1), 18446744073709551615)
        };
        let v3 = div_up(v0, (arg3 as u256)) + (arg2 as u256);
        let v4 = if ((arg0 as u256) > v3) {
            (((arg0 as u256) - v3) as u64)
        } else {
            0
        };
        BucketValue{
            supply    : arg0,
            debt      : arg1,
            ratio_bps : (v2 as u64),
            equity    : v4,
        }
    }

    fun limit_bps<T0>(arg0: &0x2::vec_map::VecMap<0x1::type_name::TypeName, BorrowCoin>, arg1: &Bucket<T0>) : u64 {
        let v0 = if (0x1::option::is_some<0x1::type_name::TypeName>(&arg1.borrow_coin) && 0x2::vec_map::contains<0x1::type_name::TypeName, BorrowCoin>(arg0, 0x1::option::borrow<0x1::type_name::TypeName>(&arg1.borrow_coin))) {
            0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(arg0, 0x1::option::borrow<0x1::type_name::TypeName>(&arg1.borrow_coin)).max_bps
        } else {
            0
        };
        if (0x1::option::is_some<u64>(&arg1.strategist_max_bps)) {
            0x1::u64::min(v0, *0x1::option::borrow<u64>(&arg1.strategist_max_bps))
        } else {
            v0
        }
    }

    fun lock<T0>(arg0: &mut Bucket<T0>) {
        assert!(!arg0.locked, 6028);
        arg0.locked = true;
    }

    public fun lower_strategist_max<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg3);
        assert!(arg4 <= limit_bps<T0>(&arg0.borrow_table, v0), 6008);
        v0.strategist_max_bps = 0x1::option::some<u64>(arg4);
        let v1 = StrategistMaxLowered{
            service_id   : 0x2::object::id<Service<T0>>(arg0),
            strategy_id  : arg3,
            bucket_id    : 0x2::object::id<Bucket<T0>>(v0),
            old_max_bps  : v0.strategist_max_bps,
            new_max_bps  : arg4,
            timestamp_ms : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<StrategistMaxLowered>(v1);
    }

    public fun move_to_target<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: 0x2::object::ID, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        open_move<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun move_to_target_by_bot<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalanceCap, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: 0x2::object::ID, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_rebalance_cap(arg2, arg0);
        open_move<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    fun net_supply(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    fun open<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: u128, arg4: u128, arg5: u64, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg7: &0x2::clock::Clock) : LeveragePotato<T0> {
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = exchange_rate<T0>(arg6);
        check_rate<T0>(arg0, v1, arg7);
        let v2 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        lock<T0>(v2);
        let v3 = ctokens<T0>(v2, arg6) - arg5;
        let v4 = bucket_value<T0>(v2, arg6, arg7, arg3, arg4, arg5);
        let v5 = book_fees<T0>(v2, v0, arg0.platform_fee_bps, arg0.strategy_fee_bps, v4.equity, arg7);
        LeveragePotato<T0>{
            service_id      : v0,
            strategy_id     : arg1,
            kind            : arg2,
            position_cap_id : 0x1::option::none<0x2::object::ID>(),
            shares_in       : 0,
            deposited       : 0,
            equity_before   : v5,
            shares_before   : v2.shares,
            ratio_before    : v4.ratio_bps,
            debt_before     : v4.debt,
            supply_before   : v4.supply,
            debt_due        : 0,
            reserve         : 0,
            debt_moved      : 0,
            rate_before     : v1,
            ctokens_before  : v3,
            borrow_coin     : v2.borrow_coin,
            p_t             : arg3,
            p_b             : arg4,
            swap_out_value  : 0,
            swap_in_value   : 0,
            price_gap_bps   : 0,
            held            : 0x2::balance::zero<T0>(),
        }
    }

    fun open_bot_deposit<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x1::option::Option<u64>, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: u128, arg5: u128, arg6: u256, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg8: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        let v0 = 0x2::coin::from_balance<T0>(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::take_from_potato<T0>(arg3, &arg0.service_cap, arg2), arg10);
        open_deposit<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg3), 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg3), v0, 3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
    }

    fun open_bucket<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: 0x1::option::Option<0x1::type_name::TypeName>, arg3: 0x1::option::Option<u64>, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::enter_market::enter_market_return<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>(arg4, arg5, arg7);
        let v1 = BucketSnapshot{
            ctokens      : 0,
            supply       : 0,
            debt         : 0,
            borrow_index : 0,
            timestamp_ms : 0x2::clock::timestamp_ms(arg6),
        };
        let v2 = Bucket<T0>{
            id                 : 0x2::object::new(arg7),
            strategy_id        : arg1,
            position           : v0,
            borrow_coin        : arg2,
            target_bps         : 0,
            strategist_max_bps : arg3,
            shares             : 0,
            dead_shares        : 0,
            users              : 0x2::table::new<0x2::object::ID, UserRecord>(arg7),
            last_fee_rate      : 1000000000000000000,
            reserve            : 0x2::balance::zero<T0>(),
            in_emergency       : false,
            strategy_fee_owed  : 0,
            protocol_fee_owed  : 0,
            last_claimed       : 0x2::vec_map::empty<RewardKey, u64>(),
            reward_dust        : 0x2::bag::new(arg7),
            kept_rewards       : 0x2::bag::new(arg7),
            locked             : false,
            deposits_paused    : false,
            snapshot           : v1,
        };
        let v3 = BucketCreated{
            service_id         : 0x2::object::id<Service<T0>>(arg0),
            strategy_id        : arg1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(&v2),
            obligation_id      : 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::obligation::id(&v0),
            strategist_max_bps : arg3,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg6),
        };
        0x2::event::emit<BucketCreated>(v3);
        0x2::object_table::add<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1, v2);
    }

    fun open_bucket_ahead<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: 0x1::option::Option<0x1::type_name::TypeName>, arg6: u64, arg7: 0x1::option::Option<u64>, arg8: u8, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg4);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_active(arg1, arg2);
        assert!(!0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2), 6034);
        let v0 = if (0x1::option::is_some<0x1::type_name::TypeName>(&arg5)) {
            let v1 = 0x1::option::borrow<0x1::type_name::TypeName>(&arg5);
            assert!(0x2::vec_map::contains<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, v1), 6006);
            0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, v1).max_bps
        } else {
            0
        };
        if (0x1::option::is_some<u64>(&arg7)) {
            assert!(*0x1::option::borrow<u64>(&arg7) <= v0, 6008);
        };
        open_bucket<T0>(arg0, arg2, arg5, arg7, arg3, arg4, arg9, arg10);
        let v2 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg2);
        let v3 = limit_bps<T0>(&arg0.borrow_table, v2);
        assert!(arg6 <= v3, 6004);
        store_target<T0>(v2, 0x2::object::id<Service<T0>>(arg0), arg6, v3, arg8, arg9, arg10);
    }

    public fun open_bucket_by_agent<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AgentCap, arg3: 0x2::object::ID, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: 0x1::option::Option<0x1::type_name::TypeName>, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_agent(arg1, arg3, arg2);
        open_bucket_ahead<T0>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, 0x1::option::none<u64>(), 1, arg8, arg9);
    }

    public fun open_bucket_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: 0x1::option::Option<0x1::type_name::TypeName>, arg7: u64, arg8: 0x1::option::Option<u64>, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        open_bucket_ahead<T0>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, arg8, 0, arg9, arg10);
    }

    fun open_deposit<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<T0>, arg5: u8, arg6: u128, arg7: u128, arg8: u256, arg9: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg10: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg10);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_active(arg1, arg3);
        check_rate<T0>(arg0, exchange_rate<T0>(arg10), arg11);
        assert!(!arg0.is_paused, 6019);
        if (!0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3)) {
            open_bucket<T0>(arg0, arg3, 0x1::option::none<0x1::type_name::TypeName>(), 0x1::option::none<u64>(), arg9, arg10, arg11, arg12);
        };
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
        assert!(!v0.in_emergency, 6020);
        assert!(!v0.deposits_paused, 6030);
        if (v0.shares > 0) {
            assert_rewards_claimed<T0>(v0, &arg0.reward_list, arg10, arg11);
        };
        if (arg6 == 0) {
            assert_no_debt<T0>(v0, arg10);
        };
        let v1 = 0x2::coin::value<T0>(&arg4);
        let v2 = supply<T0>(arg0, arg3, arg9, arg10, arg4, arg11, arg12);
        let v3 = open<T0>(arg0, arg3, arg5, arg6, arg7, v2, arg10, arg11);
        v3.position_cap_id = 0x1::option::some<0x2::object::ID>(arg2);
        v3.deposited = v1;
        v3.price_gap_bps = arg8;
        if (v3.debt_before > 0) {
            let v4 = (net_supply(v3.supply_before, owed<T0>(0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3))) as u256) * (arg6 as u256);
            let v5 = (v3.debt_before as u256) * (arg7 as u256);
            assert!(v3.equity_before > 0 && v4 > v5, 6012);
            let v6 = (v4 - v5) * (10000 as u256);
            let v7 = (((v1 as u256) * v6 / (v6 + (arg0.swap_slippage_bps as u256) * v5)) as u64);
            v3.reserve = v1 - v7;
            v3.debt_due = (div_up((v3.debt_before as u256) * (v7 as u256) * (arg6 as u256), v4 - v5) as u64);
        } else {
            let v8 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
            let v9 = v8.target_bps;
            if (v9 > 0 && v3.shares_before == v8.dead_shares) {
                assert!(arg6 > 0, 6035);
                assert!(can_borrow<T0>(arg0, arg8) && v9 <= limit_bps<T0>(&arg0.borrow_table, v8), 6036);
                let (v10, v11) = first_lever_split(v1, v9, arg0.swap_slippage_bps, arg6, arg7);
                assert!(v11 >= 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&v8.borrow_coin)).min_debt, 6036);
                v3.reserve = v1 - v10;
                v3.debt_due = v11;
            };
        };
        v3
    }

    fun open_move<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg7: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg6);
        let (v0, v1) = read_prices<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg7);
        let v2 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2);
        assert!(!v2.in_emergency, 6020);
        let v3 = v2.target_bps;
        let v4 = limit_bps<T0>(&arg0.borrow_table, v2);
        let v5 = open<T0>(arg0, arg2, 2, v0, v1, 0, arg6, arg7);
        v5.price_gap_bps = price_gap_bps<T0>(arg0, arg2, arg3, v0, v1);
        if (v3 > v5.ratio_before) {
            assert!(v3 <= v4, 6004);
            assert_can_borrow<T0>(arg0, v5.price_gap_bps);
        };
        v5
    }

    fun open_withdraw<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: u8, arg5: u128, arg6: u128, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg7);
        assert!(arg3 > 0, 6014);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2), 6015);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2);
        assert!(0x2::table::contains<0x2::object::ID, UserRecord>(&v0.users, arg1) && 0x2::table::borrow<0x2::object::ID, UserRecord>(&v0.users, arg1).shares >= arg3, 6015);
        if (arg4 == 4 && !v0.in_emergency) {
            assert_rewards_claimed<T0>(v0, &arg0.reward_list, arg7, arg8);
        };
        if (arg5 == 0) {
            assert_no_debt<T0>(v0, arg7);
        };
        let v1 = open<T0>(arg0, arg2, arg4, arg5, arg6, 0, arg7, arg8);
        v1.position_cap_id = 0x1::option::some<0x2::object::ID>(arg1);
        v1.shares_in = arg3;
        let v2 = v1.debt_before;
        let v3 = (div_up((v2 as u256) * (arg3 as u256), (v1.shares_before as u256)) as u64);
        let v4 = if (v2 > 0) {
            0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2).borrow_coin)).min_debt
        } else {
            0
        };
        let v5 = if (v2 - v3 <= v4 + 1) {
            v2
        } else {
            v3
        };
        v1.debt_due = v5;
        v1
    }

    fun owed<T0>(arg0: &Bucket<T0>) : u64 {
        arg0.strategy_fee_owed + arg0.protocol_fee_owed
    }

    public fun pause<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert_market<T0>(arg1, arg2);
        arg1.is_paused = true;
        let v0 = exchange_rate<T0>(arg2);
        check_rate<T0>(arg1, v0, arg3);
        let v1 = ServicePaused{
            service_id         : 0x2::object::id<Service<T0>>(arg1),
            automatic          : false,
            rate               : v0,
            peak_exchange_rate : arg1.peak_exchange_rate,
            loss_pause_bps     : arg1.loss_pause_bps,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<ServicePaused>(v1);
    }

    fun price_gap_bps<T0>(arg0: &Service<T0>, arg1: 0x2::object::ID, arg2: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg3: u128, arg4: u128) : u256 {
        whole_coin_gap_bps(arg3, arg4, 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::coin_decimals(arg2, 0x1::type_name::with_defining_ids<T0>()), 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::coin_decimals(arg2, *0x1::option::borrow<0x1::type_name::TypeName>(&0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1).borrow_coin)))
    }

    fun read_prices<T0>(arg0: &Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x2::clock::Clock) : (u128, u128) {
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2), 6015);
        assert!(0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3) == arg0.price_feed_id, 6002);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2);
        assert!(0x1::option::is_some<0x1::type_name::TypeName>(&v0.borrow_coin), 6006);
        (0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg1, 0x1::type_name::with_defining_ids<T0>(), arg4, arg6), 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg1, *0x1::option::borrow<0x1::type_name::TypeName>(&v0.borrow_coin), arg5, arg6))
    }

    fun redeem_owed<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: bool, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg6: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, u64, u64, u64, 0x2::object::ID) {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg4);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v0.locked, 6028);
        let v1 = if (arg2) {
            v0.strategy_fee_owed
        } else {
            v0.protocol_fee_owed
        };
        let v2 = v0.in_emergency;
        let (v3, v4, v5, v6) = if (v2) {
            let v7 = 0x1::u64::min(v1, 0x2::balance::value<T0>(&v0.reserve));
            assert!(v7 > 0, 6014);
            let v8 = v1 - v7;
            if (arg2) {
                v0.strategy_fee_owed = v8;
            } else {
                v0.protocol_fee_owed = v8;
            };
            (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v0.reserve, v7), arg8), 0, v8, 0)
        } else {
            let v9 = exchange_rate<T0>(arg4);
            let v10 = ctokens_for(v1, v9);
            assert!(v10 > 0, 6014);
            let v11 = v1 - (div_up((v10 as u256) * v9, 1000000000000000000) as u64);
            let v12 = if (ctokens_for(v11, v9) == 0) {
                v11
            } else {
                0
            };
            let v13 = v11 - v12;
            if (arg2) {
                v0.strategy_fee_owed = v13;
            } else {
                v0.protocol_fee_owed = v13;
            };
            (0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::withdraw::withdraw_as_coin<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg3, arg4, &v0.position, arg5, v10, arg6, arg7, arg8), v10, v13, v12)
        };
        arg0.total_ctokens = arg0.total_ctokens - v4;
        if (!v2) {
            check_rate<T0>(arg0, exchange_rate<T0>(arg4), arg7);
        };
        emit_updated<T0>(arg0, arg1, 0, 0, arg4, arg7);
        (v3, v4, v5, v6, 0x2::object::id<Bucket<T0>>(v0))
    }

    fun refresh<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: u128, arg4: u128, arg5: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg5);
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg2);
        let v2 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg2);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, v1), 6015);
        check_rate<T0>(arg0, exchange_rate<T0>(arg5), arg6);
        let v3 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, v1);
        assert!(0x2::table::contains<0x2::object::ID, UserRecord>(&v3.users, v2), 6015);
        assert!(!v3.locked, 6028);
        if (!v3.in_emergency) {
            assert_rewards_claimed<T0>(v3, &arg0.reward_list, arg5, arg6);
        };
        if (arg3 == 0) {
            assert_no_debt<T0>(v3, arg5);
        };
        let v4 = bucket_value<T0>(v3, arg5, arg6, arg3, arg4, 0);
        let v5 = book_fees<T0>(v3, v0, arg0.platform_fee_bps, arg0.strategy_fee_bps, v4.equity, arg6);
        let v6 = 0x2::table::borrow<0x2::object::ID, UserRecord>(&v3.users, v2).shares;
        let v7 = shares_value(v6, v5, v3.shares);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::update_subscriber_investment(&arg0.service_cap, arg1, v2, v1, v7);
        let v8 = RebalanceRefreshed{
            service_id         : v0,
            strategy_id        : v1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(v3),
            position_cap_id    : v2,
            value              : v7,
            user_shares        : v6,
            bucket_shares      : v3.shares,
            supply             : v4.supply,
            debt               : v4.debt,
            ratio_bps          : v4.ratio_bps,
            equity             : v5,
            p_t                : arg3,
            p_b                : arg4,
            peak_exchange_rate : arg0.peak_exchange_rate,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg6),
        };
        0x2::event::emit<RebalanceRefreshed>(v8);
        emit_updated<T0>(arg0, v1, arg3, arg4, arg5, arg6);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::mark_refreshed(arg2, &arg0.service_cap);
    }

    public fun refresh_for_bot_rebalance<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0x2::clock::Clock) {
        refresh<T0>(arg0, arg1, arg2, 0, 0, arg3, arg4);
    }

    public fun refresh_for_bot_rebalance_levered<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg7: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg2), arg3, arg4, arg5, arg7);
        refresh<T0>(arg0, arg1, arg2, v0, v1, arg6, arg7);
    }

    public fun remove_reward_entry<T0, T1>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u8, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        let v1 = RewardKey{
            coin         : v0,
            side         : arg2,
            reward_index : arg3,
        };
        assert!(0x2::vec_map::contains<RewardKey, RewardEntry>(&arg1.reward_list, &v1), 6017);
        let (_, _) = 0x2::vec_map::remove<RewardKey, RewardEntry>(&mut arg1.reward_list, &v1);
        let v4 = RewardEntryRemoved{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            coin         : v0,
            side         : arg2,
            reward_index : arg3,
            timestamp_ms : 0x2::clock::timestamp_ms(arg4),
        };
        0x2::event::emit<RewardEntryRemoved>(v4);
    }

    public fun repay_step<T0, T1>(arg0: &mut LeveragePotato<T0>, arg1: &Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg3: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: 0x2::coin::Coin<T1>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_step<T0>(arg1, arg0, arg3);
        assert!(arg0.borrow_coin == 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_defining_ids<T1>()), 6006);
        let v0 = is_exit(arg0.kind);
        let v1 = 0x2::coin::zero<T1>(arg6);
        if (v0 && 0x2::coin::value<T1>(&arg4) > arg0.debt_due - arg0.debt_moved) {
            0x2::coin::join<T1>(&mut v1, 0x2::coin::split<T1>(&mut arg4, 0x2::coin::value<T1>(&arg4) - arg0.debt_due - arg0.debt_moved, arg6));
        };
        if (0x2::coin::value<T1>(&arg4) == 0) {
            0x2::coin::join<T1>(&mut v1, arg4);
            return v1
        };
        let v2 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id);
        let v3 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::repay::repay_coin_refund<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T1>(arg2, &v2.position, arg3, arg4, arg5, arg6);
        let v4 = debt<T0>(v2, arg3, arg5) - debt<T0>(v2, arg3, arg5);
        if (v0) {
            arg0.debt_moved = arg0.debt_moved + v4;
        };
        arg0.swap_in_value = arg0.swap_in_value + (0x1::u64::min(0x2::coin::value<T1>(&arg4) - 0x2::coin::value<T1>(&v3), v4) as u256) * (arg0.p_b as u256);
        0x2::coin::join<T1>(&mut v3, v1);
        v3
    }

    fun resume<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_market<T0>(arg0, arg4);
        assert!(!arg0.is_paused, 6019);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v0.locked, 6028);
        assert!(v0.in_emergency, 6021);
        let v1 = 0x2::balance::value<T0>(&v0.reserve);
        if (v1 > 0) {
            0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::deposit::deposit<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg3, arg4, &v0.position, 0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut v0.reserve), arg6), arg5, arg6);
        };
        v0.in_emergency = false;
        let v2 = ctokens<T0>(v0, arg4);
        let v3 = v2 - ctokens<T0>(v0, arg4);
        arg0.total_ctokens = arg0.total_ctokens + v3;
        check_rate<T0>(arg0, exchange_rate<T0>(arg4), arg5);
        let v4 = BucketResumed{
            service_id         : 0x2::object::id<Service<T0>>(arg0),
            strategy_id        : arg1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(v0),
            actor              : arg2,
            caller             : 0x2::tx_context::sender(arg6),
            amount             : v1,
            ctokens_minted     : v3,
            bucket_ctokens     : v2,
            total_ctokens      : arg0.total_ctokens,
            peak_exchange_rate : arg0.peak_exchange_rate,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<BucketResumed>(v4);
        emit_updated<T0>(arg0, arg1, 0, 0, arg4, arg5);
    }

    public fun resume_bucket<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg4: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        resume<T0>(arg1, arg2, 2, arg3, arg4, arg5, arg6);
    }

    public fun resume_bucket_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        resume<T0>(arg0, arg3, 0, arg4, arg5, arg6, arg7);
    }

    fun revalue<T0>(arg0: &mut Service<T0>, arg1: &LeveragePotato<T0>, arg2: u8, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0x2::clock::Clock) : BucketValue {
        assert_potato<T0>(arg0, arg1, arg3);
        assert!(arg1.kind == arg2, 6024);
        assert!(arg2 == 1 || arg1.swap_in_value * (10000 as u256) >= arg1.swap_out_value * ((10000 - arg0.swap_slippage_bps) as u256), 6010);
        check_rate<T0>(arg0, exchange_rate<T0>(arg3), arg4);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1.strategy_id);
        if (arg1.p_t == 0) {
            assert_no_debt<T0>(v0, arg3);
        };
        bucket_value<T0>(v0, arg3, arg4, arg1.p_t, arg1.p_b, 0)
    }

    public fun set_borrow_coin<T0, T1>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(v0 != 0x1::type_name::with_defining_ids<T0>(), 6006);
        assert!(arg2 <= 6500, 6023);
        let (v1, v2) = if (0x2::vec_map::contains<0x1::type_name::TypeName, BorrowCoin>(&arg1.borrow_table, &v0)) {
            let (_, v4) = 0x2::vec_map::remove<0x1::type_name::TypeName, BorrowCoin>(&mut arg1.borrow_table, &v0);
            let v5 = v4;
            (0x1::option::some<u64>(v5.max_bps), 0x1::option::some<u64>(v5.min_debt))
        } else {
            (0x1::option::none<u64>(), 0x1::option::none<u64>())
        };
        let v6 = BorrowCoin{
            max_bps  : arg2,
            min_debt : arg3,
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, BorrowCoin>(&mut arg1.borrow_table, v0, v6);
        let v7 = BorrowTableUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            coin         : v0,
            old_max_bps  : v1,
            new_max_bps  : arg2,
            old_min_debt : v2,
            new_min_debt : arg3,
            timestamp_ms : 0x2::clock::timestamp_ms(arg4),
        };
        0x2::event::emit<BorrowTableUpdated>(v7);
    }

    public fun set_borrowing_enabled<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: bool, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        arg1.borrowing_enabled = arg2;
        let v0 = BorrowingSwitched{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_enabled  : arg1.borrowing_enabled,
            new_enabled  : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<BorrowingSwitched>(v0);
    }

    public fun set_depeg_band<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 <= 500, 6023);
        arg1.depeg_band_bps = arg2;
        let v0 = DepegBandUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_bps      : arg1.depeg_band_bps,
            new_bps      : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<DepegBandUpdated>(v0);
    }

    public fun set_deposit_cap<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        arg1.deposit_cap = arg2;
        let v0 = DepositCapUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_cap      : arg1.deposit_cap,
            new_cap      : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<DepositCapUpdated>(v0);
    }

    public fun set_deposits_paused<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: bool, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        store_deposits_paused<T0>(arg1, arg2, arg3, 2, arg4, arg5);
    }

    public fun set_deposits_paused_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: bool, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        store_deposits_paused<T0>(arg0, arg3, arg4, 0, arg5, arg6);
    }

    public fun set_dust_value<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u256, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 <= 1000000000000000000, 6023);
        arg1.dust_value_usd = arg2;
        let v0 = DustValueUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_value    : arg1.dust_value_usd,
            new_value    : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<DustValueUpdated>(v0);
    }

    public fun set_fees<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: u64, arg4: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 <= 10000, 6023);
        assert!(arg3 <= 10000, 6023);
        arg1.platform_fee_bps = arg2;
        arg1.strategy_fee_bps = arg3;
        let v0 = FeeBpsUpdated{
            service_id       : 0x2::object::id<Service<T0>>(arg1),
            old_platform_bps : arg1.platform_fee_bps,
            new_platform_bps : arg2,
            old_strategy_bps : arg1.strategy_fee_bps,
            new_strategy_bps : arg3,
            timestamp_ms     : 0x2::clock::timestamp_ms(arg4),
        };
        0x2::event::emit<FeeBpsUpdated>(v0);
    }

    public fun set_loss_settings<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 <= 200, 6023);
        arg1.loss_pause_bps = arg2;
        let v0 = LossSettingsUpdated{
            service_id    : 0x2::object::id<Service<T0>>(arg1),
            old_pause_bps : arg1.loss_pause_bps,
            new_pause_bps : arg2,
            timestamp_ms  : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<LossSettingsUpdated>(v0);
    }

    public fun set_price_feed<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        arg1.price_feed_id = 0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg2);
        let v0 = PriceFeedUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_feed_id  : arg1.price_feed_id,
            new_feed_id  : arg1.price_feed_id,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<PriceFeedUpdated>(v0);
    }

    public fun set_swap_slippage<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 <= 300, 6023);
        arg1.swap_slippage_bps = arg2;
        let v0 = SwapSlippageUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_bps      : arg1.swap_slippage_bps,
            new_bps      : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<SwapSlippageUpdated>(v0);
    }

    public fun set_target<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: u64, arg5: 0x1::option::Option<0x1::type_name::TypeName>, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        assert_market<T0>(arg0, arg6);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3), 6015);
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg3);
        if (0x1::option::is_some<0x1::type_name::TypeName>(&arg5) && arg5 != v1.borrow_coin) {
            let v2 = *0x1::option::borrow<0x1::type_name::TypeName>(&arg5);
            assert!(0x2::vec_map::contains<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, &v2), 6006);
            assert!(!has_debt<T0>(v1, arg6), 6007);
            v1.borrow_coin = arg5;
            let v3 = BorrowCoinSet{
                service_id   : v0,
                strategy_id  : arg3,
                bucket_id    : 0x2::object::id<Bucket<T0>>(v1),
                old_coin     : v1.borrow_coin,
                new_coin     : v2,
                timestamp_ms : 0x2::clock::timestamp_ms(arg7),
            };
            0x2::event::emit<BorrowCoinSet>(v3);
        };
        let v4 = limit_bps<T0>(&arg0.borrow_table, v1);
        assert!(arg4 <= v4, 6004);
        store_target<T0>(v1, v0, arg4, v4, 0, arg7, arg8);
    }

    public fun set_target_by_agent<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AgentCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_agent(arg1, arg3, arg2);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg3);
        let v1 = limit_bps<T0>(&arg0.borrow_table, v0);
        assert!(arg4 <= v1, 6004);
        store_target<T0>(v0, 0x2::object::id<Service<T0>>(arg0), arg4, v1, 1, arg5, arg6);
    }

    fun settle_deposit<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: u8, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : Deposited {
        let v0 = revalue<T0>(arg1, &arg0, arg3, arg4, arg5);
        assert!(!arg1.is_paused, 6019);
        let v1 = 0x2::object::id<Service<T0>>(arg1);
        let v2 = arg0.strategy_id;
        let v3 = *0x1::option::borrow<0x2::object::ID>(&arg0.position_cap_id);
        let v4 = arg0.equity_before;
        let v5 = arg0.shares_before;
        let v6 = arg0.deposited;
        let v7 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v2);
        let v8 = if (v5 == 0) {
            assert!(v0.equity > 1000, 6013);
            v7.dead_shares = 1000;
            v7.shares = v0.equity;
            v0.equity - 1000
        } else {
            let v9 = if (v0.equity > v4) {
                v0.equity - v4
            } else {
                0
            };
            let v10 = shares_value(v5, v9, v4);
            assert!(v10 > 0, 6012);
            v7.shares = v7.shares + v10;
            v10
        };
        if (!0x2::table::contains<0x2::object::ID, UserRecord>(&v7.users, v3)) {
            let v11 = UserRecord{
                shares    : 0,
                principal : 0,
            };
            0x2::table::add<0x2::object::ID, UserRecord>(&mut v7.users, v3, v11);
        };
        let v12 = 0x2::table::borrow_mut<0x2::object::ID, UserRecord>(&mut v7.users, v3);
        v12.shares = v12.shares + v8;
        v12.principal = v12.principal + v6;
        let v13 = v12.shares;
        let v14 = v12.principal;
        let v15 = v7.shares;
        let v16 = 0x2::object::id<Bucket<T0>>(v7);
        let (v17, v18) = close<T0>(arg0, arg1, v0, arg4, arg5, arg6);
        0x2::balance::destroy_zero<T0>(v17);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::add_active_service(&arg1.service_cap, arg2, v2, arg5);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::record_service_investment(&arg1.service_cap, arg2, v3, v2, 0x1::type_name::with_defining_ids<T0>());
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::update_subscriber_investment(&arg1.service_cap, arg2, v3, v2, shares_value(v13, v18, v15));
        Deposited{
            service_id      : v1,
            strategy_id     : v2,
            bucket_id       : v16,
            position_cap_id : v3,
            amount          : v6,
            shares_minted   : v8,
            user_shares     : v13,
            principal_added : v6,
            user_principal  : v14,
            bucket_shares   : v15,
            dead_shares     : v7.dead_shares,
            bucket_ctokens  : ctokens<T0>(v7, arg4),
            supply          : v0.supply,
            equity          : v18,
            total_ctokens   : arg1.total_ctokens,
            timestamp_ms    : 0x2::clock::timestamp_ms(arg5),
            depositor       : 0x2::tx_context::sender(arg6),
        }
    }

    fun settle_withdraw<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: u8, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg5: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg6: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg7: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, Withdrawn) {
        let v0 = revalue<T0>(arg1, &arg0, arg3, arg5, arg8);
        let v1 = 0x2::object::id<Service<T0>>(arg1);
        let v2 = arg0.strategy_id;
        let v3 = arg0.shares_in;
        let v4 = arg0.shares_before;
        let v5 = exchange_rate<T0>(arg5);
        let v6 = if (v5 > arg0.rate_before) {
            div_up((arg0.ctokens_before as u256) * (v5 - arg0.rate_before), 1000000000000000000)
        } else {
            0
        };
        let v7 = (div_up(((arg0.equity_before as u256) + v6) * ((v4 - v3) as u256), (v4 as u256)) as u64);
        assert!(v0.equity >= v7, 6011);
        let v8 = v0.equity - v7;
        let v9 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v2);
        let v10 = if (v9.in_emergency) {
            assert!(v8 > 0, 6014);
            0x2::balance::join<T0>(&mut arg0.held, 0x2::balance::split<T0>(&mut v9.reserve, v8));
            0
        } else {
            let v11 = ctokens_for(v8, exchange_rate<T0>(arg5));
            assert!(v11 > 0, 6014);
            0x2::balance::join<T0>(&mut arg0.held, 0x2::coin::into_balance<T0>(0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::withdraw::withdraw_as_coin<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg4, arg5, &v9.position, arg6, v11, arg7, arg8, arg9)));
            v11
        };
        arg1.total_ctokens = arg1.total_ctokens - v10;
        check_rate<T0>(arg1, exchange_rate<T0>(arg5), arg8);
        let v12 = bucket_value<T0>(0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, v2), arg5, arg8, arg0.p_t, arg0.p_b, 0);
        let v13 = *0x1::option::borrow<0x2::object::ID>(&arg0.position_cap_id);
        let v14 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v2);
        let v15 = 0x2::table::borrow_mut<0x2::object::ID, UserRecord>(&mut v14.users, v13);
        assert!(v15.shares >= v3, 6015);
        let v16 = if (v3 == v15.shares) {
            v15.principal
        } else {
            shares_value(v15.principal, v3, v15.shares)
        };
        v15.shares = v15.shares - v3;
        v15.principal = v15.principal - v16;
        let v17 = v15.shares;
        let v18 = v15.principal;
        v14.shares = v14.shares - v3;
        let v19 = v14.shares;
        let v20 = 0x2::object::id<Bucket<T0>>(v14);
        let (v21, v22) = close<T0>(arg0, arg1, v12, arg5, arg8, arg9);
        let v23 = 0x2::coin::from_balance<T0>(v21, arg9);
        let v24 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, v2);
        let v25 = v19 == v24.dead_shares && v24.strategy_fee_owed == 0;
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::update_subscriber_investment(&arg1.service_cap, arg2, v13, v2, shares_value(v17, v22, v19));
        if (v25) {
            0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::remove_active_service(&arg1.service_cap, arg2, v2, arg8);
        };
        let v26 = Withdrawn{
            service_id        : v1,
            strategy_id       : v2,
            bucket_id         : v20,
            position_cap_id   : v13,
            shares_burned     : v3,
            amount            : 0x2::coin::value<T0>(&v23),
            ctokens_redeemed  : v10,
            principal_removed : v16,
            user_shares       : v17,
            user_principal    : v18,
            bucket_shares     : v19,
            bucket_ctokens    : ctokens<T0>(v14, arg5),
            supply            : v12.supply,
            equity            : v22,
            total_ctokens     : arg1.total_ctokens,
            timestamp_ms      : 0x2::clock::timestamp_ms(arg8),
            withdrawer        : 0x2::tx_context::sender(arg9),
        };
        (v23, v26)
    }

    fun shares_value(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun start_claim<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID) : ClaimPotato<T0> {
        assert_version<T0>(arg0);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        lock<T0>(v0);
        ClaimPotato<T0>{
            service_id    : 0x2::object::id<Service<T0>>(arg0),
            strategy_id   : arg1,
            claimed_value : 0,
        }
    }

    fun store_deposits_paused<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: bool, arg3: u8, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 6015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        v0.deposits_paused = arg2;
        let v1 = BucketDepositsPaused{
            service_id   : 0x2::object::id<Service<T0>>(arg0),
            strategy_id  : arg1,
            bucket_id    : 0x2::object::id<Bucket<T0>>(v0),
            paused       : arg2,
            actor        : arg3,
            caller       : 0x2::tx_context::sender(arg5),
            timestamp_ms : 0x2::clock::timestamp_ms(arg4),
        };
        0x2::event::emit<BucketDepositsPaused>(v1);
    }

    fun store_target<T0>(arg0: &mut Bucket<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u64, arg4: u8, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        arg0.target_bps = arg2;
        let v0 = TargetSet{
            service_id     : arg1,
            strategy_id    : arg0.strategy_id,
            bucket_id      : 0x2::object::id<Bucket<T0>>(arg0),
            old_target_bps : arg0.target_bps,
            new_target_bps : arg2,
            borrow_coin    : arg0.borrow_coin,
            limit_bps      : arg3,
            setter         : arg4,
            caller         : 0x2::tx_context::sender(arg6),
            timestamp_ms   : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<TargetSet>(v0);
    }

    fun supply<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg3: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : u64 {
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1);
        0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::deposit::deposit<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg2, arg3, &v0.position, arg4, arg5, arg6);
        let v1 = ctokens<T0>(v0, arg3) - ctokens<T0>(v0, arg3);
        arg0.total_ctokens = arg0.total_ctokens + v1;
        assert!((arg0.total_ctokens as u256) * exchange_rate<T0>(arg3) <= (arg0.deposit_cap as u256) * 1000000000000000000, 6022);
        v1
    }

    public fun supply_step<T0>(arg0: &mut LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg3: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: 0x2::coin::Coin<T0>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        assert_step<T0>(arg1, arg0, arg3);
        assert!(arg0.kind == 2 || is_deposit(arg0.kind), 6024);
        let v0 = supply<T0>(arg1, arg0.strategy_id, arg2, arg3, arg4, arg5, arg6);
        arg0.swap_in_value = arg0.swap_in_value + (supply_value(v0, exchange_rate<T0>(arg3)) as u256) * (arg0.p_t as u256);
    }

    fun supply_value(arg0: u64, arg1: u256) : u64 {
        (((arg0 as u256) * arg1 / 1000000000000000000) as u64)
    }

    public fun unpause<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert_market<T0>(arg1, arg2);
        arg1.peak_exchange_rate = exchange_rate<T0>(arg2);
        arg1.is_paused = false;
        let v0 = ServiceUnpaused{
            service_id             : 0x2::object::id<Service<T0>>(arg1),
            old_peak_exchange_rate : arg1.peak_exchange_rate,
            peak_exchange_rate     : arg1.peak_exchange_rate,
            timestamp_ms           : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<ServiceUnpaused>(v0);
    }

    public fun update_version<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>) {
        assert_version<T0>(arg1);
        arg1.version = 1;
    }

    fun whole_coin_gap_bps(arg0: u128, arg1: u128, arg2: u8, arg3: u8) : u256 {
        let v0 = (arg0 as u256) * 0x1::u256::pow(10, arg2);
        let v1 = (arg1 as u256) * 0x1::u256::pow(10, arg3);
        div_up(0x1::u256::diff(v0, v1) * (10000 as u256), 0x1::u256::min(v0, v1))
    }

    public fun withdraw<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg2: 0x2::object::ID, arg3: u64, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg5: &0x2::clock::Clock) : LeveragePotato<T0> {
        open_withdraw<T0>(arg0, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg1), arg2, arg3, 1, 0, 0, arg4, arg5)
    }

    public fun withdraw_for_bot_rebalance<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg2: u64, arg3: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0x2::clock::Clock) : LeveragePotato<T0> {
        open_withdraw<T0>(arg0, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg1), 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg1), arg2, 4, 0, 0, arg3, arg4)
    }

    public fun withdraw_for_bot_rebalance_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: u64, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let v0 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg2);
        let (v1, v2) = read_prices<T0>(arg0, arg1, v0, arg4, arg5, arg6, arg8);
        open_withdraw<T0>(arg0, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg2), v0, arg3, 4, v1, v2, arg7, arg8)
    }

    public fun withdraw_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg8: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg9: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, arg3, arg5, arg6, arg7, arg9);
        open_withdraw<T0>(arg0, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg2), arg3, arg4, 1, v0, v1, arg8, arg9)
    }

    public fun withdraw_step<T0>(arg0: &mut LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::app::ProtocolApp, arg3: &mut 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market::Market<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket>, arg4: &0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::coin_decimals_registry::CoinDecimalsRegistry, arg5: &0x144c57d6014488bc71c0902bddff482af090d13e2c61333ed903fe088220a92c::x_oracle::XOracle, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_step<T0>(arg1, arg0, arg3);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id);
        assert!(is_exit(arg0.kind) || arg0.kind == 2 && v0.target_bps < arg0.ratio_before, 6024);
        let v1 = (div_up((arg6 as u256) * 1000000000000000000, exchange_rate<T0>(arg3)) as u64);
        let v2 = 0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::withdraw::withdraw_as_coin<0xfe1d8929d13b00aaecd7642dec1c6d41cab82882a1b139efa46bf61dfd6380bf::market_type::MainMarket, T0>(arg2, arg3, &v0.position, arg4, v1, arg5, arg7, arg8);
        arg0.swap_out_value = arg0.swap_out_value + 0x1::u256::max((0x2::coin::value<T0>(&v2) as u256), div_up((v1 as u256) * exchange_rate<T0>(arg3), 1000000000000000000)) * (arg0.p_t as u256);
        arg1.total_ctokens = arg1.total_ctokens - v1;
        v2
    }

    // decompiled from Move bytecode v7
}

