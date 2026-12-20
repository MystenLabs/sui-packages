module 0x5ec95b86aec0b1b3b3277383713ee1815a49303b16216d90688dbda5c8cb710a::vault {
    struct DepositEvent has copy, drop {
        vault_id: 0x2::object::ID,
        depositor: address,
        shares_minted: u64,
        amount_a: u64,
        amount_b: u64,
    }

    struct WithdrawEvent has copy, drop {
        vault_id: 0x2::object::ID,
        withdrawer: address,
        shares_burned: u64,
        amount_a_returned: u64,
        amount_b_returned: u64,
    }

    struct RebalanceEvent has copy, drop {
        vault_id: 0x2::object::ID,
        operator: address,
        old_lower_tick: u32,
        old_upper_tick: u32,
        new_lower_tick: u32,
        new_upper_tick: u32,
        timestamp_ms: u64,
    }

    struct FeeHarvestedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        gross_fee_a: u64,
        gross_fee_b: u64,
        performance_fee_a: u64,
        performance_fee_b: u64,
        compounded_amount_a: u64,
        compounded_amount_b: u64,
    }

    struct PerformanceFeePaidEvent has copy, drop {
        vault_id: 0x2::object::ID,
        treasury: address,
        fee_a: u64,
        fee_b: u64,
    }

    struct OperatorUpdatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        new_operator: address,
    }

    struct VersionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ExpectedPosKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PositionKey has copy, drop, store {
        dummy_field: bool,
    }

    struct OperatorEpochKey has copy, drop, store {
        dummy_field: bool,
    }

    struct PinnedPoolKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ExpectedPosTypeKey has copy, drop, store {
        dummy_field: bool,
    }

    struct StrictCustodyKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RebalanceFeesHarvestedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RebalanceSnapshotKey has copy, drop, store {
        dummy_field: bool,
    }

    struct ValueGuardKey has copy, drop, store {
        dummy_field: bool,
    }

    struct RebalanceSnapshot has copy, drop, store {
        pool_id: 0x2::object::ID,
        pre_value_b: u256,
        pre_sqrt_price: u128,
    }

    struct RebalanceReceipt<phantom T0, phantom T1> {
        vault_id: 0x2::object::ID,
    }

    struct DepositLiquidityReceipt<phantom T0, phantom T1> {
        vault_id: 0x2::object::ID,
    }

    struct WithdrawLiquidityReceipt<phantom T0, phantom T1> {
        vault_id: 0x2::object::ID,
        shares_burned: u64,
    }

    struct Vault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        balance_a: 0x2::balance::Balance<T0>,
        balance_b: 0x2::balance::Balance<T1>,
        total_shares: u64,
        fee_rate_bps: u64,
        fee_treasury: address,
        clmm_position_id: 0x1::option::Option<0x2::object::ID>,
        current_lower_tick: u32,
        current_upper_tick: u32,
        is_rebalancing: bool,
    }

    struct VaultShare<phantom T0, phantom T1> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        shares: u64,
    }

    struct VaultAdminCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct OperatorCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    fun absorb_pro_rata_idle<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x2::balance::Balance<T0>, arg2: &mut 0x2::balance::Balance<T1>, arg3: u128, arg4: u128) : (u64, u64) {
        assert!(arg4 > 0, 13);
        let v0 = 0x2::balance::value<T0>(&arg0.balance_a);
        let v1 = 0x2::balance::value<T1>(&arg0.balance_b);
        let v2 = if (v0 == 0) {
            0
        } else {
            to_u64_checked(mul_div_ceil_u256((arg3 as u256), (v0 as u256), (arg4 as u256)))
        };
        let v3 = if (v1 == 0) {
            0
        } else {
            to_u64_checked(mul_div_ceil_u256((arg3 as u256), (v1 as u256), (arg4 as u256)))
        };
        assert!(0x2::balance::value<T0>(arg1) >= v2 && 0x2::balance::value<T1>(arg2) >= v3, 13);
        if (v2 > 0) {
            0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::balance::split<T0>(arg1, v2));
        };
        if (v3 > 0) {
            0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::balance::split<T1>(arg2, v3));
        };
        (v2, v3)
    }

    public fun admin_cap_vault_id(arg0: &VaultAdminCap) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun assert_min_balance<T0>(arg0: &0x2::balance::Balance<T0>, arg1: u64) {
        assert!(0x2::balance::value<T0>(arg0) >= arg1, 15);
    }

    fun assert_operator_cap<T0, T1>(arg0: &OperatorCap, arg1: &Vault<T0, T1>) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 7);
        assert!(cap_operator_epoch(arg0) == vault_operator_epoch<T0, T1>(arg1), 20);
    }

    fun assert_pinned_pool<T0, T1>(arg0: &Vault<T0, T1>, arg1: 0x2::object::ID) {
        let v0 = PinnedPoolKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PinnedPoolKey>(&arg0.id, v0)) {
            let v1 = PinnedPoolKey{dummy_field: false};
            assert!(*0x2::dynamic_field::borrow<PinnedPoolKey, 0x2::object::ID>(&arg0.id, v1) == arg1, 14);
        };
    }

    fun assert_version<T0, T1>(arg0: &Vault<T0, T1>) {
        let v0 = VersionKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<VersionKey>(&arg0.id, v0), 16);
        let v1 = VersionKey{dummy_field: false};
        assert!(*0x2::dynamic_field::borrow<VersionKey, u64>(&arg0.id, v1) == 5, 16);
    }

    public fun balances<T0, T1>(arg0: &Vault<T0, T1>) : (u64, u64) {
        (0x2::balance::value<T0>(&arg0.balance_a), 0x2::balance::value<T1>(&arg0.balance_b))
    }

    public fun borrow_position<T0, T1, T2: store + key>(arg0: &Vault<T0, T1>) : &T2 {
        abort 17
    }

    fun cap_operator_epoch(arg0: &OperatorCap) : u64 {
        let v0 = OperatorEpochKey{dummy_field: false};
        if (0x2::dynamic_field::exists<OperatorEpochKey>(&arg0.id, v0)) {
            let v2 = OperatorEpochKey{dummy_field: false};
            *0x2::dynamic_field::borrow<OperatorEpochKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    fun checked_add_u64(arg0: u64, arg1: u64) : u64 {
        assert!(arg0 <= 18446744073709551615 - arg1, 19);
        arg0 + arg1
    }

    fun clear_rebalance_flags<T0, T1>(arg0: &mut Vault<T0, T1>) {
        let v0 = RebalanceFeesHarvestedKey{dummy_field: false};
        if (0x2::dynamic_field::exists<RebalanceFeesHarvestedKey>(&arg0.id, v0)) {
            let v1 = RebalanceFeesHarvestedKey{dummy_field: false};
            0x2::dynamic_field::remove<RebalanceFeesHarvestedKey, bool>(&mut arg0.id, v1);
        };
    }

    public fun clmm_position_id<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<0x2::object::ID> {
        arg0.clmm_position_id
    }

    fun collect_and_compound_cetus_fees_internal<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = PositionKey{dummy_field: false};
        let v1 = 0x2::dynamic_object_field::borrow<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.id, v0);
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2) == 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(v1), 14);
        assert_pinned_pool<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2));
        let (v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg1, arg2, v1, true);
        compound_fee_balances<T0, T1>(arg0, v2, v3, false, arg3)
    }

    fun collect_and_compound_turbos_fees_internal<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        assert_pinned_pool<T0, T1>(arg0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1));
        let v0 = PositionKey{dummy_field: false};
        let v1 = 0x2::dynamic_object_field::borrow_mut<PositionKey, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.id, v0);
        assert!(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1) == 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::pool_id(v1), 14);
        let (v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::collect_with_return_<T0, T1, T2>(arg1, arg2, v1, 18446744073709551615, 18446744073709551615, arg0.fee_treasury, arg3, arg4, arg5, arg6);
        compound_fee_balances<T0, T1>(arg0, 0x2::coin::into_balance<T0>(v2), 0x2::coin::into_balance<T1>(v3), false, arg6)
    }

    public fun compound_cetus_fees<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 13);
        assert!(arg0.total_shares > 0, 13);
        let (v1, v2) = collect_and_compound_cetus_fees_internal<T0, T1>(arg0, arg1, arg2, arg3);
        if (v1 > 0 || v2 > 0) {
            assert!(v1 >= 10 || v2 >= 10, 23);
        };
        (v1, v2)
    }

    fun compound_fee_balances<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>, arg3: bool, arg4: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let v1 = 0x2::balance::value<T1>(&arg2);
        if (v0 == 0 && v1 == 0) {
            0x2::balance::destroy_zero<T0>(arg1);
            0x2::balance::destroy_zero<T1>(arg2);
            if (arg3) {
                let v2 = 0x2::object::uid_to_inner(&arg0.id);
                let v3 = PerformanceFeePaidEvent{
                    vault_id : v2,
                    treasury : arg0.fee_treasury,
                    fee_a    : 0,
                    fee_b    : 0,
                };
                0x2::event::emit<PerformanceFeePaidEvent>(v3);
                let v4 = FeeHarvestedEvent{
                    vault_id            : v2,
                    gross_fee_a         : 0,
                    gross_fee_b         : 0,
                    performance_fee_a   : 0,
                    performance_fee_b   : 0,
                    compounded_amount_a : 0,
                    compounded_amount_b : 0,
                };
                0x2::event::emit<FeeHarvestedEvent>(v4);
            };
            return (0, 0)
        };
        let v5 = arg0.fee_rate_bps;
        let v6 = if (v0 == 0 || v5 == 0) {
            0
        } else {
            to_u64_checked(mul_div_u256((v0 as u256), (v5 as u256), 10000))
        };
        let v7 = if (v1 == 0 || v5 == 0) {
            0
        } else {
            to_u64_checked(mul_div_u256((v1 as u256), (v5 as u256), 10000))
        };
        if (v6 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg1, v6), arg4), arg0.fee_treasury);
        };
        if (v7 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg2, v7), arg4), arg0.fee_treasury);
        };
        0x2::balance::join<T0>(&mut arg0.balance_a, arg1);
        0x2::balance::join<T1>(&mut arg0.balance_b, arg2);
        let v8 = 0x2::object::uid_to_inner(&arg0.id);
        let v9 = PerformanceFeePaidEvent{
            vault_id : v8,
            treasury : arg0.fee_treasury,
            fee_a    : v6,
            fee_b    : v7,
        };
        0x2::event::emit<PerformanceFeePaidEvent>(v9);
        let v10 = FeeHarvestedEvent{
            vault_id            : v8,
            gross_fee_a         : v0,
            gross_fee_b         : v1,
            performance_fee_a   : v6,
            performance_fee_b   : v7,
            compounded_amount_a : 0x2::balance::value<T0>(&arg1),
            compounded_amount_b : 0x2::balance::value<T1>(&arg2),
        };
        0x2::event::emit<FeeHarvestedEvent>(v10);
        (v0, v1)
    }

    public fun compound_turbos_fees<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: u64, arg4: &0x2::clock::Clock, arg5: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg6: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 13);
        assert!(arg0.total_shares > 0, 13);
        let (v1, v2) = collect_and_compound_turbos_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        if (v1 > 0 || v2 > 0) {
            assert!(v1 >= 10 || v2 >= 10, 23);
        };
        (v1, v2)
    }

    public fun create_vault<T0, T1>(arg0: u64, arg1: address, arg2: &mut 0x2::tx_context::TxContext) {
        assert!(arg0 <= 2500, 4);
        assert!(arg1 != @0x0, 18);
        let v0 = 0x2::object::new(arg2);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = Vault<T0, T1>{
            id                 : v0,
            balance_a          : 0x2::balance::zero<T0>(),
            balance_b          : 0x2::balance::zero<T1>(),
            total_shares       : 0,
            fee_rate_bps       : arg0,
            fee_treasury       : arg1,
            clmm_position_id   : 0x1::option::none<0x2::object::ID>(),
            current_lower_tick : 0,
            current_upper_tick : 0,
            is_rebalancing     : false,
        };
        let v3 = VersionKey{dummy_field: false};
        0x2::dynamic_field::add<VersionKey, u64>(&mut v2.id, v3, 5);
        let v4 = VaultAdminCap{
            id       : 0x2::object::new(arg2),
            vault_id : v1,
        };
        let v5 = OperatorCap{
            id       : 0x2::object::new(arg2),
            vault_id : v1,
        };
        let v6 = 0x2::tx_context::sender(arg2);
        0x2::transfer::transfer<VaultAdminCap>(v4, v6);
        0x2::transfer::transfer<OperatorCap>(v5, v6);
        0x2::transfer::share_object<Vault<T0, T1>>(v2);
    }

    public fun create_vault_default<T0, T1>(arg0: address, arg1: &mut 0x2::tx_context::TxContext) {
        create_vault<T0, T1>(1000, arg0, arg1);
    }

    public fun current_ticks<T0, T1>(arg0: &Vault<T0, T1>) : (u32, u32) {
        (arg0.current_lower_tick, arg0.current_upper_tick)
    }

    public fun current_version() : u64 {
        5
    }

    public fun default_fee_bps() : u64 {
        1000
    }

    public fun deposit<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: &mut 0x2::tx_context::TxContext) : VaultShare<T0, T1> {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 11);
        let v1 = 0x2::coin::value<T0>(&arg1);
        let v2 = 0x2::coin::value<T1>(&arg2);
        assert!(v1 > 0 || v2 > 0, 1);
        let v3 = 0x2::balance::value<T0>(&arg0.balance_a);
        let v4 = 0x2::balance::value<T1>(&arg0.balance_b);
        let v5 = if (arg0.total_shares == 0) {
            let v6 = (v1 as u256) + (v2 as u256);
            assert!(v6 > (1000 as u256), 13);
            arg0.total_shares = 1000;
            to_u64_checked(v6) - 1000
        } else if (v3 > 0 && v4 > 0) {
            assert!(v1 > 0 && v2 > 0, 1);
            let v7 = mul_div_u256((v1 as u256), (arg0.total_shares as u256), (v3 as u256));
            let v8 = mul_div_u256((v2 as u256), (arg0.total_shares as u256), (v4 as u256));
            let v9 = if (v7 < v8) {
                v7
            } else {
                v8
            };
            let v10 = to_u64_checked(v9);
            assert!(v10 > 0, 2);
            let v11 = to_u64_checked(mul_div_ceil_u256((v10 as u256), (v3 as u256), (arg0.total_shares as u256)));
            let v12 = to_u64_checked(mul_div_ceil_u256((v10 as u256), (v4 as u256), (arg0.total_shares as u256)));
            let v13 = to_u64_checked(mul_div_u256((v11 as u256), (100 as u256), 10000));
            let v14 = if (v13 == 0) {
                1
            } else {
                v13
            };
            let v15 = to_u64_checked(mul_div_u256((v12 as u256), (100 as u256), 10000));
            let v16 = if (v15 == 0) {
                1
            } else {
                v15
            };
            assert!(v1 <= checked_add_u64(v11, v14), 21);
            assert!(v2 <= checked_add_u64(v12, v16), 21);
            v10
        } else if (v3 > 0) {
            assert!(v2 == 0, 21);
            to_u64_checked(mul_div_u256((v1 as u256), (arg0.total_shares as u256), (v3 as u256)))
        } else {
            assert!(v4 > 0, 13);
            assert!(v1 == 0, 21);
            to_u64_checked(mul_div_u256((v2 as u256), (arg0.total_shares as u256), (v4 as u256)))
        };
        assert!(v5 > 0, 2);
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg1));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg2));
        arg0.total_shares = checked_add_u64(arg0.total_shares, v5);
        let v17 = 0x2::object::uid_to_inner(&arg0.id);
        let v18 = DepositEvent{
            vault_id      : v17,
            depositor     : 0x2::tx_context::sender(arg3),
            shares_minted : v5,
            amount_a      : v1,
            amount_b      : v2,
        };
        0x2::event::emit<DepositEvent>(v18);
        VaultShare<T0, T1>{
            id       : 0x2::object::new(arg3),
            vault_id : v17,
            shares   : v5,
        }
    }

    public fun deposit_cetus_active<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: bool, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) : (VaultShare<T0, T1>, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 13);
        assert!(arg0.total_shares > 0, 13);
        assert!(arg5 > 0, 1);
        let (_, _) = collect_and_compound_cetus_fees_internal<T0, T1>(arg0, arg1, arg2, arg9);
        let v3 = 0x2::coin::into_balance<T0>(arg3);
        let v4 = 0x2::coin::into_balance<T1>(arg4);
        let v5 = PositionKey{dummy_field: false};
        let v6 = 0x2::dynamic_object_field::borrow_mut<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.id, v5);
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2) == 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(v6), 14);
        let v7 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(v6);
        assert!(v7 > 0, 13);
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg1, arg2, v6, arg5, arg6, arg8);
        let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v8);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut v3, v9), 0x2::balance::split<T1>(&mut v4, v10), v8);
        let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(v6);
        assert!(v11 > v7, 1);
        let v12 = v11 - v7;
        let v13 = &mut v3;
        let v14 = &mut v4;
        let (v15, v16) = absorb_pro_rata_idle<T0, T1>(arg0, v13, v14, v12, v7);
        let v17 = to_u64_checked(mul_div_u256((v12 as u256), (arg0.total_shares as u256), (v7 as u256)));
        assert!(v17 > 0, 2);
        assert!(v17 >= arg7, 15);
        arg0.total_shares = checked_add_u64(arg0.total_shares, v17);
        let v18 = 0x2::object::uid_to_inner(&arg0.id);
        let v19 = DepositEvent{
            vault_id      : v18,
            depositor     : 0x2::tx_context::sender(arg9),
            shares_minted : v17,
            amount_a      : v9 + v15,
            amount_b      : v10 + v16,
        };
        0x2::event::emit<DepositEvent>(v19);
        let v20 = VaultShare<T0, T1>{
            id       : 0x2::object::new(arg9),
            vault_id : v18,
            shares   : v17,
        };
        (v20, 0x2::coin::from_balance<T0>(v3, arg9), 0x2::coin::from_balance<T1>(v4, arg9))
    }

    public fun deposit_exact<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: 0x2::coin::Coin<T1>, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (VaultShare<T0, T1>, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 11);
        let v1 = 0x2::coin::value<T0>(&arg1);
        let v2 = 0x2::coin::value<T1>(&arg2);
        assert!(v1 > 0 || v2 > 0, 1);
        let v3 = 0x2::coin::into_balance<T0>(arg1);
        let v4 = 0x2::coin::into_balance<T1>(arg2);
        let v5 = 0x2::balance::value<T0>(&arg0.balance_a);
        let v6 = 0x2::balance::value<T1>(&arg0.balance_b);
        let (v7, v8, v9) = if (arg0.total_shares == 0) {
            let v10 = (v1 as u256) + (v2 as u256);
            assert!(v10 > (1000 as u256), 13);
            arg0.total_shares = 1000;
            (to_u64_checked(v10) - 1000, v1, v2)
        } else if (v5 > 0 && v6 > 0) {
            assert!(v1 > 0 && v2 > 0, 1);
            let v11 = mul_div_u256((v1 as u256), (arg0.total_shares as u256), (v5 as u256));
            let v12 = mul_div_u256((v2 as u256), (arg0.total_shares as u256), (v6 as u256));
            let v13 = if (v11 < v12) {
                v11
            } else {
                v12
            };
            let v14 = to_u64_checked(v13);
            assert!(v14 > 0, 2);
            let v15 = to_u64_checked(mul_div_ceil_u256((v14 as u256), (v5 as u256), (arg0.total_shares as u256)));
            let v16 = to_u64_checked(mul_div_ceil_u256((v14 as u256), (v6 as u256), (arg0.total_shares as u256)));
            let v17 = if (v15 > v1) {
                v1
            } else {
                v15
            };
            let v18 = if (v16 > v2) {
                v2
            } else {
                v16
            };
            (v14, v17, v18)
        } else if (v5 > 0) {
            assert!(v1 > 0, 1);
            (to_u64_checked(mul_div_u256((v1 as u256), (arg0.total_shares as u256), (v5 as u256))), v1, 0)
        } else {
            assert!(v6 > 0, 13);
            assert!(v2 > 0, 1);
            (to_u64_checked(mul_div_u256((v2 as u256), (arg0.total_shares as u256), (v6 as u256))), 0, v2)
        };
        assert!(v7 > 0, 2);
        assert!(v7 >= arg3, 15);
        if (v8 > 0) {
            0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::balance::split<T0>(&mut v3, v8));
        };
        if (v9 > 0) {
            0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::balance::split<T1>(&mut v4, v9));
        };
        arg0.total_shares = checked_add_u64(arg0.total_shares, v7);
        let v19 = 0x2::object::uid_to_inner(&arg0.id);
        let v20 = DepositEvent{
            vault_id      : v19,
            depositor     : 0x2::tx_context::sender(arg4),
            shares_minted : v7,
            amount_a      : v8,
            amount_b      : v9,
        };
        0x2::event::emit<DepositEvent>(v20);
        let v21 = VaultShare<T0, T1>{
            id       : 0x2::object::new(arg4),
            vault_id : v19,
            shares   : v7,
        };
        (v21, 0x2::coin::from_balance<T0>(v3, arg4), 0x2::coin::from_balance<T1>(v4, arg4))
    }

    public fun deposit_position<T0, T1, T2: store + key>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>, arg2: T2) {
        assert_operator_cap<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg1.id, v0), 11);
        arg1.clmm_position_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<T2>(&arg2));
        let v1 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::add<PositionKey, T2>(&mut arg1.id, v1, arg2);
    }

    public fun deposit_turbos_active<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg11: &mut 0x2::tx_context::TxContext) : (VaultShare<T0, T1>, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 13);
        assert!(arg0.total_shares > 0, 13);
        let v1 = 0x2::coin::value<T0>(&arg3);
        let v2 = 0x2::coin::value<T1>(&arg4);
        assert!(v1 > 0 || v2 > 0, 1);
        assert_pinned_pool<T0, T1>(arg0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1));
        let v3 = PositionKey{dummy_field: false};
        let v4 = 0x2::dynamic_object_field::borrow_mut<PositionKey, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.id, v3);
        assert!(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1) == 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::pool_id(v4), 14);
        let v5 = 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(v4);
        let v6 = 0x2::object::id_to_address(&v5);
        let (_, _, v9) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, v6);
        assert!(v9 > 0, 13);
        let v10 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
        0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v10, arg3);
        let v11 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
        0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v11, arg4);
        let (v12, v13) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::increase_liquidity_with_return_<T0, T1, T2>(arg1, arg2, v10, v11, v4, arg5, arg6, 0, 0, arg8, arg9, arg10, arg11);
        let (_, _, v16) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, v6);
        assert!(v16 > v9, 1);
        let v17 = v16 - v9;
        let v18 = 0x2::coin::into_balance<T1>(v13);
        let v19 = 0x2::coin::into_balance<T0>(v12);
        let (_, _) = collect_and_compound_turbos_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg8, arg9, arg10, arg11);
        let v22 = &mut v19;
        let v23 = &mut v18;
        let (_, _) = absorb_pro_rata_idle<T0, T1>(arg0, v22, v23, v17, v9);
        let v26 = to_u64_checked(mul_div_u256((v17 as u256), (arg0.total_shares as u256), (v9 as u256)));
        assert!(v26 > 0, 2);
        assert!(v26 >= arg7, 15);
        arg0.total_shares = checked_add_u64(arg0.total_shares, v26);
        let v27 = 0x2::object::uid_to_inner(&arg0.id);
        let v28 = 0x2::balance::value<T0>(&v19);
        let v29 = 0x2::balance::value<T1>(&v18);
        let v30 = if (v1 >= v28) {
            v1 - v28
        } else {
            0
        };
        let v31 = if (v2 >= v29) {
            v2 - v29
        } else {
            0
        };
        let v32 = DepositEvent{
            vault_id      : v27,
            depositor     : 0x2::tx_context::sender(arg11),
            shares_minted : v26,
            amount_a      : v30,
            amount_b      : v31,
        };
        0x2::event::emit<DepositEvent>(v32);
        let v33 = VaultShare<T0, T1>{
            id       : 0x2::object::new(arg11),
            vault_id : v27,
            shares   : v26,
        };
        (v33, 0x2::coin::from_balance<T0>(v19, arg11), 0x2::coin::from_balance<T1>(v18, arg11))
    }

    public fun fee_rate<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.fee_rate_bps
    }

    public fun fee_treasury<T0, T1>(arg0: &Vault<T0, T1>) : address {
        arg0.fee_treasury
    }

    public fun finish_cetus_rebalance<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: RebalanceReceipt<T0, T1>, arg2: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u32, arg6: u32, arg7: u128, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) {
        let RebalanceReceipt { vault_id: v0 } = arg1;
        assert_version<T0, T1>(arg0);
        assert!(!is_value_guard_enabled<T0, T1>(arg0), 17);
        let v1 = RebalanceSnapshotKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RebalanceSnapshotKey>(&arg0.id, v1), 12);
        assert!(v0 == 0x2::object::uid_to_inner(&arg0.id), 12);
        assert!(arg0.is_rebalancing, 10);
        assert!(tick_lt(arg5, arg6), 5);
        let v2 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v2), 11);
        clear_rebalance_flags<T0, T1>(arg0);
        let v3 = ExpectedPosTypeKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ExpectedPosTypeKey>(&arg0.id, v3)) {
            let v4 = ExpectedPosTypeKey{dummy_field: false};
            assert!(0x1::type_name::with_defining_ids<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>() == 0x2::dynamic_field::remove<ExpectedPosTypeKey, 0x1::type_name::TypeName>(&mut arg0.id, v4), 12);
        };
        assert_pinned_pool<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg2));
        let v5 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&arg2);
        assert!(v5 > 0, 13);
        assert!(v5 >= arg7, 15);
        arg0.is_rebalancing = false;
        arg0.clmm_position_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg2));
        let v6 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::add<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.id, v6, arg2);
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg3));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg4));
        arg0.current_lower_tick = arg5;
        arg0.current_upper_tick = arg6;
        let v7 = RebalanceEvent{
            vault_id       : v0,
            operator       : 0x2::tx_context::sender(arg9),
            old_lower_tick : arg0.current_lower_tick,
            old_upper_tick : arg0.current_upper_tick,
            new_lower_tick : arg5,
            new_upper_tick : arg6,
            timestamp_ms   : arg8,
        };
        0x2::event::emit<RebalanceEvent>(v7);
    }

    public fun finish_cetus_rebalance_checked<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: RebalanceReceipt<T0, T1>, arg3: 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u32, arg7: u32, arg8: u128, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        let RebalanceReceipt { vault_id: v0 } = arg2;
        assert_version<T0, T1>(arg0);
        assert!(v0 == 0x2::object::uid_to_inner(&arg0.id), 12);
        assert!(arg0.is_rebalancing, 10);
        assert!(tick_lt(arg6, arg7), 5);
        let v1 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v1), 11);
        let v2 = RebalanceSnapshotKey{dummy_field: false};
        assert!(0x2::dynamic_field::exists<RebalanceSnapshotKey>(&arg0.id, v2), 12);
        clear_rebalance_flags<T0, T1>(arg0);
        let v3 = RebalanceSnapshotKey{dummy_field: false};
        let v4 = 0x2::dynamic_field::remove<RebalanceSnapshotKey, RebalanceSnapshot>(&mut arg0.id, v3);
        let v5 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1);
        assert!(v5 == v4.pool_id, 14);
        assert_pinned_pool<T0, T1>(arg0, v5);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(&arg3) == v5, 14);
        let v6 = ExpectedPosTypeKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ExpectedPosTypeKey>(&arg0.id, v6)) {
            let v7 = ExpectedPosTypeKey{dummy_field: false};
            assert!(0x1::type_name::with_defining_ids<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>() == 0x2::dynamic_field::remove<ExpectedPosTypeKey, 0x1::type_name::TypeName>(&mut arg0.id, v7), 12);
        };
        let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&arg3);
        assert!(v8 > 0, 13);
        assert!(v8 >= arg8, 15);
        let (v9, v10) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_position_amounts_v2<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg3));
        assert!(value_in_coin_b((v9 as u256) + (0x2::coin::value<T0>(&arg4) as u256), (v10 as u256) + (0x2::coin::value<T1>(&arg5) as u256), v4.pre_sqrt_price) >= mul_div_u256(v4.pre_value_b, ((10000 - 200) as u256), 10000), 15);
        arg0.is_rebalancing = false;
        arg0.clmm_position_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg3));
        let v11 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::add<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.id, v11, arg3);
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg4));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg5));
        arg0.current_lower_tick = arg6;
        arg0.current_upper_tick = arg7;
        let v12 = RebalanceEvent{
            vault_id       : v0,
            operator       : 0x2::tx_context::sender(arg10),
            old_lower_tick : arg0.current_lower_tick,
            old_upper_tick : arg0.current_upper_tick,
            new_lower_tick : arg6,
            new_upper_tick : arg7,
            timestamp_ms   : arg9,
        };
        0x2::event::emit<RebalanceEvent>(v12);
    }

    public fun finish_deposit_liquidity<T0, T1, T2: store + key>(arg0: &mut Vault<T0, T1>, arg1: DepositLiquidityReceipt<T0, T1>, arg2: T2, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) : VaultShare<T0, T1> {
        abort 17
    }

    public fun finish_rebalance<T0, T1, T2: store + key>(arg0: &mut Vault<T0, T1>, arg1: RebalanceReceipt<T0, T1>, arg2: 0x1::option::Option<T2>, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u32, arg6: u32, arg7: u64, arg8: &mut 0x2::tx_context::TxContext) {
        let RebalanceReceipt { vault_id: v0 } = arg1;
        assert_version<T0, T1>(arg0);
        assert!(!is_strict_custody<T0, T1>(arg0), 17);
        assert!(!is_value_guard_enabled<T0, T1>(arg0), 17);
        let v1 = RebalanceSnapshotKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RebalanceSnapshotKey>(&arg0.id, v1), 12);
        assert!(v0 == 0x2::object::uid_to_inner(&arg0.id), 12);
        assert!(arg0.is_rebalancing, 10);
        assert!(tick_lt(arg5, arg6), 5);
        clear_rebalance_flags<T0, T1>(arg0);
        let v2 = ExpectedPosTypeKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ExpectedPosTypeKey>(&arg0.id, v2)) {
            let v3 = ExpectedPosTypeKey{dummy_field: false};
            if (0x1::option::is_some<T2>(&arg2)) {
                assert!(0x1::type_name::with_defining_ids<T2>() == 0x2::dynamic_field::remove<ExpectedPosTypeKey, 0x1::type_name::TypeName>(&mut arg0.id, v3), 12);
            };
        };
        arg0.is_rebalancing = false;
        if (0x1::option::is_some<T2>(&arg2)) {
            let v4 = 0x1::option::destroy_some<T2>(arg2);
            let v5 = PositionKey{dummy_field: false};
            assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v5), 11);
            arg0.clmm_position_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<T2>(&v4));
            let v6 = PositionKey{dummy_field: false};
            0x2::dynamic_object_field::add<PositionKey, T2>(&mut arg0.id, v6, v4);
        } else {
            0x1::option::destroy_none<T2>(arg2);
            if (arg0.total_shares > 0) {
                assert!(0x2::coin::value<T0>(&arg3) > 0 || 0x2::coin::value<T1>(&arg4) > 0, 13);
            };
            arg0.clmm_position_id = 0x1::option::none<0x2::object::ID>();
        };
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg3));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg4));
        arg0.current_lower_tick = arg5;
        arg0.current_upper_tick = arg6;
        let v7 = RebalanceEvent{
            vault_id       : 0x2::object::uid_to_inner(&arg0.id),
            operator       : 0x2::tx_context::sender(arg8),
            old_lower_tick : arg0.current_lower_tick,
            old_upper_tick : arg0.current_upper_tick,
            new_lower_tick : arg5,
            new_upper_tick : arg6,
            timestamp_ms   : arg7,
        };
        0x2::event::emit<RebalanceEvent>(v7);
    }

    public fun finish_turbos_rebalance<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: RebalanceReceipt<T0, T1>, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u32, arg7: u32, arg8: u128, arg9: u64, arg10: &mut 0x2::tx_context::TxContext) {
        let RebalanceReceipt { vault_id: v0 } = arg1;
        assert_version<T0, T1>(arg0);
        let v1 = RebalanceSnapshotKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RebalanceSnapshotKey>(&arg0.id, v1), 12);
        assert!(v0 == 0x2::object::uid_to_inner(&arg0.id), 12);
        assert!(arg0.is_rebalancing, 10);
        assert!(tick_lt(arg6, arg7), 5);
        let v2 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v2), 11);
        clear_rebalance_flags<T0, T1>(arg0);
        let v3 = ExpectedPosTypeKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ExpectedPosTypeKey>(&arg0.id, v3)) {
            let v4 = ExpectedPosTypeKey{dummy_field: false};
            assert!(0x1::type_name::with_defining_ids<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>() == 0x2::dynamic_field::remove<ExpectedPosTypeKey, 0x1::type_name::TypeName>(&mut arg0.id, v4), 12);
        };
        assert_pinned_pool<T0, T1>(arg0, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::pool_id(&arg3));
        let v5 = 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg3);
        let (_, _, v8) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, 0x2::object::id_to_address(&v5));
        assert!(v8 > 0, 13);
        assert!(v8 >= arg8, 15);
        arg0.is_rebalancing = false;
        arg0.clmm_position_id = 0x1::option::some<0x2::object::ID>(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg3));
        let v9 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::add<PositionKey, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.id, v9, arg3);
        0x2::balance::join<T0>(&mut arg0.balance_a, 0x2::coin::into_balance<T0>(arg4));
        0x2::balance::join<T1>(&mut arg0.balance_b, 0x2::coin::into_balance<T1>(arg5));
        arg0.current_lower_tick = arg6;
        arg0.current_upper_tick = arg7;
        let v10 = RebalanceEvent{
            vault_id       : v0,
            operator       : 0x2::tx_context::sender(arg10),
            old_lower_tick : arg0.current_lower_tick,
            old_upper_tick : arg0.current_upper_tick,
            new_lower_tick : arg6,
            new_upper_tick : arg7,
            timestamp_ms   : arg9,
        };
        0x2::event::emit<RebalanceEvent>(v10);
    }

    public fun finish_withdraw_liquidity<T0, T1, T2: store + key>(arg0: &mut Vault<T0, T1>, arg1: WithdrawLiquidityReceipt<T0, T1>, arg2: T2, arg3: u64, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        abort 17
    }

    public fun harvest_and_compound<T0, T1>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: &mut 0x2::tx_context::TxContext) {
        assert_operator_cap<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg1);
        assert!(!is_strict_custody<T0, T1>(arg1), 17);
        assert!(!arg1.is_rebalancing, 9);
        assert!(arg1.total_shares > 0, 13);
        let (_, _) = compound_fee_balances<T0, T1>(arg1, 0x2::coin::into_balance<T0>(arg2), 0x2::coin::into_balance<T1>(arg3), true, arg4);
    }

    public fun harvest_rebalance_fees<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &RebalanceReceipt<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: 0x2::coin::Coin<T1>, arg4: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_version<T0, T1>(arg0);
        assert!(arg1.vault_id == 0x2::object::uid_to_inner(&arg0.id), 12);
        assert!(arg0.is_rebalancing, 10);
        assert!(arg0.total_shares > 0, 13);
        let v0 = RebalanceFeesHarvestedKey{dummy_field: false};
        assert!(!0x2::dynamic_field::exists<RebalanceFeesHarvestedKey>(&arg0.id, v0), 22);
        let v1 = RebalanceFeesHarvestedKey{dummy_field: false};
        0x2::dynamic_field::add<RebalanceFeesHarvestedKey, bool>(&mut arg0.id, v1, true);
        let v2 = 0x2::coin::into_balance<T0>(arg2);
        let v3 = 0x2::coin::into_balance<T1>(arg3);
        let v4 = 0x2::balance::value<T0>(&v2);
        let v5 = 0x2::balance::value<T1>(&v3);
        let v6 = arg0.fee_rate_bps;
        let v7 = if (v4 == 0 || v6 == 0) {
            0
        } else {
            to_u64_checked(mul_div_u256((v4 as u256), (v6 as u256), 10000))
        };
        let v8 = if (v5 == 0 || v6 == 0) {
            0
        } else {
            to_u64_checked(mul_div_u256((v5 as u256), (v6 as u256), 10000))
        };
        if (v7 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v2, v7), arg4), arg0.fee_treasury);
        };
        if (v8 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v3, v8), arg4), arg0.fee_treasury);
        };
        let v9 = 0x2::object::uid_to_inner(&arg0.id);
        if (v4 > 0 || v5 > 0) {
            let v10 = PerformanceFeePaidEvent{
                vault_id : v9,
                treasury : arg0.fee_treasury,
                fee_a    : v7,
                fee_b    : v8,
            };
            0x2::event::emit<PerformanceFeePaidEvent>(v10);
            let v11 = FeeHarvestedEvent{
                vault_id            : v9,
                gross_fee_a         : v4,
                gross_fee_b         : v5,
                performance_fee_a   : v7,
                performance_fee_b   : v8,
                compounded_amount_a : 0x2::balance::value<T0>(&v2),
                compounded_amount_b : 0x2::balance::value<T1>(&v3),
            };
            0x2::event::emit<FeeHarvestedEvent>(v11);
        };
        (0x2::coin::from_balance<T0>(v2, arg4), 0x2::coin::from_balance<T1>(v3, arg4))
    }

    public fun has_position<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        let v0 = PositionKey{dummy_field: false};
        0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0)
    }

    public fun is_rebalancing<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        arg0.is_rebalancing
    }

    fun is_strict_custody<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        let v0 = StrictCustodyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<StrictCustodyKey>(&arg0.id, v0)) {
            let v2 = StrictCustodyKey{dummy_field: false};
            *0x2::dynamic_field::borrow<StrictCustodyKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    fun is_value_guard_enabled<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        let v0 = ValueGuardKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ValueGuardKey>(&arg0.id, v0)) {
            let v2 = ValueGuardKey{dummy_field: false};
            *0x2::dynamic_field::borrow<ValueGuardKey, bool>(&arg0.id, v2)
        } else {
            false
        }
    }

    public fun max_fee_bps() : u64 {
        2500
    }

    public fun merge_shares<T0, T1>(arg0: &mut VaultShare<T0, T1>, arg1: VaultShare<T0, T1>) {
        let VaultShare {
            id       : v0,
            vault_id : v1,
            shares   : v2,
        } = arg1;
        0x2::object::delete(v0);
        assert!(arg0.vault_id == v1, 3);
        arg0.shares = checked_add_u64(arg0.shares, v2);
    }

    public fun migrate_version<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 8);
        assert!(!arg1.is_rebalancing, 9);
        let v0 = VersionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VersionKey>(&arg1.id, v0)) {
            let v1 = VersionKey{dummy_field: false};
            let v2 = 0x2::dynamic_field::borrow_mut<VersionKey, u64>(&mut arg1.id, v1);
            assert!(*v2 < 5, 16);
            *v2 = 5;
        } else {
            let v3 = VersionKey{dummy_field: false};
            0x2::dynamic_field::add<VersionKey, u64>(&mut arg1.id, v3, 5);
        };
    }

    public fun minimum_liquidity() : u64 {
        1000
    }

    fun mul_div_ceil_u256(arg0: u256, arg1: u256, arg2: u256) : u256 {
        assert!(arg2 > 0, 13);
        let v0 = arg0 * arg1;
        if (v0 == 0) {
            0
        } else {
            (v0 - 1) / arg2 + 1
        }
    }

    fun mul_div_u256(arg0: u256, arg1: u256, arg2: u256) : u256 {
        assert!(arg2 > 0, 13);
        arg0 * arg1 / arg2
    }

    public fun operator_cap_vault_id(arg0: &OperatorCap) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun operator_epoch<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        vault_operator_epoch<T0, T1>(arg0)
    }

    public fun pin_pool<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>, arg2: 0x2::object::ID) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 8);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        let v0 = PinnedPoolKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PinnedPoolKey>(&arg1.id, v0)) {
            let v1 = PinnedPoolKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<PinnedPoolKey, 0x2::object::ID>(&mut arg1.id, v1) = arg2;
        } else {
            let v2 = PinnedPoolKey{dummy_field: false};
            0x2::dynamic_field::add<PinnedPoolKey, 0x2::object::ID>(&mut arg1.id, v2, arg2);
        };
    }

    public fun pinned_pool<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<0x2::object::ID> {
        let v0 = PinnedPoolKey{dummy_field: false};
        if (0x2::dynamic_field::exists<PinnedPoolKey>(&arg0.id, v0)) {
            let v2 = PinnedPoolKey{dummy_field: false};
            0x1::option::some<0x2::object::ID>(*0x2::dynamic_field::borrow<PinnedPoolKey, 0x2::object::ID>(&arg0.id, v2))
        } else {
            0x1::option::none<0x2::object::ID>()
        }
    }

    public fun position_id<T0, T1>(arg0: &Vault<T0, T1>) : 0x1::option::Option<0x2::object::ID> {
        arg0.clmm_position_id
    }

    public fun rebalance_value_guard<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        is_value_guard_enabled<T0, T1>(arg0)
    }

    public fun receipt_vault_id<T0, T1>(arg0: &RebalanceReceipt<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun record_rebalance<T0, T1>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>, arg2: u32, arg3: u32, arg4: u64, arg5: &mut 0x2::tx_context::TxContext) {
        assert_operator_cap<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        assert!(tick_lt(arg2, arg3), 5);
        arg1.current_lower_tick = arg2;
        arg1.current_upper_tick = arg3;
        let v0 = RebalanceEvent{
            vault_id       : 0x2::object::uid_to_inner(&arg1.id),
            operator       : 0x2::tx_context::sender(arg5),
            old_lower_tick : arg1.current_lower_tick,
            old_upper_tick : arg1.current_upper_tick,
            new_lower_tick : arg2,
            new_upper_tick : arg3,
            timestamp_ms   : arg4,
        };
        0x2::event::emit<RebalanceEvent>(v0);
    }

    public fun rotate_operator<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::object::uid_to_inner(&arg1.id);
        assert!(arg0.vault_id == v0, 8);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        assert!(arg2 != @0x0, 18);
        let v1 = checked_add_u64(vault_operator_epoch<T0, T1>(arg1), 1);
        let v2 = OperatorEpochKey{dummy_field: false};
        if (0x2::dynamic_field::exists<OperatorEpochKey>(&arg1.id, v2)) {
            let v3 = OperatorEpochKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<OperatorEpochKey, u64>(&mut arg1.id, v3) = v1;
        } else {
            let v4 = OperatorEpochKey{dummy_field: false};
            0x2::dynamic_field::add<OperatorEpochKey, u64>(&mut arg1.id, v4, v1);
        };
        let v5 = OperatorCap{
            id       : 0x2::object::new(arg3),
            vault_id : v0,
        };
        let v6 = OperatorEpochKey{dummy_field: false};
        0x2::dynamic_field::add<OperatorEpochKey, u64>(&mut v5.id, v6, v1);
        let v7 = OperatorUpdatedEvent{
            vault_id     : v0,
            new_operator : arg2,
        };
        0x2::event::emit<OperatorUpdatedEvent>(v7);
        0x2::transfer::transfer<OperatorCap>(v5, arg2);
    }

    public fun set_fee_rate<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>, arg2: u64) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 8);
        assert_version<T0, T1>(arg1);
        assert!(arg2 <= 2500, 4);
        arg1.fee_rate_bps = arg2;
    }

    public fun set_rebalance_value_guard<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>, arg2: bool) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 8);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        let v0 = ValueGuardKey{dummy_field: false};
        if (0x2::dynamic_field::exists<ValueGuardKey>(&arg1.id, v0)) {
            let v1 = ValueGuardKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<ValueGuardKey, bool>(&mut arg1.id, v1) = arg2;
        } else {
            let v2 = ValueGuardKey{dummy_field: false};
            0x2::dynamic_field::add<ValueGuardKey, bool>(&mut arg1.id, v2, arg2);
        };
    }

    public fun set_strict_rebalance_custody<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>, arg2: bool) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 8);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        let v0 = StrictCustodyKey{dummy_field: false};
        if (0x2::dynamic_field::exists<StrictCustodyKey>(&arg1.id, v0)) {
            let v1 = StrictCustodyKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<StrictCustodyKey, bool>(&mut arg1.id, v1) = arg2;
        } else {
            let v2 = StrictCustodyKey{dummy_field: false};
            0x2::dynamic_field::add<StrictCustodyKey, bool>(&mut arg1.id, v2, arg2);
        };
    }

    public fun set_treasury<T0, T1>(arg0: &VaultAdminCap, arg1: &mut Vault<T0, T1>, arg2: address) {
        assert!(arg0.vault_id == 0x2::object::uid_to_inner(&arg1.id), 8);
        assert_version<T0, T1>(arg1);
        assert!(arg2 != @0x0, 18);
        arg1.fee_treasury = arg2;
    }

    public fun share_shares<T0, T1>(arg0: &VaultShare<T0, T1>) : u64 {
        arg0.shares
    }

    public fun share_vault_id<T0, T1>(arg0: &VaultShare<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun split_share<T0, T1>(arg0: &mut VaultShare<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : VaultShare<T0, T1> {
        assert!(arg1 > 0, 2);
        assert!(arg0.shares > arg1, 6);
        arg0.shares = arg0.shares - arg1;
        VaultShare<T0, T1>{
            id       : 0x2::object::new(arg2),
            vault_id : arg0.vault_id,
            shares   : arg1,
        }
    }

    public fun start_cetus_rebalance<T0, T1>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, RebalanceReceipt<T0, T1>) {
        assert_operator_cap<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg1);
        assert!(!arg1.is_rebalancing, 9);
        let v0 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg3);
        assert_pinned_pool<T0, T1>(arg1, v0);
        let v1 = PositionKey{dummy_field: false};
        if (0x2::dynamic_object_field::exists<PositionKey>(&arg1.id, v1) && arg1.total_shares > 0) {
            let (_, _) = collect_and_compound_cetus_fees_internal<T0, T1>(arg1, arg2, arg3, arg4);
        };
        let v4 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3);
        let v5 = PositionKey{dummy_field: false};
        let (v6, v7) = if (0x2::dynamic_object_field::exists<PositionKey>(&arg1.id, v5)) {
            let v8 = PositionKey{dummy_field: false};
            let v9 = 0x2::dynamic_object_field::borrow<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg1.id, v8);
            assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(v9) == v0, 14);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_position_amounts_v2<T0, T1>(arg3, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(v9))
        } else {
            (0, 0)
        };
        let v10 = 0x2::balance::value<T0>(&arg1.balance_a);
        let v11 = 0x2::balance::value<T1>(&arg1.balance_b);
        arg1.is_rebalancing = true;
        let v12 = RebalanceSnapshotKey{dummy_field: false};
        let v13 = RebalanceSnapshot{
            pool_id        : v0,
            pre_value_b    : value_in_coin_b((v6 as u256) + (v10 as u256), (v7 as u256) + (v11 as u256), v4),
            pre_sqrt_price : v4,
        };
        0x2::dynamic_field::add<RebalanceSnapshotKey, RebalanceSnapshot>(&mut arg1.id, v12, v13);
        let v14 = PositionKey{dummy_field: false};
        let v15 = if (0x2::dynamic_object_field::exists<PositionKey>(&arg1.id, v14)) {
            let v16 = PositionKey{dummy_field: false};
            arg1.clmm_position_id = 0x1::option::none<0x2::object::ID>();
            let v17 = ExpectedPosTypeKey{dummy_field: false};
            0x2::dynamic_field::add<ExpectedPosTypeKey, 0x1::type_name::TypeName>(&mut arg1.id, v17, 0x1::type_name::with_defining_ids<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>());
            0x1::option::some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(0x2::dynamic_object_field::remove<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg1.id, v16))
        } else {
            0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>()
        };
        let v18 = RebalanceReceipt<T0, T1>{vault_id: 0x2::object::uid_to_inner(&arg1.id)};
        (v15, 0x2::coin::take<T0>(&mut arg1.balance_a, v10, arg4), 0x2::coin::take<T1>(&mut arg1.balance_b, v11, arg4), v18)
    }

    public fun start_deposit_liquidity<T0, T1, T2: store + key>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>) : (T2, DepositLiquidityReceipt<T0, T1>) {
        abort 17
    }

    public fun start_rebalance<T0, T1, T2: store + key>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : (0x1::option::Option<T2>, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, RebalanceReceipt<T0, T1>) {
        assert_operator_cap<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg1);
        assert!(!is_value_guard_enabled<T0, T1>(arg1), 17);
        assert!(!arg1.is_rebalancing, 9);
        arg1.is_rebalancing = true;
        let v0 = PositionKey{dummy_field: false};
        let v1 = if (0x2::dynamic_object_field::exists<PositionKey>(&arg1.id, v0)) {
            let v2 = PositionKey{dummy_field: false};
            arg1.clmm_position_id = 0x1::option::none<0x2::object::ID>();
            let v3 = ExpectedPosTypeKey{dummy_field: false};
            0x2::dynamic_field::add<ExpectedPosTypeKey, 0x1::type_name::TypeName>(&mut arg1.id, v3, 0x1::type_name::with_defining_ids<T2>());
            0x1::option::some<T2>(0x2::dynamic_object_field::remove<PositionKey, T2>(&mut arg1.id, v2))
        } else {
            0x1::option::none<T2>()
        };
        let v4 = RebalanceReceipt<T0, T1>{vault_id: 0x2::object::uid_to_inner(&arg1.id)};
        (v1, 0x2::coin::take<T0>(&mut arg1.balance_a, 0x2::balance::value<T0>(&arg1.balance_a), arg2), 0x2::coin::take<T1>(&mut arg1.balance_b, 0x2::balance::value<T1>(&arg1.balance_b), arg2), v4)
    }

    public fun start_withdraw_liquidity<T0, T1, T2: store + key>(arg0: &OperatorCap, arg1: &mut Vault<T0, T1>, arg2: VaultShare<T0, T1>, arg3: &mut 0x2::tx_context::TxContext) : (T2, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>, WithdrawLiquidityReceipt<T0, T1>) {
        abort 17
    }

    public fun strict_rebalance_custody<T0, T1>(arg0: &Vault<T0, T1>) : bool {
        is_strict_custody<T0, T1>(arg0)
    }

    fun tick_lt(arg0: u32, arg1: u32) : bool {
        arg0 ^ 2147483648 < arg1 ^ 2147483648
    }

    fun to_u128_checked(arg0: u256) : u128 {
        assert!(arg0 <= 340282366920938463463374607431768211455, 19);
        (arg0 as u128)
    }

    fun to_u64_checked(arg0: u256) : u64 {
        assert!(arg0 <= 18446744073709551615, 19);
        (arg0 as u64)
    }

    public fun total_shares<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        arg0.total_shares
    }

    fun value_in_coin_b(arg0: u256, arg1: u256, arg2: u128) : u256 {
        let v0 = (arg2 as u256);
        let v1 = (v0 * v0 >> 64) * 1000000000000000000 >> 64;
        let v2 = if (arg0 == 0 || v1 == 0) {
            0
        } else {
            mul_div_u256(arg0, v1, 1000000000000000000)
        };
        v2 + arg1
    }

    fun vault_operator_epoch<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        let v0 = OperatorEpochKey{dummy_field: false};
        if (0x2::dynamic_field::exists<OperatorEpochKey>(&arg0.id, v0)) {
            let v2 = OperatorEpochKey{dummy_field: false};
            *0x2::dynamic_field::borrow<OperatorEpochKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun vault_version<T0, T1>(arg0: &Vault<T0, T1>) : u64 {
        let v0 = VersionKey{dummy_field: false};
        if (0x2::dynamic_field::exists<VersionKey>(&arg0.id, v0)) {
            let v2 = VersionKey{dummy_field: false};
            *0x2::dynamic_field::borrow<VersionKey, u64>(&arg0.id, v2)
        } else {
            0
        }
    }

    public fun withdraw<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: VaultShare<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let VaultShare {
            id       : v0,
            vault_id : v1,
            shares   : v2,
        } = arg1;
        0x2::object::delete(v0);
        assert!(v1 == 0x2::object::uid_to_inner(&arg0.id), 3);
        assert!(v2 > 0, 2);
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v3 = PositionKey{dummy_field: false};
        assert!(!0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v3), 11);
        assert!(arg0.total_shares > v2, 6);
        let v4 = to_u64_checked(mul_div_u256((v2 as u256), (0x2::balance::value<T0>(&arg0.balance_a) as u256), (arg0.total_shares as u256)));
        let v5 = to_u64_checked(mul_div_u256((v2 as u256), (0x2::balance::value<T1>(&arg0.balance_b) as u256), (arg0.total_shares as u256)));
        arg0.total_shares = arg0.total_shares - v2;
        let v6 = WithdrawEvent{
            vault_id          : v1,
            withdrawer        : 0x2::tx_context::sender(arg2),
            shares_burned     : v2,
            amount_a_returned : v4,
            amount_b_returned : v5,
        };
        0x2::event::emit<WithdrawEvent>(v6);
        (0x2::coin::take<T0>(&mut arg0.balance_a, v4, arg2), 0x2::coin::take<T1>(&mut arg0.balance_b, v5, arg2))
    }

    public fun withdraw_cetus_active<T0, T1>(arg0: &mut Vault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: VaultShare<T0, T1>, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 13);
        let VaultShare {
            id       : v1,
            vault_id : v2,
            shares   : v3,
        } = arg3;
        0x2::object::delete(v1);
        let v4 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(v2 == v4, 3);
        assert!(v3 > 0, 2);
        assert!(arg0.total_shares > v3, 6);
        let (_, _) = collect_and_compound_cetus_fees_internal<T0, T1>(arg0, arg1, arg2, arg7);
        let v7 = arg0.total_shares;
        let v8 = to_u64_checked(mul_div_u256((v3 as u256), (0x2::balance::value<T0>(&arg0.balance_a) as u256), (v7 as u256)));
        let v9 = to_u64_checked(mul_div_u256((v3 as u256), (0x2::balance::value<T1>(&arg0.balance_b) as u256), (v7 as u256)));
        let v10 = PositionKey{dummy_field: false};
        let v11 = 0x2::dynamic_object_field::borrow_mut<PositionKey, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.id, v10);
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2) == 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::pool_id(v11), 14);
        let v12 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(v11);
        assert!(v12 > 0, 13);
        let v13 = to_u128_checked(mul_div_u256((v3 as u256), (v12 as u256), (v7 as u256)));
        let v14 = if (v13 > 0) {
            true
        } else if (v8 > 0) {
            true
        } else {
            v9 > 0
        };
        assert!(v14, 13);
        let (v15, v16) = if (v13 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg1, arg2, v11, v13, arg6)
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::zero<T1>())
        };
        arg0.total_shares = v7 - v3;
        let v17 = 0x2::balance::split<T0>(&mut arg0.balance_a, v8);
        let v18 = 0x2::balance::split<T1>(&mut arg0.balance_b, v9);
        0x2::balance::join<T0>(&mut v17, v15);
        0x2::balance::join<T1>(&mut v18, v16);
        let v19 = 0x2::balance::value<T0>(&v17);
        let v20 = 0x2::balance::value<T1>(&v18);
        assert!(v19 >= arg4 && v20 >= arg5, 15);
        let v21 = WithdrawEvent{
            vault_id          : v4,
            withdrawer        : 0x2::tx_context::sender(arg7),
            shares_burned     : v3,
            amount_a_returned : v19,
            amount_b_returned : v20,
        };
        0x2::event::emit<WithdrawEvent>(v21);
        (0x2::coin::from_balance<T0>(v17, arg7), 0x2::coin::from_balance<T1>(v18, arg7))
    }

    public fun withdraw_turbos_active<T0, T1, T2>(arg0: &mut Vault<T0, T1>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: VaultShare<T0, T1>, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg9: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        assert_version<T0, T1>(arg0);
        assert!(!arg0.is_rebalancing, 9);
        let v0 = PositionKey{dummy_field: false};
        assert!(0x2::dynamic_object_field::exists<PositionKey>(&arg0.id, v0), 13);
        let VaultShare {
            id       : v1,
            vault_id : v2,
            shares   : v3,
        } = arg3;
        0x2::object::delete(v1);
        let v4 = 0x2::object::uid_to_inner(&arg0.id);
        assert!(v2 == v4, 3);
        assert!(v3 > 0, 2);
        assert!(arg0.total_shares > v3, 6);
        let v5 = arg0.total_shares;
        assert_pinned_pool<T0, T1>(arg0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1));
        let v6 = PositionKey{dummy_field: false};
        let v7 = 0x2::dynamic_object_field::borrow_mut<PositionKey, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.id, v6);
        assert!(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg1) == 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::pool_id(v7), 14);
        let v8 = 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(v7);
        let (_, _, v11) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, 0x2::object::id_to_address(&v8));
        assert!(v11 > 0, 13);
        let v12 = to_u128_checked(mul_div_u256((v3 as u256), (v11 as u256), (v5 as u256)));
        let (v13, v14, v15) = if (v12 > 0) {
            let (v16, v17) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T0, T1, T2>(arg1, arg2, v7, v12, 0, 0, arg6, arg7, arg8, arg9);
            (v16, v17, v12)
        } else {
            (0x2::coin::zero<T0>(arg9), 0x2::coin::zero<T1>(arg9), 0)
        };
        let v18 = v14;
        let v19 = v13;
        let (_, _) = collect_and_compound_turbos_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg6, arg7, arg8, arg9);
        let v22 = to_u64_checked(mul_div_u256((v3 as u256), (0x2::balance::value<T0>(&arg0.balance_a) as u256), (v5 as u256)));
        let v23 = to_u64_checked(mul_div_u256((v3 as u256), (0x2::balance::value<T1>(&arg0.balance_b) as u256), (v5 as u256)));
        let v24 = if (v15 > 0) {
            true
        } else if (v22 > 0) {
            true
        } else {
            v23 > 0
        };
        assert!(v24, 13);
        arg0.total_shares = v5 - v3;
        0x2::coin::join<T0>(&mut v19, 0x2::coin::take<T0>(&mut arg0.balance_a, v22, arg9));
        0x2::coin::join<T1>(&mut v18, 0x2::coin::take<T1>(&mut arg0.balance_b, v23, arg9));
        let v25 = 0x2::coin::value<T0>(&v19);
        let v26 = 0x2::coin::value<T1>(&v18);
        assert!(v25 >= arg4 && v26 >= arg5, 15);
        let v27 = WithdrawEvent{
            vault_id          : v4,
            withdrawer        : 0x2::tx_context::sender(arg9),
            shares_burned     : v3,
            amount_a_returned : v25,
            amount_b_returned : v26,
        };
        0x2::event::emit<WithdrawEvent>(v27);
        (v19, v18)
    }

    // decompiled from Move bytecode v7
}

