module 0x2c09e7e351f88813150a1eede9cff622987901d4952f265b90d3aee5e96d985b::navi_service {
    struct ServiceCreated has copy, drop {
        service_id: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        storage_id: 0x2::object::ID,
        asset_id: u8,
        price_feed_id: 0x2::object::ID,
        platform_fee_bps: u64,
        strategy_fee_bps: u64,
        deposit_cap: u64,
        swap_slippage_bps: u64,
        dust_value_usd: u256,
        depeg_band_bps: u64,
        borrowing_enabled: bool,
        max_borrow_fee_bps: u64,
        timestamp_ms: u64,
    }

    struct BucketCreated has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        account: address,
        strategist_max_bps: 0x1::option::Option<u64>,
        emode_id: 0x1::option::Option<u64>,
        timestamp_ms: u64,
    }

    struct BorrowTableUpdated has copy, drop {
        service_id: 0x2::object::ID,
        coin: 0x1::type_name::TypeName,
        old_max_bps: 0x1::option::Option<u64>,
        new_max_bps: u64,
        asset_id: u8,
        old_emode_id: 0x1::option::Option<u64>,
        new_emode_id: u64,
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

    struct StrategistMaxLowered has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        old_max_bps: 0x1::option::Option<u64>,
        new_max_bps: u64,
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
        bucket_scaled: u256,
        supply: u64,
        equity: u64,
        total_scaled: u256,
        timestamp_ms: u64,
        depositor: address,
    }

    struct Withdrawn has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        shares_burned: u64,
        amount: u64,
        scaled_redeemed: u256,
        principal_removed: u64,
        user_shares: u64,
        user_principal: u64,
        bucket_shares: u64,
        bucket_scaled: u256,
        supply: u64,
        equity: u64,
        total_scaled: u256,
        timestamp_ms: u64,
        withdrawer: address,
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
        bucket_scaled: u256,
        supply: u64,
        equity: u64,
        fee_paid: u64,
        total_scaled: u256,
        timestamp_ms: u64,
    }

    struct RebalanceWithdrawal has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        position_cap_id: 0x2::object::ID,
        shares_burned: u64,
        amount: u64,
        scaled_redeemed: u256,
        principal_removed: u64,
        user_shares: u64,
        user_principal: u64,
        bucket_shares: u64,
        bucket_scaled: u256,
        supply: u64,
        equity: u64,
        total_scaled: u256,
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
        timestamp_ms: u64,
    }

    struct ForeignCollateralSwept has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        coin_type: 0x1::type_name::TypeName,
        amount: u64,
        dust_total: u64,
        timestamp_ms: u64,
        sender: address,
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
        scaled_redeemed: u256,
        strategy_fee_owed: u64,
        returned_to_holders: u64,
        total_scaled: u256,
        timestamp_ms: u64,
        collector: address,
    }

    struct ProtocolFeesCollected has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        amount: u64,
        scaled_redeemed: u256,
        protocol_fee_owed: u64,
        returned_to_holders: u64,
        total_scaled: u256,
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

    struct ServicePaused has copy, drop {
        service_id: 0x2::object::ID,
        timestamp_ms: u64,
    }

    struct ServiceUnpaused has copy, drop {
        service_id: 0x2::object::ID,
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
        scaled_redeemed: u256,
        amount: u64,
        reserve: u64,
        equity: u64,
        strategy_fee_owed: u64,
        protocol_fee_owed: u64,
        total_scaled: u256,
        timestamp_ms: u64,
    }

    struct BucketResumed has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        actor: u8,
        caller: address,
        amount: u64,
        scaled_minted: u256,
        bucket_scaled: u256,
        total_scaled: u256,
        timestamp_ms: u64,
    }

    struct DepositCapUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_cap: u64,
        new_cap: u64,
        timestamp_ms: u64,
    }

    struct SwapSlippageUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_bps: u64,
        new_bps: u64,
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

    struct MaxBorrowFeeUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_bps: u64,
        new_bps: u64,
        timestamp_ms: u64,
    }

    struct DustValueUpdated has copy, drop {
        service_id: 0x2::object::ID,
        old_value: u256,
        new_value: u256,
        timestamp_ms: u64,
    }

    struct RewardProgramClaimed has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        rule_ids: vector<address>,
        reward_coin: 0x1::type_name::TypeName,
        amount: u64,
        price: u128,
        dust_added: u64,
        parked: bool,
        dust_total: u64,
        timestamp_ms: u64,
    }

    struct RewardsCompounded has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        claimed_value: u256,
        amount: u64,
        price: u128,
        scaled_minted: u256,
        bucket_scaled: u256,
        supply: u64,
        debt: u64,
        p_b: u128,
        equity: u64,
        total_scaled: u256,
        timestamp_ms: u64,
        caller: address,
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
        swap_out_value: u256,
        swap_in_value: u256,
        fee_paid: u64,
        p_t: u128,
        p_b: u128,
        bucket_scaled: u256,
        total_scaled: u256,
        caller: address,
        timestamp_ms: u64,
    }

    struct ServiceUpdated<phantom T0> has copy, drop {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        bucket_id: 0x2::object::ID,
        shares: u64,
        dead_shares: u64,
        bucket_scaled: u256,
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
        total_scaled: u256,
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
        borrow_coin: 0x1::option::Option<0x1::type_name::TypeName>,
        p_t: u128,
        p_b: u128,
        swap_out_value: u256,
        swap_in_value: u256,
        price_gap_bps: u256,
        fee_paid: u64,
        held: 0x2::balance::Balance<T0>,
    }

    struct ClaimPotato<phantom T0> {
        service_id: 0x2::object::ID,
        strategy_id: 0x2::object::ID,
        claimed_value: u256,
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
        storage_id: 0x2::object::ID,
        asset_id: u8,
        buckets: 0x2::object_table::ObjectTable<0x2::object::ID, Bucket<T0>>,
        borrow_table: 0x2::vec_map::VecMap<0x1::type_name::TypeName, BorrowCoin>,
        swap_slippage_bps: u64,
        dust_value_usd: u256,
        depeg_band_bps: u64,
        borrowing_enabled: bool,
        max_borrow_fee_bps: u64,
        price_feed_id: 0x2::object::ID,
        total_scaled: u256,
        platform_fee_bps: u64,
        strategy_fee_bps: u64,
        deposit_cap: u64,
        is_paused: bool,
    }

    struct Bucket<phantom T0> has store, key {
        id: 0x2::object::UID,
        strategy_id: 0x2::object::ID,
        position: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap,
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
        reward_dust: 0x2::bag::Bag,
        locked: bool,
        counted_scaled: u256,
        deposits_paused: bool,
        snapshot: BucketSnapshot,
    }

    struct BucketSnapshot has copy, drop, store {
        scaled_supply: u256,
        supply_index: u256,
        supply: u64,
        scaled_debt: u256,
        borrow_index: u256,
        debt: u64,
        timestamp_ms: u64,
    }

    struct BorrowCoin has copy, drop, store {
        max_bps: u64,
        asset_id: u8,
        decimals: u8,
        emode_id: u64,
    }

    struct UserRecord has store {
        shares: u64,
        principal: u64,
    }

    public fun admin_lower_target<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg1);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg2), 7015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, arg2);
        assert!(arg3 <= v0.target_bps, 7004);
        let v1 = limit_bps<T0>(&arg1.borrow_table, v0);
        store_target<T0>(v0, 0x2::object::id<Service<T0>>(arg1), arg3, v1, 2, arg4, arg5);
    }

    fun assert_can_borrow<T0>(arg0: &Service<T0>, arg1: u256) {
        assert!(can_borrow<T0>(arg0, arg1), 7005);
    }

    fun assert_no_debt<T0>(arg0: &Bucket<T0>, arg1: &0x2::vec_map::VecMap<0x1::type_name::TypeName, BorrowCoin>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        if (0x1::option::is_none<0x1::type_name::TypeName>(&arg0.borrow_coin)) {
            return
        };
        let (_, v1) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg2, 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(arg1, 0x1::option::borrow<0x1::type_name::TypeName>(&arg0.borrow_coin)).asset_id, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.position));
        assert!(v1 == 0, 7027);
    }

    fun assert_potato<T0>(arg0: &Service<T0>, arg1: &LeveragePotato<T0>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        assert_version<T0>(arg0);
        assert!(arg1.service_id == 0x2::object::id<Service<T0>>(arg0), 7026);
        assert_storage<T0>(arg0, arg2);
    }

    fun assert_rebalance<T0>(arg0: &LeveragePotato<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato) {
        assert!(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg1) == arg0.strategy_id && 0x1::option::some<0x2::object::ID>(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg1)) == arg0.position_cap_id, 7029);
    }

    fun assert_reserve<T0>(arg0: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg1: u8) {
        assert!(arg1 < 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_reserves_count(arg0), 7040);
        assert!(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_coin_type(arg0, arg1) == 0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>()), 7040);
    }

    fun assert_rewards_claimed<T0>(arg0: &Service<T0>, arg1: 0x2::object::ID, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &0x2::clock::Clock) {
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1);
        let v1 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&v0.position);
        let v2 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_coin_type(arg2, arg0.asset_id);
        let (_, _, v5) = debt_of<T0>(v0, &arg0.borrow_table, arg2, arg4);
        let v6 = if (v5 > 0) {
            0x1::option::some<0x1::ascii::String>(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_coin_type(arg2, 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&v0.borrow_coin)).asset_id))
        } else {
            0x1::option::none<0x1::ascii::String>()
        };
        let (v7, _, v9, _, v11) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::parse_claimable_rewards(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::get_user_claimable_rewards(arg4, arg2, arg3, v1));
        let v12 = v11;
        let v13 = v9;
        let v14 = v7;
        let v15 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::pools(arg3);
        let v16 = 0;
        while (v16 < 0x1::vector::length<0x1::ascii::String>(&v14)) {
            let v17 = 0x1::vector::borrow<0x1::ascii::String>(&v14, v16);
            let v18 = *v17 == v2 || v6 == 0x1::option::some<0x1::ascii::String>(*v17);
            if (*0x1::vector::borrow<u256>(&v13, v16) > 0 && v18) {
                let (_, _, _, v22) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::get_pool_info(0x2::vec_map::get<0x1::ascii::String, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::AssetPool>(v15, v17));
                let v23 = 0x1::vector::borrow<vector<address>>(&v12, v16);
                let v24 = 0;
                while (v24 < 0x1::vector::length<address>(v23)) {
                    let (_, v26, v27, _, _, _, _, _, _, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::get_rule_info(0x2::vec_map::get<address, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Rule>(v22, 0x1::vector::borrow<address>(v23, v24)));
                    let v35 = if (*v17 == v2) {
                        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::constants::option_type_supply()
                    } else {
                        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::constants::option_type_borrow()
                    };
                    assert!(!v27 || v26 != v35, 7016);
                    v24 = v24 + 1;
                };
            };
            v16 = v16 + 1;
        };
    }

    fun assert_step<T0>(arg0: &Service<T0>, arg1: &LeveragePotato<T0>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        assert!(arg1.p_t > 0, 7024);
        assert_potato<T0>(arg0, arg1, arg2);
    }

    fun assert_storage<T0>(arg0: &Service<T0>, arg1: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg1) == arg0.storage_id, 7001);
    }

    fun assert_version<T0>(arg0: &Service<T0>) {
        assert!(arg0.version <= 2, 7000);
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

    fun borrow_fee_bps<T0>(arg0: &Service<T0>, arg1: 0x2::object::ID, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive) : u64 {
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::get_borrow_fee_v2(arg2, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&v0.position), 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&v0.borrow_coin)).asset_id, 10000)
    }

    public fun borrow_step<T0, T1>(arg0: &mut LeveragePotato<T0>, arg1: &Service<T0>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &mut 0x3::sui_system::SuiSystemState, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_step<T0>(arg1, arg0, arg2);
        assert!(is_deposit(arg0.kind) || arg0.kind == 2 && 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id).target_bps > arg0.ratio_before, 7024);
        assert_can_borrow<T0>(arg1, arg0.price_gap_bps);
        assert!(arg0.borrow_coin == 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_defining_ids<T1>()), 7006);
        let v0 = borrow_fee_bps<T0>(arg1, arg0.strategy_id, arg6);
        assert!(v0 <= arg1.max_borrow_fee_bps, 7038);
        let v1 = arg8;
        if (is_deposit(arg0.kind)) {
            let v2 = 0x1::u64::min(arg8, max_borrow_within(arg0.debt_due - arg0.debt_moved, v0));
            v1 = v2;
            if (v2 == 0) {
                return 0x2::coin::zero<T1>(arg10)
            };
        };
        let v3 = fee_at(v1, v0);
        arg0.debt_moved = arg0.debt_moved + v1 + v3;
        arg0.fee_paid = arg0.fee_paid + v3;
        arg0.swap_out_value = arg0.swap_out_value + (v1 as u256) * (arg0.p_b as u256);
        0x2::coin::from_balance<T1>(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::borrow_with_account_cap_v2<T1>(arg9, arg4, arg2, arg3, 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg1.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&arg0.borrow_coin)).asset_id, v1, arg5, arg6, &0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id).position, arg7, arg10), arg10)
    }

    fun bucket_value<T0>(arg0: &Bucket<T0>, arg1: &0x2::vec_map::VecMap<0x1::type_name::TypeName, BorrowCoin>, arg2: u8, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0x2::clock::Clock, arg6: u128, arg7: u128, arg8: u256) : BucketValue {
        let v0 = scaled_of(arg3, arg2, &arg0.position);
        let v1 = supply_index(arg3, arg2, arg5);
        let (_, _, v4) = debt_of<T0>(arg0, arg1, arg3, arg5);
        levered_value(supply_value<T0>(v0 - arg8, v1, arg4) + 0x2::balance::value<T0>(&arg0.reserve), v4, owed<T0>(arg0), arg6, arg7)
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

    public fun claim_dust<T0, T1>(arg0: &mut ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_version<T0>(arg1);
        assert!(0x1::type_name::with_defining_ids<T1>() != 0x1::type_name::with_defining_ids<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>(), 7042);
        assert!(arg0.service_id == 0x2::object::id<Service<T0>>(arg1), 7026);
        let v0 = read_claim_price<T0>(arg1, arg2, arg3, 0x1::type_name::with_defining_ids<T1>(), arg4, arg5);
        take_claimed<T0, T1>(arg0, arg1, v0, 0x2::balance::zero<T1>(), vector[], arg5, arg6)
    }

    public fun claim_program<T0, T1>(arg0: &mut ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T1>, arg8: vector<0x1::ascii::String>, arg9: vector<address>, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_version<T0>(arg1);
        assert!(0x1::type_name::with_defining_ids<T1>() != 0x1::type_name::with_defining_ids<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>(), 7042);
        assert!(arg0.service_id == 0x2::object::id<Service<T0>>(arg1), 7026);
        assert_storage<T0>(arg1, arg5);
        let v0 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::claim_reward_with_account_cap<T1>(arg10, arg6, arg5, arg7, arg8, arg9, &0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id).position);
        let v1 = read_claim_price<T0>(arg1, arg2, arg3, 0x1::type_name::with_defining_ids<T1>(), arg4, arg10);
        take_claimed<T0, T1>(arg0, arg1, v1, v0, arg9, arg10, arg11)
    }

    public fun claim_program_vsui<T0>(arg0: &mut ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::StakePool, arg6: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::Metadata<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>, arg10: vector<0x1::ascii::String>, arg11: vector<address>, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT> {
        assert_version<T0>(arg1);
        assert!(arg0.service_id == 0x2::object::id<Service<T0>>(arg1), 7026);
        assert_storage<T0>(arg1, arg7);
        let v0 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::claim_reward_with_account_cap<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>(arg12, arg8, arg7, arg9, arg10, arg11, &0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id).position);
        let v1 = 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::get_ratio_reverse(arg5, arg6);
        let v2 = if ((v1 as u256) < 1000000000) {
            0
        } else {
            v1
        };
        let v3 = vsui_price(read_claim_price<T0>(arg1, arg2, arg3, 0x1::type_name::with_defining_ids<0x2::sui::SUI>(), arg4, arg12), v2);
        take_claimed<T0, 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>(arg0, arg1, v3, v0, arg11, arg12, arg13)
    }

    fun close<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: BucketValue, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, u64) {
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
            borrow_coin     : v14,
            p_t             : v15,
            p_b             : v16,
            swap_out_value  : v17,
            swap_in_value   : v18,
            price_gap_bps   : _,
            fee_paid        : v20,
            held            : v21,
        } = arg0;
        let v22 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v1);
        v22.locked = false;
        let v23 = v22.target_bps;
        if (v2 == 2) {
            let v24 = if (arg2.ratio_bps > v23) {
                arg2.ratio_bps - v23
            } else {
                v23 - arg2.ratio_bps
            };
            assert!(v24 <= 50, 7009);
            assert!(arg2.ratio_bps <= limit_bps<T0>(&arg1.borrow_table, v22) || arg2.ratio_bps < v8, 7004);
            let v25 = if (v6 > arg2.equity) {
                v6 - arg2.equity
            } else {
                0
            };
            let v26 = (10000 as u256);
            let v27 = (arg1.swap_slippage_bps as u256);
            let v28 = (v15 as u256);
            let v29 = (2 as u256);
            let v30 = if (v23 < v8) {
                v26 - v27
            } else {
                v26
            };
            assert!((v25 as u256) * v28 * v30 <= ((0x1::u64::diff(arg2.debt, v9) as u256) * v27 + ((v20 as u256) + v29) * v26) * (v16 as u256) + v29 * v26 * v28, 7041);
        } else if (is_withdraw(v2)) {
            assert!(arg2.debt + v11 <= v9, 7031);
        } else {
            assert!(arg2.debt + 2 >= v9 + v11, 7031);
            if (v9 > 0) {
                let v31 = owed<T0>(v22);
                let v32 = (net_supply(v10, v31) as u256);
                let v33 = (net_supply(arg2.supply, v31) as u256);
                let v34 = (2 as u256) * v32;
                assert!((arg2.debt as u256) * v32 <= (v9 as u256) * v33 + v34, 7032);
                let v35 = 2 * (v12 as u256);
                let v36 = if (v33 > v35) {
                    v33 - v35
                } else {
                    0
                };
                assert!(v36 * (v9 as u256) <= (arg2.debt as u256) * v32 + v34, 7033);
            } else if (v11 > 0) {
                assert!(arg2.ratio_bps <= v23 + 1, 7032);
            };
        };
        let v37 = if (is_deposit(v2)) {
            arg2.equity
        } else {
            book_fees<T0>(v22, v0, arg1.platform_fee_bps, arg1.strategy_fee_bps, arg2.equity, arg5)
        };
        let v38 = scaled_of(arg3, arg1.asset_id, &v22.position);
        let v39 = LeverageMoved{
            service_id     : v0,
            strategy_id    : v1,
            bucket_id      : 0x2::object::id<Bucket<T0>>(v22),
            kind           : v2,
            target_bps     : v23,
            ratio_before   : v8,
            ratio_after    : arg2.ratio_bps,
            equity_before  : v6,
            equity         : v37,
            supply         : arg2.supply,
            debt           : arg2.debt,
            borrow_coin    : v14,
            swap_out_value : v17,
            swap_in_value  : v18,
            fee_paid       : v20,
            p_t            : v15,
            p_b            : v16,
            bucket_scaled  : v38,
            total_scaled   : arg1.total_scaled,
            caller         : 0x2::tx_context::sender(arg6),
            timestamp_ms   : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<LeverageMoved>(v39);
        emit_updated<T0>(arg1, v1, v15, v16, arg3, arg4, arg5);
        (v21, v37)
    }

    public fun collect_protocol_fees<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg8: &mut 0x3::sui_system::SuiSystemState, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let (v0, v1, v2, v3, v4) = redeem_owed<T0>(arg1, arg2, false, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        let v5 = v0;
        let v6 = ProtocolFeesCollected{
            service_id          : 0x2::object::id<Service<T0>>(arg1),
            strategy_id         : arg2,
            bucket_id           : v4,
            amount              : 0x2::coin::value<T0>(&v5),
            scaled_redeemed     : v1,
            protocol_fee_owed   : v2,
            returned_to_holders : v3,
            total_scaled        : arg1.total_scaled,
            timestamp_ms        : 0x2::clock::timestamp_ms(arg9),
            collector           : 0x2::tx_context::sender(arg10),
        };
        0x2::event::emit<ProtocolFeesCollected>(v6);
        v5
    }

    public fun collect_strategy_fees<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        let (v0, v1, v2, v3, v4) = redeem_owed<T0>(arg0, arg3, true, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        let v5 = v0;
        let v6 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
        if (v6.shares == v6.dead_shares && v2 == 0) {
            0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::remove_active_service(&arg0.service_cap, arg1, arg3, arg10);
        };
        let v7 = StrategyFeesCollected{
            service_id          : 0x2::object::id<Service<T0>>(arg0),
            strategy_id         : arg3,
            bucket_id           : v4,
            amount              : 0x2::coin::value<T0>(&v5),
            scaled_redeemed     : v1,
            strategy_fee_owed   : v2,
            returned_to_holders : v3,
            total_scaled        : arg0.total_scaled,
            timestamp_ms        : 0x2::clock::timestamp_ms(arg10),
            collector           : 0x2::tx_context::sender(arg11),
        };
        0x2::event::emit<StrategyFeesCollected>(v7);
        v5
    }

    fun count_scaled<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage) {
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        let v1 = v0.counted_scaled;
        let v2 = scaled_of(arg2, arg0.asset_id, &v0.position);
        v0.counted_scaled = v2;
        arg0.total_scaled = arg0.total_scaled - v1 + v2;
    }

    public fun create_service<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: u8, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert!(arg5 <= 10000, 7023);
        assert!(arg6 <= 10000, 7023);
        assert_reserve<T0>(arg2, arg4);
        let v0 = 0x1::type_name::with_defining_ids<T0>();
        let v1 = 0x2::object::new(arg8);
        let v2 = 0x2::object::uid_to_inner(&v1);
        let v3 = 0x1::vector::empty<0x1::type_name::TypeName>();
        0x1::vector::push_back<0x1::type_name::TypeName>(&mut v3, v0);
        let v4 = Service<T0>{
            id                 : v1,
            version            : 2,
            service_cap        : 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::create_service_cap(arg0, arg1, v2, v3, arg7, arg8),
            storage_id         : 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg2),
            asset_id           : arg4,
            buckets            : 0x2::object_table::new<0x2::object::ID, Bucket<T0>>(arg8),
            borrow_table       : 0x2::vec_map::empty<0x1::type_name::TypeName, BorrowCoin>(),
            swap_slippage_bps  : 0,
            dust_value_usd     : 0,
            depeg_band_bps     : 0,
            borrowing_enabled  : false,
            max_borrow_fee_bps : 0,
            price_feed_id      : 0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3),
            total_scaled       : 0,
            platform_fee_bps   : arg5,
            strategy_fee_bps   : arg6,
            deposit_cap        : 18446744073709551615,
            is_paused          : false,
        };
        let v5 = ServiceCreated{
            service_id         : v2,
            coin_type          : v0,
            storage_id         : v4.storage_id,
            asset_id           : arg4,
            price_feed_id      : v4.price_feed_id,
            platform_fee_bps   : arg5,
            strategy_fee_bps   : arg6,
            deposit_cap        : v4.deposit_cap,
            swap_slippage_bps  : v4.swap_slippage_bps,
            dust_value_usd     : v4.dust_value_usd,
            depeg_band_bps     : v4.depeg_band_bps,
            borrowing_enabled  : v4.borrowing_enabled,
            max_borrow_fee_bps : v4.max_borrow_fee_bps,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg7),
        };
        0x2::event::emit<ServiceCreated>(v5);
        0x2::transfer::share_object<Service<T0>>(v4);
    }

    fun debt_of<T0>(arg0: &Bucket<T0>, arg1: &0x2::vec_map::VecMap<0x1::type_name::TypeName, BorrowCoin>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0x2::clock::Clock) : (u256, u256, u64) {
        if (0x1::option::is_none<0x1::type_name::TypeName>(&arg0.borrow_coin)) {
            return (0, 0, 0)
        };
        let v0 = 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(arg1, 0x1::option::borrow<0x1::type_name::TypeName>(&arg0.borrow_coin));
        let (_, v2) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg2, v0.asset_id, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.position));
        if (v2 == 0) {
            return (0, 0, 0)
        };
        let (_, v4) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::dynamic_calculator::calculate_current_index(arg3, arg2, v0.asset_id);
        let v5 = if (v0.decimals < 9) {
            div_up(div_up(v2 * v4, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::ray_math::ray()), 0x1::u256::pow(10, 9 - v0.decimals))
        } else {
            div_up(v2 * v4, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::ray_math::ray()) * 0x1::u256::pow(10, v0.decimals - 9)
        };
        (v2, v4, (v5 as u64))
    }

    public fun deposit<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        open_deposit<T0>(arg0, arg1, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg2), arg3, arg4, 0, 0, 0, 0, arg5, arg6, arg7, arg8, arg9, arg10)
    }

    public fun deposit_for_bot_rebalance<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x1::option::Option<u64>, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        let v0 = 0x2::coin::from_balance<T0>(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::take_from_potato<T0>(arg3, &arg0.service_cap, arg2), arg9);
        open_deposit<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg3), 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg3), v0, 3, 0, 0, 0, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    public fun deposit_for_bot_rebalance_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x1::option::Option<u64>, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let v0 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg3);
        let (v1, v2) = read_prices<T0>(arg0, arg1, v0, arg4, arg5, arg6, arg11);
        let v3 = price_gap_bps<T0>(arg0, v0, arg4, v1, v2);
        let v4 = 0x2::coin::from_balance<T0>(0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::take_from_potato<T0>(arg3, &arg0.service_cap, arg2), arg12);
        open_deposit<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg3), v0, v4, 3, v1, v2, v3, arg7, arg8, arg9, arg10, arg11, arg12)
    }

    public fun deposit_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<T0>, arg5: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg11: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, arg3, arg5, arg6, arg7, arg12);
        let v2 = price_gap_bps<T0>(arg0, arg3, arg5, v0, v1);
        open_deposit<T0>(arg0, arg1, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg2), arg3, arg4, 0, v0, v1, v2, arg8, arg9, arg10, arg11, arg12, arg13)
    }

    fun div_up(arg0: u256, arg1: u256) : u256 {
        (arg0 + arg1 - 1) / arg1
    }

    public fun emergency_exit<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg8: &mut 0x3::sui_system::SuiSystemState, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        exit<T0>(arg1, arg2, 2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
    }

    public fun emergency_exit_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        exit<T0>(arg0, arg3, 0, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
    }

    fun emit_updated<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u128, arg3: u128, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0x2::clock::Clock) {
        let v0 = arg0.asset_id;
        let v1 = supply_index(arg4, v0, arg6);
        let v2 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        let v3 = scaled_of(arg4, v0, &v2.position);
        let v4 = supply_value<T0>(v3, v1, arg5) + 0x2::balance::value<T0>(&v2.reserve);
        let (v5, v6, v7) = debt_of<T0>(v2, &arg0.borrow_table, arg4, arg6);
        let v8 = BucketSnapshot{
            scaled_supply : v3,
            supply_index  : v1,
            supply        : v4,
            scaled_debt   : v5,
            borrow_index  : v6,
            debt          : v7,
            timestamp_ms  : 0x2::clock::timestamp_ms(arg6),
        };
        v2.snapshot = v8;
        let v9 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1);
        let (v10, v11) = if (v7 > 0 && arg2 == 0) {
            (0x1::option::none<u64>(), 0x1::option::none<u64>())
        } else {
            let v12 = levered_value(v4, v7, owed<T0>(v9), arg2, arg3);
            (0x1::option::some<u64>(v12.ratio_bps), 0x1::option::some<u64>(v12.equity))
        };
        let v13 = ServiceUpdated<T0>{
            service_id        : 0x2::object::id<Service<T0>>(arg0),
            strategy_id       : arg1,
            bucket_id         : 0x2::object::id<Bucket<T0>>(v9),
            shares            : v9.shares,
            dead_shares       : v9.dead_shares,
            bucket_scaled     : v3,
            supply            : v4,
            debt              : v7,
            ratio_bps         : v10,
            equity            : v11,
            strategy_fee_owed : v9.strategy_fee_owed,
            protocol_fee_owed : v9.protocol_fee_owed,
            reserve           : 0x2::balance::value<T0>(&v9.reserve),
            in_emergency      : v9.in_emergency,
            deposits_paused   : v9.deposits_paused,
            is_paused         : arg0.is_paused,
            total_scaled      : arg0.total_scaled,
            timestamp_ms      : 0x2::clock::timestamp_ms(arg6),
        };
        0x2::event::emit<ServiceUpdated<T0>>(v13);
    }

    fun exit<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg8: &mut 0x3::sui_system::SuiSystemState, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg3);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = arg0.asset_id;
        let v2 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v2.locked, 7028);
        assert!(!v2.in_emergency, 7020);
        assert_no_debt<T0>(v2, &arg0.borrow_table, arg3);
        let v3 = scaled_of(arg3, v1, &v2.position);
        let v4 = supply_index(arg3, v1, arg9);
        let v5 = supply_value<T0>(v3, v4, arg4);
        let v6 = if (v5 > 0) {
            let v7 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T0>(arg9, arg7, arg3, arg4, v1, v5, arg5, arg6, &v2.position, arg8, arg10);
            0x2::balance::join<T0>(&mut v2.reserve, v7);
            0x2::balance::value<T0>(&v7)
        } else {
            0
        };
        let v8 = scaled_of(arg3, v1, &v2.position);
        v2.in_emergency = true;
        let v9 = bucket_value<T0>(v2, &arg0.borrow_table, v1, arg3, arg4, arg9, 0, 0, 0);
        let v10 = book_fees<T0>(v2, v0, arg0.platform_fee_bps, arg0.strategy_fee_bps, v9.equity, arg9);
        count_scaled<T0>(arg0, arg1, arg3);
        let v11 = EmergencyExited{
            service_id        : v0,
            strategy_id       : arg1,
            bucket_id         : 0x2::object::id<Bucket<T0>>(v2),
            actor             : arg2,
            caller            : 0x2::tx_context::sender(arg10),
            scaled_redeemed   : v3 - v8,
            amount            : v6,
            reserve           : 0x2::balance::value<T0>(&v2.reserve),
            equity            : v10,
            strategy_fee_owed : v2.strategy_fee_owed,
            protocol_fee_owed : v2.protocol_fee_owed,
            total_scaled      : arg0.total_scaled,
            timestamp_ms      : 0x2::clock::timestamp_ms(arg9),
        };
        0x2::event::emit<EmergencyExited>(v11);
        emit_updated<T0>(arg0, arg1, 0, 0, arg3, arg4, arg9);
    }

    fun fee_at(arg0: u64, arg1: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (10000 as u128)) as u64)
    }

    public fun finish_bot_deposit<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) {
        assert_rebalance<T0>(&arg0, arg3);
        let (v0, v1) = settle_deposit<T0>(arg0, arg1, arg2, 3, arg4, arg5, arg6, arg7);
        let v2 = v0;
        let v3 = RebalanceDeposit{
            service_id      : v2.service_id,
            strategy_id     : v2.strategy_id,
            bucket_id       : v2.bucket_id,
            position_cap_id : v2.position_cap_id,
            amount          : v2.amount,
            shares_minted   : v2.shares_minted,
            user_shares     : v2.user_shares,
            principal_added : v2.principal_added,
            user_principal  : v2.user_principal,
            bucket_shares   : v2.bucket_shares,
            dead_shares     : v2.dead_shares,
            bucket_scaled   : v2.bucket_scaled,
            supply          : v2.supply,
            equity          : v2.equity,
            fee_paid        : v1,
            total_scaled    : v2.total_scaled,
            timestamp_ms    : v2.timestamp_ms,
        };
        0x2::event::emit<RebalanceDeposit>(v3);
    }

    public fun finish_bot_withdraw<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        assert_rebalance<T0>(&arg0, arg3);
        let (v0, v1) = settle_withdraw<T0>(arg0, arg1, arg2, 4, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        let v2 = v1;
        let v3 = RebalanceWithdrawal{
            service_id        : v2.service_id,
            strategy_id       : v2.strategy_id,
            bucket_id         : v2.bucket_id,
            position_cap_id   : v2.position_cap_id,
            shares_burned     : v2.shares_burned,
            amount            : v2.amount,
            scaled_redeemed   : v2.scaled_redeemed,
            principal_removed : v2.principal_removed,
            user_shares       : v2.user_shares,
            user_principal    : v2.user_principal,
            bucket_shares     : v2.bucket_shares,
            bucket_scaled     : v2.bucket_scaled,
            supply            : v2.supply,
            equity            : v2.equity,
            total_scaled      : v2.total_scaled,
            timestamp_ms      : v2.timestamp_ms,
        };
        0x2::event::emit<RebalanceWithdrawal>(v3);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::add_to_potato<T0>(arg3, &arg1.service_cap, 0x2::coin::into_balance<T0>(v0));
    }

    public fun finish_claim<T0>(arg0: ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: 0x2::coin::Coin<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg1);
        let ClaimPotato {
            service_id    : v0,
            strategy_id   : v1,
            claimed_value : v2,
        } = arg0;
        assert!(v0 == 0x2::object::id<Service<T0>>(arg1), 7026);
        assert_storage<T0>(arg1, arg7);
        let (_, _, v5) = debt_of<T0>(0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, v1), &arg1.borrow_table, arg7, arg11);
        let (v6, v7) = if (v5 > 0) {
            read_prices<T0>(arg1, arg2, v1, arg3, arg4, arg5, arg11)
        } else {
            assert!(0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3) == arg1.price_feed_id, 7002);
            (0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg2, 0x1::type_name::with_defining_ids<T0>(), arg4, arg11), 0)
        };
        let v8 = 0x2::coin::value<T0>(&arg6);
        assert!((v8 as u256) * (v6 as u256) * (10000 as u256) >= v2 * ((10000 - arg1.swap_slippage_bps) as u256), 7010);
        let v9 = arg1.asset_id;
        let v10 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v1);
        v10.locked = false;
        assert!(!v10.in_emergency, 7020);
        let v11 = scaled_of(arg7, v9, &v10.position);
        if (v8 > 0) {
            0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::deposit_with_account_cap<T0>(arg11, arg7, arg8, v9, arg6, arg9, arg10, &v10.position);
        } else {
            0x2::coin::destroy_zero<T0>(arg6);
        };
        let v12 = scaled_of(arg7, v9, &v10.position);
        let v13 = bucket_value<T0>(v10, &arg1.borrow_table, v9, arg7, arg8, arg11, v6, v7, 0);
        let v14 = book_fees<T0>(v10, v0, arg1.platform_fee_bps, arg1.strategy_fee_bps, v13.equity, arg11);
        count_scaled<T0>(arg1, v1, arg7);
        let v15 = RewardsCompounded{
            service_id    : v0,
            strategy_id   : v1,
            bucket_id     : 0x2::object::id<Bucket<T0>>(v10),
            claimed_value : v2,
            amount        : v8,
            price         : v6,
            scaled_minted : v12 - v11,
            bucket_scaled : v12,
            supply        : v13.supply,
            debt          : v13.debt,
            p_b           : v7,
            equity        : v14,
            total_scaled  : arg1.total_scaled,
            timestamp_ms  : 0x2::clock::timestamp_ms(arg11),
            caller        : 0x2::tx_context::sender(arg12),
        };
        0x2::event::emit<RewardsCompounded>(v15);
        emit_updated<T0>(arg1, v1, v6, v7, arg7, arg8, arg11);
    }

    public fun finish_deposit<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        let (v0, _) = settle_deposit<T0>(arg0, arg1, arg2, 0, arg3, arg4, arg5, arg6);
        0x2::event::emit<Deposited>(v0);
    }

    public fun finish_move<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        let v0 = revalue<T0>(arg1, &arg0, 2, arg2, arg3, arg4);
        let (v1, _) = close<T0>(arg0, arg1, v0, arg2, arg3, arg4, arg5);
        0x2::balance::destroy_zero<T0>(v1);
    }

    public fun finish_withdraw<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg8: &mut 0x3::sui_system::SuiSystemState, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        let (v0, v1) = settle_withdraw<T0>(arg0, arg1, arg2, 1, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        0x2::event::emit<Withdrawn>(v1);
        v0
    }

    fun first_lever_split(arg0: u64, arg1: u64, arg2: u64, arg3: u128, arg4: u128) : (u64, u64) {
        let v0 = (10000 as u256);
        let v1 = (arg1 as u256);
        let v2 = (((arg0 as u256) * v0 * (v0 - v1) / (v0 * (v0 - v1) + (arg2 as u256) * v1)) as u64);
        (v2, (div_up((v2 as u256) * v1 * (arg3 as u256), (v0 - v1) * (arg4 as u256)) as u64))
    }

    fun is_deposit(arg0: u8) : bool {
        arg0 == 0 || arg0 == 3
    }

    fun is_withdraw(arg0: u8) : bool {
        arg0 == 1 || arg0 == 4
    }

    fun levered_split(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u128, arg5: u128) : (u64, u64) {
        let v0 = (arg1 as u256) * (arg4 as u256);
        let v1 = (arg2 as u256) * (arg5 as u256);
        let v2 = (v0 - v1) * (10000 as u256);
        let v3 = (((arg0 as u256) * v2 / (v2 + (arg3 as u256) * v1)) as u64);
        (v3, (div_up((arg2 as u256) * (v3 as u256) * (arg4 as u256), v0 - v1) as u64))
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
        let v0 = if (0x1::option::is_some<0x1::type_name::TypeName>(&arg1.borrow_coin)) {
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

    public fun lower_strategist_max<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3), 7015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg3);
        assert!(arg4 <= limit_bps<T0>(&arg0.borrow_table, v0), 7008);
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

    fun max_borrow_within(arg0: u64, arg1: u64) : u64 {
        let v0 = (((arg0 as u128) * (10000 as u128) / ((10000 + arg1) as u128)) as u64);
        if (v0 < arg0 && v0 + 1 + fee_at(v0 + 1, arg1) <= arg0) {
            v0 + 1
        } else {
            v0
        }
    }

    public fun move_to_target<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: 0x2::object::ID, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &0x2::clock::Clock) : LeveragePotato<T0> {
        open_move<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    public fun move_to_target_by_bot<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalanceCap, arg1: &mut Service<T0>, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: 0x2::object::ID, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &0x2::clock::Clock) : LeveragePotato<T0> {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_rebalance_cap(arg2, arg0);
        open_move<T0>(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
    }

    fun net_supply(arg0: u64, arg1: u64) : u64 {
        if (arg0 > arg1) {
            arg0 - arg1
        } else {
            0
        }
    }

    fun open<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: u128, arg4: u128, arg5: u256, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v1.locked, 7028);
        v1.locked = true;
        let v2 = bucket_value<T0>(v1, &arg0.borrow_table, arg0.asset_id, arg6, arg7, arg8, arg3, arg4, arg5);
        let v3 = book_fees<T0>(v1, v0, arg0.platform_fee_bps, arg0.strategy_fee_bps, v2.equity, arg8);
        LeveragePotato<T0>{
            service_id      : v0,
            strategy_id     : arg1,
            kind            : arg2,
            position_cap_id : 0x1::option::none<0x2::object::ID>(),
            shares_in       : 0,
            deposited       : 0,
            equity_before   : v3,
            shares_before   : v1.shares,
            ratio_before    : v2.ratio_bps,
            debt_before     : v2.debt,
            supply_before   : v2.supply,
            debt_due        : 0,
            reserve         : 0,
            debt_moved      : 0,
            borrow_coin     : v1.borrow_coin,
            p_t             : arg3,
            p_b             : arg4,
            swap_out_value  : 0,
            swap_in_value   : 0,
            price_gap_bps   : 0,
            fee_paid        : 0,
            held            : 0x2::balance::zero<T0>(),
        }
    }

    fun open_bot_withdraw<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg2: u64, arg3: u128, arg4: u128, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg5);
        let v0 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg1);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, v0), 7015);
        if (!0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, v0).in_emergency) {
            assert_rewards_claimed<T0>(arg0, v0, arg5, arg7, arg8);
        };
        open_withdraw<T0>(arg0, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg1), v0, arg2, 4, arg3, arg4, arg5, arg6, arg8)
    }

    fun open_bucket<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: 0x1::option::Option<0x1::type_name::TypeName>, arg3: 0x1::option::Option<u64>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::create_account(arg6);
        let v1 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&v0);
        let v2 = if (0x1::option::is_some<0x1::type_name::TypeName>(&arg2)) {
            let v3 = *0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&arg2));
            0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::enter_emode_with_account_cap(arg4, v3.emode_id, &v0);
            assert!(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::is_passed_emode_restrictions(arg4, v1, arg0.asset_id, true, false) && 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::is_passed_emode_restrictions(arg4, v1, v3.asset_id, false, true), 7037);
            0x1::option::some<u64>(v3.emode_id)
        } else {
            0x1::option::none<u64>()
        };
        let v4 = BucketSnapshot{
            scaled_supply : 0,
            supply_index  : 0,
            supply        : 0,
            scaled_debt   : 0,
            borrow_index  : 0,
            debt          : 0,
            timestamp_ms  : 0x2::clock::timestamp_ms(arg5),
        };
        let v5 = Bucket<T0>{
            id                 : 0x2::object::new(arg6),
            strategy_id        : arg1,
            position           : v0,
            borrow_coin        : arg2,
            target_bps         : 0,
            strategist_max_bps : arg3,
            shares             : 0,
            dead_shares        : 0,
            users              : 0x2::table::new<0x2::object::ID, UserRecord>(arg6),
            last_fee_rate      : 1000000000000000000,
            reserve            : 0x2::balance::zero<T0>(),
            in_emergency       : false,
            strategy_fee_owed  : 0,
            protocol_fee_owed  : 0,
            reward_dust        : 0x2::bag::new(arg6),
            locked             : false,
            counted_scaled     : 0,
            deposits_paused    : false,
            snapshot           : v4,
        };
        let v6 = BucketCreated{
            service_id         : 0x2::object::id<Service<T0>>(arg0),
            strategy_id        : arg1,
            bucket_id          : 0x2::object::id<Bucket<T0>>(&v5),
            account            : v1,
            strategist_max_bps : arg3,
            emode_id           : v2,
            timestamp_ms       : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<BucketCreated>(v6);
        0x2::object_table::add<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1, v5);
    }

    fun open_bucket_ahead<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: 0x1::option::Option<0x1::type_name::TypeName>, arg5: u64, arg6: 0x1::option::Option<u64>, arg7: u8, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg3);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_active(arg1, arg2);
        assert!(!0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2), 7034);
        let v0 = if (0x1::option::is_some<0x1::type_name::TypeName>(&arg4)) {
            let v1 = 0x1::option::borrow<0x1::type_name::TypeName>(&arg4);
            assert!(0x2::vec_map::contains<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, v1), 7006);
            0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg0.borrow_table, v1).max_bps
        } else {
            0
        };
        if (0x1::option::is_some<u64>(&arg6)) {
            assert!(*0x1::option::borrow<u64>(&arg6) <= v0, 7008);
        };
        open_bucket<T0>(arg0, arg2, arg4, arg6, arg3, arg8, arg9);
        let v2 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg2);
        let v3 = limit_bps<T0>(&arg0.borrow_table, v2);
        assert!(arg5 <= v3, 7004);
        store_target<T0>(v2, 0x2::object::id<Service<T0>>(arg0), arg5, v3, arg7, arg8, arg9);
    }

    public fun open_bucket_by_agent<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AgentCap, arg3: 0x2::object::ID, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: 0x1::option::Option<0x1::type_name::TypeName>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_agent(arg1, arg3, arg2);
        open_bucket_ahead<T0>(arg0, arg1, arg3, arg4, arg5, arg6, 0x1::option::none<u64>(), 1, arg7, arg8);
    }

    public fun open_bucket_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: 0x1::option::Option<0x1::type_name::TypeName>, arg6: u64, arg7: 0x1::option::Option<u64>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        open_bucket_ahead<T0>(arg0, arg1, arg3, arg4, arg5, arg6, arg7, 0, arg8, arg9);
    }

    fun open_deposit<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: 0x2::coin::Coin<T0>, arg5: u8, arg6: u128, arg7: u128, arg8: u256, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg11: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg12: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg9);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_active(arg1, arg3);
        assert!(!arg0.is_paused, 7019);
        if (!0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3)) {
            open_bucket<T0>(arg0, arg3, 0x1::option::none<0x1::type_name::TypeName>(), 0x1::option::none<u64>(), arg9, arg13, arg14);
        };
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
        assert!(!v0.in_emergency, 7020);
        assert!(!v0.deposits_paused, 7030);
        if (v0.shares > 0) {
            assert_rewards_claimed<T0>(arg0, arg3, arg9, arg12, arg13);
        };
        let v1 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
        if (arg6 == 0) {
            assert_no_debt<T0>(v1, &arg0.borrow_table, arg9);
            assert!(v1.target_bps == 0 || v1.shares > v1.dead_shares, 7035);
        };
        let v2 = 0x2::coin::value<T0>(&arg4);
        let v3 = supply<T0>(arg0, arg3, arg4, arg9, arg10, arg11, arg12, arg13);
        let v4 = open<T0>(arg0, arg3, arg5, arg6, arg7, v3, arg9, arg10, arg13);
        v4.position_cap_id = 0x1::option::some<0x2::object::ID>(arg2);
        v4.deposited = v2;
        v4.price_gap_bps = arg8;
        if (arg6 == 0) {
            return v4
        };
        let v5 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg3);
        if (v4.debt_before > 0) {
            let v6 = net_supply(v4.supply_before, owed<T0>(v5));
            assert!(v4.equity_before > 0 && (v6 as u256) * (arg6 as u256) > (v4.debt_before as u256) * (arg7 as u256), 7012);
            let (v7, v8) = levered_split(v2, v6, v4.debt_before, arg0.swap_slippage_bps + borrow_fee_bps<T0>(arg0, arg3, arg12), arg6, arg7);
            v4.reserve = v2 - v7;
            v4.debt_due = v8;
        } else {
            let v9 = v5.target_bps;
            if (v9 > 0 && v4.shares_before == v5.dead_shares) {
                assert!(can_borrow<T0>(arg0, arg8) && v9 <= limit_bps<T0>(&arg0.borrow_table, v5), 7036);
                let (v10, v11) = first_lever_split(v2, v9, arg0.swap_slippage_bps + borrow_fee_bps<T0>(arg0, arg3, arg12), arg6, arg7);
                v4.reserve = v2 - v10;
                v4.debt_due = v11;
            };
        };
        v4
    }

    fun open_move<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg6);
        let (v0, v1) = read_prices<T0>(arg0, arg1, arg2, arg3, arg4, arg5, arg8);
        let v2 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2);
        assert!(!v2.in_emergency, 7020);
        let v3 = v2.target_bps;
        let v4 = limit_bps<T0>(&arg0.borrow_table, v2);
        let v5 = open<T0>(arg0, arg2, 2, v0, v1, 0, arg6, arg7, arg8);
        assert!(0x1::u64::diff(v5.ratio_before, v3) > 50 || v3 == 0 && v5.debt_before > 0, 7009);
        v5.price_gap_bps = price_gap_bps<T0>(arg0, arg2, arg3, v0, v1);
        if (v3 > v5.ratio_before) {
            assert!(v3 <= v4, 7004);
            assert_can_borrow<T0>(arg0, v5.price_gap_bps);
        };
        v5
    }

    fun open_withdraw<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: u64, arg4: u8, arg5: u128, arg6: u128, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg7);
        assert!(arg3 > 0, 7014);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2), 7015);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2);
        assert!(0x2::table::contains<0x2::object::ID, UserRecord>(&v0.users, arg1) && 0x2::table::borrow<0x2::object::ID, UserRecord>(&v0.users, arg1).shares >= arg3, 7015);
        if (arg5 == 0) {
            assert_no_debt<T0>(v0, &arg0.borrow_table, arg7);
        };
        let v1 = v0.dead_shares;
        let v2 = open<T0>(arg0, arg2, arg4, arg5, arg6, 0, arg7, arg8, arg9);
        v2.position_cap_id = 0x1::option::some<0x2::object::ID>(arg1);
        v2.shares_in = arg3;
        let v3 = if (v2.shares_before - arg3 <= v1) {
            v2.debt_before
        } else {
            (div_up((v2.debt_before as u256) * (arg3 as u256), (v2.shares_before as u256)) as u64)
        };
        v2.debt_due = v3;
        v2
    }

    fun owed<T0>(arg0: &Bucket<T0>) : u64 {
        arg0.strategy_fee_owed + arg0.protocol_fee_owed
    }

    public fun pause<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        arg1.is_paused = true;
        let v0 = ServicePaused{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            timestamp_ms : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<ServicePaused>(v0);
    }

    fun price_gap_bps<T0>(arg0: &Service<T0>, arg1: 0x2::object::ID, arg2: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg3: u128, arg4: u128) : u256 {
        whole_coin_gap_bps(arg3, arg4, 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::coin_decimals(arg2, 0x1::type_name::with_defining_ids<T0>()), 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::coin_decimals(arg2, *0x1::option::borrow<0x1::type_name::TypeName>(&0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1).borrow_coin)))
    }

    fun read_claim_price<T0>(arg0: &Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg3: 0x1::type_name::TypeName, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x2::clock::Clock) : u128 {
        assert!(0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg2) == arg0.price_feed_id, 7002);
        0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg2, arg1, arg3, arg4, arg5)
    }

    fun read_prices<T0>(arg0: &Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: 0x2::object::ID, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x2::clock::Clock) : (u128, u128) {
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2), 7015);
        assert!(0x2::object::id<0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed>(arg3) == arg0.price_feed_id, 7002);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg2);
        assert!(0x1::option::is_some<0x1::type_name::TypeName>(&v0.borrow_coin), 7006);
        (0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg1, 0x1::type_name::with_defining_ids<T0>(), arg4, arg6), 0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::read_price(arg3, arg1, *0x1::option::borrow<0x1::type_name::TypeName>(&v0.borrow_coin), arg5, arg6))
    }

    fun redeem_owed<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: bool, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg8: &mut 0x3::sui_system::SuiSystemState, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, u256, u64, u64, 0x2::object::ID) {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg3);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
        let v0 = arg0.asset_id;
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v1.locked, 7028);
        let v2 = if (arg2) {
            v1.strategy_fee_owed
        } else {
            v1.protocol_fee_owed
        };
        let (v3, v4, v5, v6) = if (v1.in_emergency) {
            let v7 = 0x1::u64::min(v2, 0x2::balance::value<T0>(&v1.reserve));
            assert!(v7 > 0, 7014);
            let v8 = v2 - v7;
            if (arg2) {
                v1.strategy_fee_owed = v8;
            } else {
                v1.protocol_fee_owed = v8;
            };
            (0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v1.reserve, v7), arg10), 0, v8, 0)
        } else {
            assert!(v2 > 1, 7014);
            if (arg2) {
                v1.strategy_fee_owed = 0;
            } else {
                v1.protocol_fee_owed = 0;
            };
            let v9 = scaled_of(arg3, v0, &v1.position);
            let v10 = 0x2::coin::from_balance<T0>(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T0>(arg9, arg7, arg3, arg4, v0, v2 - 1, arg5, arg6, &v1.position, arg8, arg10), arg10);
            let v11 = scaled_of(arg3, v0, &v1.position);
            (v10, v9 - v11, 0, v2 - 0x2::coin::value<T0>(&v10))
        };
        count_scaled<T0>(arg0, arg1, arg3);
        emit_updated<T0>(arg0, arg1, 0, 0, arg3, arg4, arg9);
        (v3, v4, v5, v6, 0x2::object::id<Bucket<T0>>(v1))
    }

    fun refresh<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: u128, arg4: u128, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg5);
        let v0 = 0x2::object::id<Service<T0>>(arg0);
        let v1 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg2);
        let v2 = 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::position_cap_id(arg2);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, v1), 7015);
        let v3 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, v1);
        assert!(0x2::table::contains<0x2::object::ID, UserRecord>(&v3.users, v2), 7015);
        assert!(!v3.locked, 7028);
        if (!v3.in_emergency) {
            assert_rewards_claimed<T0>(arg0, v1, arg5, arg7, arg8);
        };
        let v4 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, v1);
        if (arg3 == 0) {
            assert_no_debt<T0>(v4, &arg0.borrow_table, arg5);
        };
        let v5 = bucket_value<T0>(v4, &arg0.borrow_table, arg0.asset_id, arg5, arg6, arg8, arg3, arg4, 0);
        let v6 = book_fees<T0>(v4, v0, arg0.platform_fee_bps, arg0.strategy_fee_bps, v5.equity, arg8);
        let v7 = 0x2::table::borrow<0x2::object::ID, UserRecord>(&v4.users, v2).shares;
        let v8 = shares_value(v7, v6, v4.shares);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::update_subscriber_investment(&arg0.service_cap, arg1, v2, v1, v8);
        let v9 = RebalanceRefreshed{
            service_id      : v0,
            strategy_id     : v1,
            bucket_id       : 0x2::object::id<Bucket<T0>>(v4),
            position_cap_id : v2,
            value           : v8,
            user_shares     : v7,
            bucket_shares   : v4.shares,
            supply          : v5.supply,
            debt            : v5.debt,
            ratio_bps       : v5.ratio_bps,
            equity          : v6,
            p_t             : arg3,
            p_b             : arg4,
            timestamp_ms    : 0x2::clock::timestamp_ms(arg8),
        };
        0x2::event::emit<RebalanceRefreshed>(v9);
        emit_updated<T0>(arg0, v1, arg3, arg4, arg5, arg6, arg8);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::mark_refreshed(arg2, &arg0.service_cap);
    }

    public fun refresh_for_bot_rebalance<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg6: &0x2::clock::Clock) {
        refresh<T0>(arg0, arg1, arg2, 0, 0, arg3, arg4, arg5, arg6);
    }

    public fun refresh_for_bot_rebalance_levered<T0>(arg0: &mut Service<T0>, arg1: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg4: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &0x2::clock::Clock) {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg2), arg3, arg4, arg5, arg9);
        refresh<T0>(arg0, arg1, arg2, v0, v1, arg6, arg7, arg8, arg9);
    }

    public fun repay_step<T0, T1>(arg0: &mut LeveragePotato<T0>, arg1: &Service<T0>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: 0x2::coin::Coin<T1>, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        assert_step<T0>(arg1, arg0, arg2);
        assert!(arg0.kind != 2 || 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id).target_bps < arg0.ratio_before, 7024);
        assert!(arg0.borrow_coin == 0x1::option::some<0x1::type_name::TypeName>(0x1::type_name::with_defining_ids<T1>()), 7006);
        let v0 = is_withdraw(arg0.kind);
        let v1 = 0x2::coin::zero<T1>(arg9);
        let v2 = if (arg0.debt_due > arg0.debt_moved) {
            arg0.debt_due - arg0.debt_moved
        } else {
            0
        };
        if (v0 && 0x2::coin::value<T1>(&arg7) > v2) {
            0x2::coin::join<T1>(&mut v1, 0x2::coin::split<T1>(&mut arg7, 0x2::coin::value<T1>(&arg7) - v2, arg9));
        };
        if (0x2::coin::value<T1>(&arg7) == 0) {
            0x2::coin::join<T1>(&mut v1, arg7);
            return v1
        };
        let v3 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id);
        let (_, _, v6) = debt_of<T0>(v3, &arg1.borrow_table, arg2, arg8);
        let v7 = 0x2::coin::from_balance<T1>(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::repay_with_account_cap<T1>(arg8, arg4, arg2, arg3, 0x2::vec_map::get<0x1::type_name::TypeName, BorrowCoin>(&arg1.borrow_table, 0x1::option::borrow<0x1::type_name::TypeName>(&arg0.borrow_coin)).asset_id, arg7, arg5, arg6, &v3.position), arg9);
        let (_, _, v10) = debt_of<T0>(v3, &arg1.borrow_table, arg2, arg8);
        let v11 = v6 - v10;
        if (v0) {
            arg0.debt_moved = arg0.debt_moved + v11;
        };
        arg0.swap_in_value = arg0.swap_in_value + (0x1::u64::min(0x2::coin::value<T1>(&arg7) - 0x2::coin::value<T1>(&v7), v11) as u256) * (arg0.p_b as u256);
        0x2::coin::join<T1>(&mut v7, v1);
        v7
    }

    fun resume<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u8, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg3);
        assert!(!arg0.is_paused, 7019);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
        let v0 = arg0.asset_id;
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v1.locked, 7028);
        assert!(v1.in_emergency, 7021);
        let v2 = 0x2::balance::value<T0>(&v1.reserve);
        let v3 = scaled_of(arg3, v0, &v1.position);
        if (v2 > 0) {
            0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::deposit_with_account_cap<T0>(arg7, arg3, arg4, v0, 0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(&mut v1.reserve), arg8), arg5, arg6, &v1.position);
        };
        v1.in_emergency = false;
        let v4 = scaled_of(arg3, v0, &v1.position);
        count_scaled<T0>(arg0, arg1, arg3);
        let v5 = BucketResumed{
            service_id    : 0x2::object::id<Service<T0>>(arg0),
            strategy_id   : arg1,
            bucket_id     : 0x2::object::id<Bucket<T0>>(v1),
            actor         : arg2,
            caller        : 0x2::tx_context::sender(arg8),
            amount        : v2,
            scaled_minted : v4 - v3,
            bucket_scaled : v4,
            total_scaled  : arg0.total_scaled,
            timestamp_ms  : 0x2::clock::timestamp_ms(arg7),
        };
        0x2::event::emit<BucketResumed>(v5);
        emit_updated<T0>(arg0, arg1, 0, 0, arg3, arg4, arg7);
    }

    public fun resume_bucket<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: 0x2::object::ID, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        resume<T0>(arg1, arg2, 2, arg3, arg4, arg5, arg6, arg7, arg8);
    }

    public fun resume_bucket_by_creator<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        resume<T0>(arg0, arg3, 0, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    fun revalue<T0>(arg0: &Service<T0>, arg1: &LeveragePotato<T0>, arg2: u8, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0x2::clock::Clock) : BucketValue {
        assert_potato<T0>(arg0, arg1, arg3);
        assert!(arg1.kind == arg2, 7024);
        assert!(arg2 == 1 || arg1.swap_in_value * (10000 as u256) >= arg1.swap_out_value * ((10000 - arg0.swap_slippage_bps) as u256), 7010);
        let v0 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1.strategy_id);
        if (arg1.p_t == 0) {
            assert_no_debt<T0>(v0, &arg0.borrow_table, arg3);
        };
        bucket_value<T0>(v0, &arg0.borrow_table, arg0.asset_id, arg3, arg4, arg5, arg1.p_t, arg1.p_b, 0)
    }

    fun scaled_of(arg0: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg1: u8, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap) : u256 {
        let (v0, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg0, arg1, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(arg2));
        v0
    }

    public fun set_borrow_coin<T0, T1>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg4: u64, arg5: u8, arg6: u64, arg7: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert_storage<T0>(arg1, arg2);
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        assert!(v0 != 0x1::type_name::with_defining_ids<T0>(), 7006);
        assert!(arg4 <= 7500, 7023);
        assert_reserve<T1>(arg2, arg5);
        let (_, _, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_emode_asset_info(arg2, arg6, arg1.asset_id);
        let (_, _, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_emode_asset_info(arg2, arg6, arg5);
        let (v7, v8) = if (0x2::vec_map::contains<0x1::type_name::TypeName, BorrowCoin>(&arg1.borrow_table, &v0)) {
            let (_, v10) = 0x2::vec_map::remove<0x1::type_name::TypeName, BorrowCoin>(&mut arg1.borrow_table, &v0);
            let v11 = v10;
            (0x1::option::some<u64>(v11.max_bps), 0x1::option::some<u64>(v11.emode_id))
        } else {
            (0x1::option::none<u64>(), 0x1::option::none<u64>())
        };
        let v12 = BorrowCoin{
            max_bps  : arg4,
            asset_id : arg5,
            decimals : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::get_coin_decimal<T1>(arg3),
            emode_id : arg6,
        };
        0x2::vec_map::insert<0x1::type_name::TypeName, BorrowCoin>(&mut arg1.borrow_table, v0, v12);
        let v13 = BorrowTableUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            coin         : v0,
            old_max_bps  : v7,
            new_max_bps  : arg4,
            asset_id     : arg5,
            old_emode_id : v8,
            new_emode_id : arg6,
            timestamp_ms : 0x2::clock::timestamp_ms(arg7),
        };
        0x2::event::emit<BorrowTableUpdated>(v13);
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
        assert!(arg2 <= 500, 7023);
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
        assert!(arg2 <= 1000000000000000000, 7023);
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
        assert!(arg2 <= 10000, 7023);
        assert!(arg3 <= 10000, 7023);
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

    public fun set_max_borrow_fee<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: u64, arg3: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        assert!(arg2 <= 100, 7023);
        arg1.max_borrow_fee_bps = arg2;
        let v0 = MaxBorrowFeeUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_bps      : arg1.max_borrow_fee_bps,
            new_bps      : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<MaxBorrowFeeUpdated>(v0);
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
        assert!(arg2 <= 300, 7023);
        arg1.swap_slippage_bps = arg2;
        let v0 = SwapSlippageUpdated{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            old_bps      : arg1.swap_slippage_bps,
            new_bps      : arg2,
            timestamp_ms : 0x2::clock::timestamp_ms(arg3),
        };
        0x2::event::emit<SwapSlippageUpdated>(v0);
    }

    public fun set_target<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_creator(arg1, arg3, arg2);
        set_target_within_limit<T0>(arg0, arg3, arg4, 0, arg5, arg6);
    }

    public fun set_target_by_agent<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AgentCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0x2::clock::Clock, arg6: &0x2::tx_context::TxContext) {
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::assert_strategy_agent(arg1, arg3, arg2);
        set_target_within_limit<T0>(arg0, arg3, arg4, 1, arg5, arg6);
    }

    fun set_target_within_limit<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: u64, arg3: u8, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        let v1 = limit_bps<T0>(&arg0.borrow_table, v0);
        assert!(arg2 <= v1, 7004);
        store_target<T0>(v0, 0x2::object::id<Service<T0>>(arg0), arg2, v1, arg3, arg4, arg5);
    }

    fun settle_deposit<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: u8, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0x2::clock::Clock, arg7: &0x2::tx_context::TxContext) : (Deposited, u64) {
        let v0 = revalue<T0>(arg1, &arg0, arg3, arg4, arg5, arg6);
        assert!(!arg1.is_paused, 7019);
        let v1 = 0x2::object::id<Service<T0>>(arg1);
        let v2 = arg0.strategy_id;
        let v3 = *0x1::option::borrow<0x2::object::ID>(&arg0.position_cap_id);
        let v4 = arg0.equity_before;
        let v5 = arg0.shares_before;
        let v6 = arg0.deposited;
        let v7 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v2);
        let v8 = if (v5 == 0) {
            assert!(v0.equity > 2000, 7013);
            v7.dead_shares = 2000;
            v7.shares = v0.equity;
            v0.equity - 2000
        } else {
            let v9 = if (v0.equity > v4) {
                v0.equity - v4
            } else {
                0
            };
            let v10 = shares_value(v5, v9, v4);
            assert!(v10 > 0, 7012);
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
        let v16 = v7.dead_shares;
        let v17 = scaled_of(arg4, arg1.asset_id, &v7.position);
        let (v18, v19) = close<T0>(arg0, arg1, v0, arg4, arg5, arg6, arg7);
        0x2::balance::destroy_zero<T0>(v18);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::add_active_service(&arg1.service_cap, arg2, v2, arg6);
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::record_service_investment(&arg1.service_cap, arg2, v3, v2, 0x1::type_name::with_defining_ids<T0>());
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::update_subscriber_investment(&arg1.service_cap, arg2, v3, v2, shares_value(v13, v19, v15));
        let v20 = Deposited{
            service_id      : v1,
            strategy_id     : v2,
            bucket_id       : 0x2::object::id<Bucket<T0>>(v7),
            position_cap_id : v3,
            amount          : v6,
            shares_minted   : v8,
            user_shares     : v13,
            principal_added : v6,
            user_principal  : v14,
            bucket_shares   : v15,
            dead_shares     : v16,
            bucket_scaled   : v17,
            supply          : v0.supply,
            equity          : v19,
            total_scaled    : arg1.total_scaled,
            timestamp_ms    : 0x2::clock::timestamp_ms(arg6),
            depositor       : 0x2::tx_context::sender(arg7),
        };
        (v20, arg0.fee_paid)
    }

    fun settle_withdraw<T0>(arg0: LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg3: u8, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg8: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, Withdrawn) {
        let v0 = revalue<T0>(arg1, &arg0, arg3, arg4, arg5, arg10);
        let v1 = 0x2::object::id<Service<T0>>(arg1);
        let v2 = arg1.asset_id;
        let v3 = arg0.strategy_id;
        let v4 = arg0.shares_in;
        let v5 = arg0.shares_before;
        let v6 = (div_up((arg0.equity_before as u256) * ((v5 - v4) as u256), (v5 as u256)) as u64);
        assert!(v0.equity >= v6, 7011);
        let v7 = v0.equity - v6;
        let v8 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v3);
        let v9 = if (v8.in_emergency) {
            assert!(v7 > 0, 7014);
            0x2::balance::join<T0>(&mut arg0.held, 0x2::balance::split<T0>(&mut v8.reserve, v7));
            0
        } else {
            assert!(v7 > 1, 7014);
            let v10 = scaled_of(arg4, v2, &v8.position);
            0x2::balance::join<T0>(&mut arg0.held, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T0>(arg10, arg8, arg4, arg5, v2, v7 - 1, arg6, arg7, &v8.position, arg9, arg11));
            let v11 = scaled_of(arg4, v2, &v8.position);
            v10 - v11
        };
        count_scaled<T0>(arg1, v3, arg4);
        let v12 = *0x1::option::borrow<0x2::object::ID>(&arg0.position_cap_id);
        let v13 = bucket_value<T0>(0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, v3), &arg1.borrow_table, v2, arg4, arg5, arg10, arg0.p_t, arg0.p_b, 0);
        let v14 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, v3);
        let v15 = 0x2::table::borrow_mut<0x2::object::ID, UserRecord>(&mut v14.users, v12);
        assert!(v15.shares >= v4, 7015);
        let v16 = if (v4 == v15.shares) {
            v15.principal
        } else {
            shares_value(v15.principal, v4, v15.shares)
        };
        v15.shares = v15.shares - v4;
        v15.principal = v15.principal - v16;
        let v17 = v15.shares;
        let v18 = v15.principal;
        v14.shares = v14.shares - v4;
        let v19 = v14.shares;
        let v20 = scaled_of(arg4, v2, &v14.position);
        let v21 = 0x2::object::id<Bucket<T0>>(v14);
        let (v22, v23) = close<T0>(arg0, arg1, v13, arg4, arg5, arg10, arg11);
        let v24 = 0x2::coin::from_balance<T0>(v22, arg11);
        let v25 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, v3);
        let v26 = v19 == v25.dead_shares && v25.strategy_fee_owed == 0;
        0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::update_subscriber_investment(&arg1.service_cap, arg2, v12, v3, shares_value(v17, v23, v19));
        if (v26) {
            0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::remove_active_service(&arg1.service_cap, arg2, v3, arg10);
        };
        let v27 = Withdrawn{
            service_id        : v1,
            strategy_id       : v3,
            bucket_id         : v21,
            position_cap_id   : v12,
            shares_burned     : v4,
            amount            : 0x2::coin::value<T0>(&v24),
            scaled_redeemed   : v9,
            principal_removed : v16,
            user_shares       : v17,
            user_principal    : v18,
            bucket_shares     : v19,
            bucket_scaled     : v20,
            supply            : v13.supply,
            equity            : v23,
            total_scaled      : arg1.total_scaled,
            timestamp_ms      : 0x2::clock::timestamp_ms(arg10),
            withdrawer        : 0x2::tx_context::sender(arg11),
        };
        (v24, v27)
    }

    fun shares_value(arg0: u64, arg1: u64, arg2: u64) : u64 {
        (((arg0 as u128) * (arg1 as u128) / (arg2 as u128)) as u64)
    }

    public fun start_claim<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID) : ClaimPotato<T0> {
        assert_version<T0>(arg0);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v0.locked, 7028);
        v0.locked = true;
        ClaimPotato<T0>{
            service_id    : 0x2::object::id<Service<T0>>(arg0),
            strategy_id   : arg1,
            claimed_value : 0,
        }
    }

    fun store_deposits_paused<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: bool, arg3: u8, arg4: &0x2::clock::Clock, arg5: &0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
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
        assert!(!arg0.locked, 7028);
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

    fun supply<T0>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: 0x2::coin::Coin<T0>, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &0x2::clock::Clock) : u256 {
        let v0 = arg0.asset_id;
        let v1 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1);
        let v2 = scaled_of(arg3, v0, &v1.position);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::deposit_with_account_cap<T0>(arg7, arg3, arg4, v0, arg2, arg5, arg6, &v1.position);
        let v3 = scaled_of(arg3, v0, &v1.position);
        count_scaled<T0>(arg0, arg1, arg3);
        assert!(supply_value<T0>(arg0.total_scaled, supply_index(arg3, v0, arg7), arg4) <= arg0.deposit_cap, 7022);
        v3 - v2
    }

    fun supply_index(arg0: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg1: u8, arg2: &0x2::clock::Clock) : u256 {
        let (v0, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::dynamic_calculator::calculate_current_index(arg2, arg0, arg1);
        v0
    }

    public fun supply_step<T0>(arg0: &mut LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg6: 0x2::coin::Coin<T0>, arg7: &0x2::clock::Clock) {
        assert_step<T0>(arg1, arg0, arg2);
        assert!(arg0.kind == 2 || is_deposit(arg0.kind), 7024);
        let v0 = supply<T0>(arg1, arg0.strategy_id, arg6, arg2, arg3, arg4, arg5, arg7);
        arg0.swap_in_value = arg0.swap_in_value + (supply_value<T0>(v0, supply_index(arg2, arg1.asset_id, arg7), arg3) as u256) * (arg0.p_t as u256);
    }

    fun supply_value<T0>(arg0: u256, arg1: u256, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>) : u64 {
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::unnormal_amount<T0>(arg2, ((arg0 * arg1 / 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::ray_math::ray()) as u64))
    }

    public fun sweep_foreign_collateral<T0, T1>(arg0: &mut Service<T0>, arg1: 0x2::object::ID, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg6: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg7: &mut 0x3::sui_system::SuiSystemState, arg8: u8, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        assert_version<T0>(arg0);
        assert_storage<T0>(arg0, arg2);
        assert!(arg8 != arg0.asset_id, 7039);
        assert!(0x2::object_table::contains<0x2::object::ID, Bucket<T0>>(&arg0.buckets, arg1), 7015);
        let v0 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg0.buckets, arg1);
        assert!(!v0.locked, 7028);
        let (v1, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::get_user_balance(arg2, arg8, 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&v0.position));
        assert!(v1 > 0, 7014);
        let (v3, _) = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::dynamic_calculator::calculate_current_index(arg9, arg2, arg8);
        let v5 = (0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::ray_math::ray_mul(v1, v3) as u64);
        let v6 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::unnormal_amount<T1>(arg3, v5);
        let v7 = if (v6 == 0 || v5 - 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::normal_amount<T1>(arg3, v6) > 1000) {
            v6 + 1
        } else {
            v6
        };
        let v8 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T1>(arg9, arg6, arg2, arg3, arg8, v7, arg4, arg5, &v0.position, arg7, arg10);
        let v9 = 0x1::type_name::with_defining_ids<T1>();
        if (!0x2::bag::contains<0x1::type_name::TypeName>(&v0.reward_dust, v9)) {
            0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut v0.reward_dust, v9, 0x2::balance::zero<T1>());
        };
        let v10 = 0x2::bag::borrow_mut<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut v0.reward_dust, v9);
        0x2::balance::join<T1>(v10, v8);
        let v11 = ForeignCollateralSwept{
            service_id   : 0x2::object::id<Service<T0>>(arg0),
            strategy_id  : arg1,
            bucket_id    : 0x2::object::id<Bucket<T0>>(v0),
            coin_type    : v9,
            amount       : 0x2::balance::value<T1>(&v8),
            dust_total   : 0x2::balance::value<T1>(v10),
            timestamp_ms : 0x2::clock::timestamp_ms(arg9),
            sender       : 0x2::tx_context::sender(arg10),
        };
        0x2::event::emit<ForeignCollateralSwept>(v11);
    }

    fun take_claimed<T0, T1>(arg0: &mut ClaimPotato<T0>, arg1: &mut Service<T0>, arg2: u128, arg3: 0x2::balance::Balance<T1>, arg4: vector<address>, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T1> {
        let v0 = 0x1::type_name::with_defining_ids<T1>();
        let v1 = 0x2::object_table::borrow_mut<0x2::object::ID, Bucket<T0>>(&mut arg1.buckets, arg0.strategy_id);
        let v2 = 0;
        if (0x2::bag::contains<0x1::type_name::TypeName>(&v1.reward_dust, v0)) {
            let v3 = 0x2::bag::remove<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut v1.reward_dust, v0);
            v2 = 0x2::balance::value<T1>(&v3);
            0x2::balance::join<T1>(&mut arg3, v3);
        };
        let v4 = 0x2::balance::value<T1>(&arg3);
        let v5 = (v4 as u256) * (arg2 as u256);
        let v6 = v5 < arg1.dust_value_usd || v5 == 0;
        let v7 = if (v6) {
            if (v4 > 0) {
                0x2::bag::add<0x1::type_name::TypeName, 0x2::balance::Balance<T1>>(&mut v1.reward_dust, v0, 0x2::balance::withdraw_all<T1>(&mut arg3));
            };
            v4
        } else {
            arg0.claimed_value = arg0.claimed_value + v5;
            0
        };
        let v8 = RewardProgramClaimed{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            strategy_id  : arg0.strategy_id,
            bucket_id    : 0x2::object::id<Bucket<T0>>(v1),
            rule_ids     : arg4,
            reward_coin  : v0,
            amount       : 0x2::balance::value<T1>(&arg3),
            price        : arg2,
            dust_added   : v2,
            parked       : v6,
            dust_total   : v7,
            timestamp_ms : 0x2::clock::timestamp_ms(arg5),
        };
        0x2::event::emit<RewardProgramClaimed>(v8);
        0x2::coin::from_balance<T1>(arg3, arg6)
    }

    public fun unpause<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>, arg2: &0x2::clock::Clock) {
        assert_version<T0>(arg1);
        arg1.is_paused = false;
        let v0 = ServiceUnpaused{
            service_id   : 0x2::object::id<Service<T0>>(arg1),
            timestamp_ms : 0x2::clock::timestamp_ms(arg2),
        };
        0x2::event::emit<ServiceUnpaused>(v0);
    }

    public fun update_version<T0>(arg0: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::AdminCap, arg1: &mut Service<T0>) {
        assert_version<T0>(arg1);
        arg1.version = 2;
    }

    fun vsui_price(arg0: u128, arg1: u64) : u128 {
        (((arg0 as u256) * (arg1 as u256) / 1000000000) as u128)
    }

    fun whole_coin_gap_bps(arg0: u128, arg1: u128, arg2: u8, arg3: u8) : u256 {
        let v0 = (arg0 as u256) * 0x1::u256::pow(10, arg2);
        let v1 = (arg1 as u256) * 0x1::u256::pow(10, arg3);
        div_up(0x1::u256::diff(v0, v1) * (10000 as u256), 0x1::u256::min(v0, v1))
    }

    public fun withdraw<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg2: 0x2::object::ID, arg3: u64, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0x2::clock::Clock) : LeveragePotato<T0> {
        open_withdraw<T0>(arg0, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg1), arg2, arg3, 1, 0, 0, arg4, arg5, arg6)
    }

    public fun withdraw_for_bot_rebalance<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg2: u64, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg6: &0x2::clock::Clock) : LeveragePotato<T0> {
        open_bot_withdraw<T0>(arg0, arg1, arg2, 0, 0, arg3, arg4, arg5, arg6)
    }

    public fun withdraw_for_bot_rebalance_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::RebalancePotato, arg3: u64, arg4: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg5: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg8: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg9: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, 0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::strategy_id(arg2), arg4, arg5, arg6, arg10);
        open_bot_withdraw<T0>(arg0, arg2, arg3, v0, v1, arg7, arg8, arg9, arg10)
    }

    public fun withdraw_levered<T0>(arg0: &mut Service<T0>, arg1: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::Config, arg2: &0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap, arg3: 0x2::object::ID, arg4: u64, arg5: &0xfa8780ed947baea69025b14d28b8579486e0ab9e5a5964d5e8f983a8b339a6cb::price_feed::PriceFeed, arg6: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg7: &0x55300367a2d40813727ccac4ecee977a39fb9cdb46f2e6b2c354b9798f5de2c0::price_info::PriceInfoObject, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg9: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg10: &0x2::clock::Clock) : LeveragePotato<T0> {
        assert_version<T0>(arg0);
        let (v0, v1) = read_prices<T0>(arg0, arg1, arg3, arg5, arg6, arg7, arg10);
        open_withdraw<T0>(arg0, 0x2::object::id<0x4cfd8fd87be519098e47e8eb57791e3d78f97b1e0f4ab83d43c67b7f521b5a4b::diversify_core::PositionCap>(arg2), arg3, arg4, 1, v0, v1, arg8, arg9, arg10)
    }

    public fun withdraw_step<T0>(arg0: &mut LeveragePotato<T0>, arg1: &mut Service<T0>, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &mut 0x3::sui_system::SuiSystemState, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        assert_step<T0>(arg1, arg0, arg2);
        let v0 = arg1.asset_id;
        let v1 = 0x2::object_table::borrow<0x2::object::ID, Bucket<T0>>(&arg1.buckets, arg0.strategy_id);
        assert!(is_withdraw(arg0.kind) || arg0.kind == 2 && v1.target_bps < arg0.ratio_before, 7024);
        let v2 = supply_index(arg2, v0, arg9);
        let v3 = scaled_of(arg2, v0, &v1.position);
        let v4 = 0x2::coin::from_balance<T0>(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T0>(arg9, arg4, arg2, arg3, v0, arg8, arg5, arg6, &v1.position, arg7, arg10), arg10);
        let v5 = scaled_of(arg2, v0, &v1.position);
        arg0.swap_out_value = arg0.swap_out_value + (0x1::u64::max(0x2::coin::value<T0>(&v4), supply_value<T0>(v3, v2, arg3) - supply_value<T0>(v5, v2, arg3)) as u256) * (arg0.p_t as u256);
        count_scaled<T0>(arg1, arg0.strategy_id, arg2);
        v4
    }

    // decompiled from Move bytecode v7
}

