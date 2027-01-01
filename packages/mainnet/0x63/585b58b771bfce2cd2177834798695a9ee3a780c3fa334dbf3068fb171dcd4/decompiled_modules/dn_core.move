module 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core {
    struct LastOperatorActionMsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct MinOperatorCooldownMsKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AccessRestrictedKey has copy, drop, store {
        dummy_field: bool,
    }

    struct AllowedAddressKey has copy, drop, store {
        addr: address,
    }

    struct AccessRestrictionUpdatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        restricted: bool,
    }

    struct AllowedAddressUpdatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        addr: address,
        allowed: bool,
    }

    struct ProtocolFeeClaimedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        treasury: address,
        quote_amount: u64,
        base_amount: u64,
    }

    struct YieldDonatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        donor: address,
        quote_amount: u64,
    }

    struct OperatorRotatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        new_operator: address,
        new_epoch: u64,
    }

    struct VaultConfigUpdatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        target_ltv_bps: u64,
        min_health_factor_ray: u256,
        emergency_hf_threshold_ray: u256,
        max_oracle_spot_diff_bps: u64,
        max_operator_nav_drop_bps: u64,
        max_tvl_quote: u64,
        paused: bool,
    }

    struct DnAdminCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
    }

    struct DnOperatorCap has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        epoch: u64,
    }

    struct DnVaultShare<phantom T0, phantom T1> has store, key {
        id: 0x2::object::UID,
        vault_id: 0x2::object::ID,
        shares: u64,
    }

    struct NavSnapshot has copy, drop {
        nav_usd9: u256,
        gross_assets_usd9: u256,
        navi_coll_quote_raw: u64,
        navi_debt_base_raw: u64,
        navi_coll_usd9: u256,
        navi_debt_usd9: u256,
        lp_quote_usd9: u256,
        lp_base_usd9: u256,
        idle_quote_usd9: u256,
        idle_base_usd9: u256,
        health_factor_ray: u256,
        quote_price: u256,
        quote_price_dec: u8,
        base_price: u256,
        base_price_dec: u8,
    }

    struct DnCoreState<phantom T0, phantom T1> has store {
        version: u64,
        vault_id: 0x2::object::ID,
        navi_account_cap: 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::AccountCap,
        navi_storage_id: 0x2::object::ID,
        navi_price_oracle_id: 0x2::object::ID,
        navi_quote_pool_id: 0x2::object::ID,
        navi_base_pool_id: 0x2::object::ID,
        quote_asset_id: u8,
        base_asset_id: u8,
        quote_oracle_id: u8,
        base_oracle_id: u8,
        quote_decimals: u8,
        base_decimals: u8,
        total_shares: u64,
        idle_quote: 0x2::balance::Balance<T0>,
        idle_base: 0x2::balance::Balance<T1>,
        accrued_fee_quote: 0x2::balance::Balance<T0>,
        accrued_fee_base: 0x2::balance::Balance<T1>,
        target_ltv_bps: u64,
        min_health_factor_ray: u256,
        emergency_hf_threshold_ray: u256,
        max_oracle_spot_diff_bps: u64,
        max_operator_nav_drop_bps: u64,
        max_tvl_quote: u64,
        performance_fee_bps: u64,
        fee_treasury: address,
        operator_epoch: u64,
        paused: bool,
    }

    public(friend) fun absorb_harvested_fees<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>) : (u64, u64, u64, u64) {
        let v0 = 0x2::balance::value<T0>(&arg1);
        let v1 = 0x2::balance::value<T1>(&arg2);
        let v2 = if (v0 > 0 && arg0.performance_fee_bps > 0) {
            to_u64_checked((v0 as u256) * (arg0.performance_fee_bps as u256) / 10000)
        } else {
            0
        };
        let v3 = if (v1 > 0 && arg0.performance_fee_bps > 0) {
            to_u64_checked((v1 as u256) * (arg0.performance_fee_bps as u256) / 10000)
        } else {
            0
        };
        if (v2 > 0) {
            0x2::balance::join<T0>(&mut arg0.accrued_fee_quote, 0x2::balance::split<T0>(&mut arg1, v2));
        };
        if (v3 > 0) {
            0x2::balance::join<T1>(&mut arg0.accrued_fee_base, 0x2::balance::split<T1>(&mut arg2, v3));
        };
        0x2::balance::join<T0>(&mut arg0.idle_quote, arg1);
        0x2::balance::join<T1>(&mut arg0.idle_base, arg2);
        (v0, v1, v2, v3)
    }

    public fun accrued_fee_base_value<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        0x2::balance::value<T1>(&arg0.accrued_fee_base)
    }

    public fun accrued_fee_quote_value<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.accrued_fee_quote)
    }

    public(friend) fun add_allowed_address_internal<T0, T1>(arg0: &mut 0x2::object::UID, arg1: &DnCoreState<T0, T1>, arg2: &DnAdminCap, arg3: address) {
        assert_admin<T0, T1>(arg1, arg2);
        assert_version<T0, T1>(arg1);
        assert!(arg3 != @0x0, 120);
        let v0 = AllowedAddressKey{addr: arg3};
        if (!0x2::dynamic_field::exists<AllowedAddressKey>(arg0, v0)) {
            0x2::dynamic_field::add<AllowedAddressKey, bool>(arg0, v0, true);
        };
        let v1 = AllowedAddressUpdatedEvent{
            vault_id : arg1.vault_id,
            addr     : arg3,
            allowed  : true,
        };
        0x2::event::emit<AllowedAddressUpdatedEvent>(v1);
    }

    public fun admin_cap_vault_id(arg0: &DnAdminCap) : 0x2::object::ID {
        arg0.vault_id
    }

    public(friend) fun assert_admin<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &DnAdminCap) {
        assert!(arg1.vault_id == arg0.vault_id, 102);
    }

    public(friend) fun assert_and_touch_operator_cooldown(arg0: &mut 0x2::object::UID, arg1: &0x2::clock::Clock) {
        let v0 = 0x2::clock::timestamp_ms(arg1);
        let v1 = LastOperatorActionMsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<LastOperatorActionMsKey>(arg0, v1)) {
            let v2 = LastOperatorActionMsKey{dummy_field: false};
            let v3 = 0x2::dynamic_field::borrow_mut<LastOperatorActionMsKey, u64>(arg0, v2);
            assert!(v0 >= *v3 + min_operator_cooldown_ms(arg0), 125);
            *v3 = v0;
        } else {
            let v4 = LastOperatorActionMsKey{dummy_field: false};
            0x2::dynamic_field::add<LastOperatorActionMsKey, u64>(arg0, v4, v0);
        };
    }

    public(friend) fun assert_emergency_completion<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u64, arg2: u64, arg3: u256) {
        assert!(arg1 == arg2 || arg3 >= arg0.emergency_hf_threshold_ray, 114);
    }

    public(friend) fun assert_emergency_eligible<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u256) {
        assert!(arg1 < arg0.emergency_hf_threshold_ray, 115);
    }

    public(friend) fun assert_emergency_result(arg0: u256, arg1: u256, arg2: u256, arg3: u256, arg4: u64) {
        assert!(arg1 > arg0, 116);
        assert!(arg3 >= mul_div_down(arg2, 10000 - (arg4 as u256), 10000), 118);
    }

    public(friend) fun assert_health_factor_ok<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u256) {
        assert!(arg1 >= arg0.min_health_factor_ray, 114);
    }

    public(friend) fun assert_min_deposit<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u64) {
        assert!(arg1 >= to_u64_checked(pow10_u256(arg0.quote_decimals)), 109);
    }

    public(friend) fun assert_not_paused<T0, T1>(arg0: &DnCoreState<T0, T1>) {
        assert!(!arg0.paused, 101);
    }

    public(friend) fun assert_operator<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &DnOperatorCap) {
        assert!(arg1.vault_id == arg0.vault_id, 103);
        assert!(arg1.epoch == arg0.operator_epoch, 104);
    }

    public(friend) fun assert_operator_nav_preserved<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u256, arg2: u256) {
        assert!(arg2 >= mul_div_down(arg1, 10000 - (arg0.max_operator_nav_drop_bps as u256), 10000), 118);
    }

    public(friend) fun assert_permissionless_harvest_non_dust(arg0: u64, arg1: u64) {
        assert!(arg0 >= 100 || arg1 >= 100, 126);
    }

    public(friend) fun assert_pinned_navi<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>) {
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg1) == arg0.navi_storage_id, 111);
        assert!(0x2::object::id<0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle>(arg2) == arg0.navi_price_oracle_id, 111);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>>(arg3) == arg0.navi_quote_pool_id, 111);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>>(arg4) == arg0.navi_base_pool_id, 111);
    }

    public(friend) fun assert_sender_allowed(arg0: &0x2::object::UID, arg1: &0x2::tx_context::TxContext) {
        if (is_access_restricted(arg0)) {
            assert!(is_address_allowlisted(arg0, 0x2::tx_context::sender(arg1)), 127);
        };
    }

    public(friend) fun assert_spot_oracle_within_bounds<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u128, arg2: u256, arg3: u8, arg4: u256, arg5: u8, arg6: bool, arg7: u64) {
        assert!(arg1 > 0, 113);
        let v0 = (arg1 as u256);
        let v1 = (v0 * v0 >> 64) * 1000000000000000000 >> 64;
        assert!(v1 > 0, 113);
        let v2 = if (!arg6) {
            arg2 * pow10_u256(arg5 + arg0.base_decimals) * 1000000000000000000 / arg4 * pow10_u256(arg3 + arg0.quote_decimals)
        } else {
            arg4 * pow10_u256(arg3 + arg0.quote_decimals) * 1000000000000000000 / arg2 * pow10_u256(arg5 + arg0.base_decimals)
        };
        assert!(v2 > 0, 112);
        let v3 = if (v1 >= v2) {
            v1 - v2
        } else {
            v2 - v1
        };
        assert!(v3 * 10000 <= v2 * (arg7 as u256), 113);
    }

    public(friend) fun assert_tvl_cap<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u256, arg2: u256, arg3: u8) {
        assert!(arg1 <= raw_to_usd9(arg0.max_tvl_quote, arg0.quote_decimals, arg2, arg3), 110);
    }

    public(friend) fun assert_version<T0, T1>(arg0: &DnCoreState<T0, T1>) {
        assert!(arg0.version == 6, 100);
    }

    public(friend) fun assert_withdraw_hf_ok<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u256, arg2: u256) {
        let v0 = if (arg1 < arg0.min_health_factor_ray) {
            arg1
        } else {
            arg0.min_health_factor_ray
        };
        assert!(arg2 >= v0, 114);
    }

    public fun base_asset_id<T0, T1>(arg0: &DnCoreState<T0, T1>) : u8 {
        arg0.base_asset_id
    }

    public fun base_decimals<T0, T1>(arg0: &DnCoreState<T0, T1>) : u8 {
        arg0.base_decimals
    }

    public(friend) fun burn_share<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: DnVaultShare<T0, T1>) : (u64, u64) {
        let DnVaultShare {
            id       : v0,
            vault_id : v1,
            shares   : v2,
        } = arg1;
        assert!(v1 == arg0.vault_id, 105);
        assert!(v2 > 0, 107);
        assert!(arg0.total_shares > v2, 106);
        let v3 = arg0.total_shares;
        arg0.total_shares = v3 - v2;
        0x2::object::delete(v0);
        (v2, v3)
    }

    public(friend) fun claim_navi_reward_internal<T0, T1, T2>(arg0: &DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T2>, arg6: vector<0x1::ascii::String>, arg7: vector<address>, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        assert!(0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg4) == arg0.navi_storage_id, 111);
        0x2::coin::from_balance<T2>(0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::claim_reward_with_account_cap<T2>(arg2, arg3, arg4, arg5, arg6, arg7, &arg0.navi_account_cap), arg8)
    }

    public(friend) fun claim_navi_reward_to_treasury_internal<T0, T1, T2>(arg0: &DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T2>, arg6: vector<0x1::ascii::String>, arg7: vector<address>, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = claim_navi_reward_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
        let v1 = 0x2::coin::value<T2>(&v0);
        if (v1 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(v0, arg0.fee_treasury);
        } else {
            0x2::coin::destroy_zero<T2>(v0);
        };
        v1
    }

    public(friend) fun claim_protocol_fees_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: &mut 0x2::tx_context::TxContext) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        let v0 = 0x2::balance::withdraw_all<T0>(&mut arg0.accrued_fee_quote);
        let v1 = 0x2::balance::withdraw_all<T1>(&mut arg0.accrued_fee_base);
        let v2 = 0x2::balance::value<T0>(&v0);
        let v3 = 0x2::balance::value<T1>(&v1);
        if (v2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(v0, arg2), arg0.fee_treasury);
        } else {
            0x2::balance::destroy_zero<T0>(v0);
        };
        if (v3 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T1>>(0x2::coin::from_balance<T1>(v1, arg2), arg0.fee_treasury);
        } else {
            0x2::balance::destroy_zero<T1>(v1);
        };
        let v4 = ProtocolFeeClaimedEvent{
            vault_id     : arg0.vault_id,
            treasury     : arg0.fee_treasury,
            quote_amount : v2,
            base_amount  : v3,
        };
        0x2::event::emit<ProtocolFeeClaimedEvent>(v4);
    }

    public(friend) fun compute_centered_deposit_split<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u64) : (u64, u64) {
        let v0 = (arg0.target_ltv_bps as u256);
        let v1 = to_u64_checked((arg1 as u256) * v0 / (v0 + 10000));
        (arg1 - v1, v1)
    }

    public(friend) fun compute_deposit_split<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u64, arg2: u256, arg3: u256) : (u64, u64) {
        if (arg2 == 0 || arg3 == 0) {
            return (arg1, 0)
        };
        let v0 = (arg0.target_ltv_bps as u256);
        let v1 = to_u64_checked((arg1 as u256) * v0 * arg2 / (v0 * arg2 + 10000 * arg3));
        (arg1 - v1, v1)
    }

    public(friend) fun compute_nav_snapshot<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg6: u64, arg7: u64) : NavSnapshot {
        let (v0, v1, v2, v3) = read_verified_prices<T0, T1>(arg0, arg1, arg3);
        let v4 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.navi_account_cap);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::update_state_of_user(arg1, arg2, v4);
        let v5 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_collateral_balance(arg2, arg0.quote_asset_id, v4);
        let v6 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_loan_balance(arg2, arg0.base_asset_id, v4);
        let v7 = v5 * v0 / pow10_u256(v1);
        let v8 = v6 * v2 / pow10_u256(v3);
        let v9 = raw_to_usd9(arg6, arg0.quote_decimals, v0, v1);
        let v10 = raw_to_usd9(arg7, arg0.base_decimals, v2, v3);
        let v11 = raw_to_usd9(0x2::balance::value<T0>(&arg0.idle_quote), arg0.quote_decimals, v0, v1);
        let v12 = raw_to_usd9(0x2::balance::value<T1>(&arg0.idle_base), arg0.base_decimals, v2, v3);
        let v13 = v7 + v9 + v10 + v11 + v12;
        assert!(v13 >= v8, 117);
        NavSnapshot{
            nav_usd9            : v13 - v8,
            gross_assets_usd9   : v13,
            navi_coll_quote_raw : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::unnormal_amount<T0>(arg4, to_u64_checked(v5)),
            navi_debt_base_raw  : unnormal_amount_up(v6, arg0.base_decimals),
            navi_coll_usd9      : v7,
            navi_debt_usd9      : v8,
            lp_quote_usd9       : v9,
            lp_base_usd9        : v10,
            idle_quote_usd9     : v11,
            idle_base_usd9      : v12,
            health_factor_ray   : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_health_factor(arg1, arg2, arg3, v4),
            quote_price         : v0,
            quote_price_dec     : v1,
            base_price          : v2,
            base_price_dec      : v3,
        }
    }

    public(friend) fun compute_nav_snapshot_saturating<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg6: u64, arg7: u64) : NavSnapshot {
        let (v0, v1, v2, v3) = read_verified_prices<T0, T1>(arg0, arg1, arg3);
        let v4 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.navi_account_cap);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::update_state_of_user(arg1, arg2, v4);
        let v5 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_collateral_balance(arg2, arg0.quote_asset_id, v4);
        let v6 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_loan_balance(arg2, arg0.base_asset_id, v4);
        let v7 = v5 * v0 / pow10_u256(v1);
        let v8 = v6 * v2 / pow10_u256(v3);
        let v9 = raw_to_usd9(arg6, arg0.quote_decimals, v0, v1);
        let v10 = raw_to_usd9(arg7, arg0.base_decimals, v2, v3);
        let v11 = raw_to_usd9(0x2::balance::value<T0>(&arg0.idle_quote), arg0.quote_decimals, v0, v1);
        let v12 = raw_to_usd9(0x2::balance::value<T1>(&arg0.idle_base), arg0.base_decimals, v2, v3);
        let v13 = v7 + v9 + v10 + v11 + v12;
        let v14 = if (v13 > v8) {
            v13 - v8
        } else {
            0
        };
        NavSnapshot{
            nav_usd9            : v14,
            gross_assets_usd9   : v13,
            navi_coll_quote_raw : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::unnormal_amount<T0>(arg4, to_u64_checked(v5)),
            navi_debt_base_raw  : unnormal_amount_up(v6, arg0.base_decimals),
            navi_coll_usd9      : v7,
            navi_debt_usd9      : v8,
            lp_quote_usd9       : v9,
            lp_base_usd9        : v10,
            idle_quote_usd9     : v11,
            idle_base_usd9      : v12,
            health_factor_ray   : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_health_factor(arg1, arg2, arg3, v4),
            quote_price         : v0,
            quote_price_dec     : v1,
            base_price          : v2,
            base_price_dec      : v3,
        }
    }

    public(friend) fun compute_oracle_sqrt_price_limit<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: u256, arg2: u8, arg3: u256, arg4: u8, arg5: bool, arg6: bool, arg7: u64, arg8: u128, arg9: u128) : u128 {
        let v0 = if (!arg5) {
            arg1 * pow10_u256(arg4 + arg0.base_decimals) * 1000000000000000000 / arg3 * pow10_u256(arg2 + arg0.quote_decimals)
        } else {
            arg3 * pow10_u256(arg2 + arg0.quote_decimals) * 1000000000000000000 / arg1 * pow10_u256(arg4 + arg0.base_decimals)
        };
        assert!(v0 > 0, 112);
        let v1 = if ((arg7 as u256) >= 10000) {
            10000 - 1
        } else {
            (arg7 as u256)
        };
        let v2 = if (arg6) {
            mul_div_down(v0, 10000 - v1, 10000)
        } else {
            mul_div_up(v0, 10000 + v1, 10000)
        };
        if (v2 == 0) {
            return arg8
        };
        let v3 = if (v2 <= 21267647932558653966460912964485513216) {
            (v2 << 128) / 1000000000000000000
        } else {
            v2 / 1000000000000000000 << 128
        };
        let v4 = isqrt_u256(v3);
        if (v4 <= (arg8 as u256)) {
            arg8
        } else if (v4 >= (arg9 as u256)) {
            arg9
        } else {
            (v4 as u128)
        }
    }

    public(friend) fun donate_yield_quote_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        assert_version<T0, T1>(arg0);
        let v0 = 0x2::coin::value<T0>(&arg1);
        assert!(v0 > 0, 108);
        0x2::balance::join<T0>(&mut arg0.idle_quote, 0x2::coin::into_balance<T0>(arg1));
        let v1 = YieldDonatedEvent{
            vault_id     : arg0.vault_id,
            donor        : 0x2::tx_context::sender(arg2),
            quote_amount : v0,
        };
        0x2::event::emit<YieldDonatedEvent>(v1);
    }

    public fun emergency_hf_threshold_ray<T0, T1>(arg0: &DnCoreState<T0, T1>) : u256 {
        arg0.emergency_hf_threshold_ray
    }

    public(friend) fun emergency_max_spot_oracle_diff_bps<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        if (arg0.max_oracle_spot_diff_bps > 250) {
            arg0.max_oracle_spot_diff_bps
        } else {
            250
        }
    }

    fun emit_config_event<T0, T1>(arg0: &DnCoreState<T0, T1>) {
        let v0 = VaultConfigUpdatedEvent{
            vault_id                   : arg0.vault_id,
            target_ltv_bps             : arg0.target_ltv_bps,
            min_health_factor_ray      : arg0.min_health_factor_ray,
            emergency_hf_threshold_ray : arg0.emergency_hf_threshold_ray,
            max_oracle_spot_diff_bps   : arg0.max_oracle_spot_diff_bps,
            max_operator_nav_drop_bps  : arg0.max_operator_nav_drop_bps,
            max_tvl_quote              : arg0.max_tvl_quote,
            paused                     : arg0.paused,
        };
        0x2::event::emit<VaultConfigUpdatedEvent>(v0);
    }

    public fun fee_treasury<T0, T1>(arg0: &DnCoreState<T0, T1>) : address {
        arg0.fee_treasury
    }

    public fun idle_base_value<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        0x2::balance::value<T1>(&arg0.idle_base)
    }

    public fun idle_quote_value<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        0x2::balance::value<T0>(&arg0.idle_quote)
    }

    public(friend) fun is_access_restricted(arg0: &0x2::object::UID) : bool {
        let v0 = AccessRestrictedKey{dummy_field: false};
        if (0x2::dynamic_field::exists<AccessRestrictedKey>(arg0, v0)) {
            let v2 = AccessRestrictedKey{dummy_field: false};
            *0x2::dynamic_field::borrow<AccessRestrictedKey, bool>(arg0, v2)
        } else {
            false
        }
    }

    public(friend) fun is_address_allowed(arg0: &0x2::object::UID, arg1: address) : bool {
        !is_access_restricted(arg0) || is_address_allowlisted(arg0, arg1)
    }

    public(friend) fun is_address_allowlisted(arg0: &0x2::object::UID, arg1: address) : bool {
        let v0 = AllowedAddressKey{addr: arg1};
        0x2::dynamic_field::exists<AllowedAddressKey>(arg0, v0)
    }

    public fun is_paused<T0, T1>(arg0: &DnCoreState<T0, T1>) : bool {
        arg0.paused
    }

    public fun isqrt_u256(arg0: u256) : u256 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = 0;
        while (arg0 > 0) {
            arg0 = arg0 >> 1;
            v0 = v0 + 1;
        };
        let v1 = 1 << (v0 + 1) / 2;
        let v2 = (v1 + arg0 / v1) / 2;
        while (v2 < v1) {
            let v3 = v2 + arg0 / v2;
            v2 = v3 / 2;
        };
        v1
    }

    public(friend) fun join_idle_base<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: 0x2::balance::Balance<T1>) {
        0x2::balance::join<T1>(&mut arg0.idle_base, arg1);
    }

    public(friend) fun join_idle_quote<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: 0x2::balance::Balance<T0>) {
        0x2::balance::join<T0>(&mut arg0.idle_quote, arg1);
    }

    public fun join_share<T0, T1>(arg0: &mut DnVaultShare<T0, T1>, arg1: DnVaultShare<T0, T1>) {
        let DnVaultShare {
            id       : v0,
            vault_id : v1,
            shares   : v2,
        } = arg1;
        assert!(arg0.vault_id == v1, 105);
        let v3 = (arg0.shares as u128) + (v2 as u128);
        assert!(v3 <= (18446744073709551615 as u128), 123);
        arg0.shares = (v3 as u64);
        0x2::object::delete(v0);
    }

    public fun max_operator_nav_drop_bps<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.max_operator_nav_drop_bps
    }

    public fun max_oracle_spot_diff_bps<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.max_oracle_spot_diff_bps
    }

    public fun max_tvl_quote<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.max_tvl_quote
    }

    public(friend) fun migrate_version_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap) {
        assert_admin<T0, T1>(arg0, arg1);
        assert!(arg0.version < 6, 100);
        arg0.version = 6;
    }

    public fun min_health_factor_ray<T0, T1>(arg0: &DnCoreState<T0, T1>) : u256 {
        arg0.min_health_factor_ray
    }

    public(friend) fun min_operator_cooldown_ms(arg0: &0x2::object::UID) : u64 {
        let v0 = MinOperatorCooldownMsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<MinOperatorCooldownMsKey>(arg0, v0)) {
            let v2 = MinOperatorCooldownMsKey{dummy_field: false};
            *0x2::dynamic_field::borrow<MinOperatorCooldownMsKey, u64>(arg0, v2)
        } else {
            60000
        }
    }

    public(friend) fun mint_shares_from_nav_delta<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: u256, arg2: u256, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : DnVaultShare<T0, T1> {
        assert!(arg2 > arg1, 107);
        let v0 = if (arg0.total_shares == 0) {
            let v1 = to_u64_checked((arg2 - arg1) / 1000);
            assert!(v1 > 1000, 109);
            arg0.total_shares = v1;
            v1 - 1000
        } else {
            assert!(arg1 > 0, 117);
            let v2 = to_u64_checked(mul_div_down(arg2 - arg1, (arg0.total_shares as u256), arg1));
            assert!(v2 > 0, 107);
            arg0.total_shares = to_u64_checked((arg0.total_shares as u256) + (v2 as u256));
            v2
        };
        assert!(v0 >= arg3, 119);
        DnVaultShare<T0, T1>{
            id       : 0x2::object::new(arg4),
            vault_id : arg0.vault_id,
            shares   : v0,
        }
    }

    public fun mul_div_down(arg0: u256, arg1: u256, arg2: u256) : u256 {
        assert!(arg2 > 0, 123);
        arg0 * arg1 / arg2
    }

    public fun mul_div_up(arg0: u256, arg1: u256, arg2: u256) : u256 {
        assert!(arg2 > 0, 123);
        if (arg0 == 0 || arg1 == 0) {
            return 0
        };
        (arg0 * arg1 + arg2 - 1) / arg2
    }

    public(friend) fun navi_account_owner<T0, T1>(arg0: &DnCoreState<T0, T1>) : address {
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.navi_account_cap)
    }

    public(friend) fun navi_borrow_base<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &mut 0x3::sui_system::SuiSystemState, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (arg8 == 0) {
            return 0x2::balance::zero<T1>()
        };
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::borrow_with_account_cap_v2<T1>(arg1, arg2, arg3, arg4, arg0.base_asset_id, arg8, arg5, arg6, &arg0.navi_account_cap, arg7, arg9)
    }

    public(friend) fun navi_deposit_quote<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg6: 0x2::balance::Balance<T0>, arg7: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg6) == 0) {
            0x2::balance::destroy_zero<T0>(arg6);
            return
        };
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::deposit_with_account_cap<T0>(arg1, arg2, arg3, arg0.quote_asset_id, 0x2::coin::from_balance<T0>(arg6, arg7), arg4, arg5, &arg0.navi_account_cap);
    }

    public(friend) fun navi_health_factor<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle) : u256 {
        let v0 = 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::account::account_owner(&arg0.navi_account_cap);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::update_state_of_user(arg1, arg2, v0);
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::logic::user_health_factor(arg1, arg2, arg3, v0)
    }

    public(friend) fun navi_repay_base<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: 0x2::balance::Balance<T1>, arg8: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T1> {
        if (0x2::balance::value<T1>(&arg7) == 0) {
            0x2::balance::destroy_zero<T1>(arg7);
            return 0x2::balance::zero<T1>()
        };
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::repay_with_account_cap<T1>(arg1, arg2, arg3, arg4, arg0.base_asset_id, 0x2::coin::from_balance<T1>(arg7, arg8), arg5, arg6, &arg0.navi_account_cap)
    }

    public(friend) fun navi_withdraw_quote<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: &mut 0x3::sui_system::SuiSystemState, arg8: u64, arg9: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg8 == 0) {
            return 0x2::balance::zero<T0>()
        };
        0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::withdraw_with_account_cap_v2<T0>(arg1, arg2, arg3, arg4, arg0.quote_asset_id, arg8, arg5, arg6, &arg0.navi_account_cap, arg7, arg9)
    }

    public(friend) fun new_core_state<T0, T1>(arg0: 0x2::object::ID, arg1: 0x2::object::ID, arg2: 0x2::object::ID, arg3: 0x2::object::ID, arg4: 0x2::object::ID, arg5: u8, arg6: u8, arg7: u8, arg8: u8, arg9: u8, arg10: u8, arg11: u64, arg12: u64, arg13: address, arg14: &mut 0x2::tx_context::TxContext) : (DnCoreState<T0, T1>, DnAdminCap, DnOperatorCap) {
        assert!(arg9 <= 9 && arg10 <= 9, 124);
        assert!(arg12 <= 2500, 121);
        assert!(arg13 != @0x0, 122);
        assert!(arg11 > 0, 120);
        let v0 = DnCoreState<T0, T1>{
            version                    : 6,
            vault_id                   : arg0,
            navi_account_cap           : 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::lending::create_account(arg14),
            navi_storage_id            : arg1,
            navi_price_oracle_id       : arg2,
            navi_quote_pool_id         : arg3,
            navi_base_pool_id          : arg4,
            quote_asset_id             : arg5,
            base_asset_id              : arg6,
            quote_oracle_id            : arg7,
            base_oracle_id             : arg8,
            quote_decimals             : arg9,
            base_decimals              : arg10,
            total_shares               : 0,
            idle_quote                 : 0x2::balance::zero<T0>(),
            idle_base                  : 0x2::balance::zero<T1>(),
            accrued_fee_quote          : 0x2::balance::zero<T0>(),
            accrued_fee_base           : 0x2::balance::zero<T1>(),
            target_ltv_bps             : 5000,
            min_health_factor_ray      : 1500000000000000000000000000,
            emergency_hf_threshold_ray : 1250000000000000000000000000,
            max_oracle_spot_diff_bps   : 150,
            max_operator_nav_drop_bps  : 50,
            max_tvl_quote              : arg11,
            performance_fee_bps        : arg12,
            fee_treasury               : arg13,
            operator_epoch             : 1,
            paused                     : false,
        };
        let v1 = DnAdminCap{
            id       : 0x2::object::new(arg14),
            vault_id : arg0,
        };
        let v2 = DnOperatorCap{
            id       : 0x2::object::new(arg14),
            vault_id : arg0,
            epoch    : 1,
        };
        (v0, v1, v2)
    }

    public fun operator_cap_epoch(arg0: &DnOperatorCap) : u64 {
        arg0.epoch
    }

    public fun operator_cap_vault_id(arg0: &DnOperatorCap) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun operator_epoch<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.operator_epoch
    }

    public(friend) fun operator_swap_limit_bps<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        if (arg0.max_oracle_spot_diff_bps < 100) {
            arg0.max_oracle_spot_diff_bps
        } else {
            100
        }
    }

    public fun performance_fee_bps<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.performance_fee_bps
    }

    public fun pow10_u256(arg0: u8) : u256 {
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    public fun quote_asset_id<T0, T1>(arg0: &DnCoreState<T0, T1>) : u8 {
        arg0.quote_asset_id
    }

    public fun quote_decimals<T0, T1>(arg0: &DnCoreState<T0, T1>) : u8 {
        arg0.quote_decimals
    }

    public fun raw_to_usd9(arg0: u64, arg1: u8, arg2: u256, arg3: u8) : u256 {
        if (arg0 == 0) {
            return 0
        };
        (arg0 as u256) * pow10_u256(9 - arg1) * arg2 / pow10_u256(arg3)
    }

    public fun ray() : u256 {
        1000000000000000000000000000
    }

    public(friend) fun read_verified_prices<T0, T1>(arg0: &DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle) : (u256, u8, u256, u8) {
        let (v0, v1, v2) = 0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::get_token_price(arg1, arg2, arg0.quote_oracle_id);
        assert!(v0 && v1 > 0, 112);
        let (v3, v4, v5) = 0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::get_token_price(arg1, arg2, arg0.base_oracle_id);
        assert!(v3 && v4 > 0, 112);
        (v1, v2, v4, v5)
    }

    public(friend) fun remove_allowed_address_internal<T0, T1>(arg0: &mut 0x2::object::UID, arg1: &DnCoreState<T0, T1>, arg2: &DnAdminCap, arg3: address) {
        assert_admin<T0, T1>(arg1, arg2);
        assert_version<T0, T1>(arg1);
        let v0 = AllowedAddressKey{addr: arg3};
        if (0x2::dynamic_field::exists<AllowedAddressKey>(arg0, v0)) {
            0x2::dynamic_field::remove<AllowedAddressKey, bool>(arg0, v0);
        };
        let v1 = AllowedAddressUpdatedEvent{
            vault_id : arg1.vault_id,
            addr     : arg3,
            allowed  : false,
        };
        0x2::event::emit<AllowedAddressUpdatedEvent>(v1);
    }

    public(friend) fun rotate_operator_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        assert!(arg2 != @0x0, 120);
        arg0.operator_epoch = arg0.operator_epoch + 1;
        let v0 = DnOperatorCap{
            id       : 0x2::object::new(arg3),
            vault_id : arg0.vault_id,
            epoch    : arg0.operator_epoch,
        };
        let v1 = OperatorRotatedEvent{
            vault_id     : arg0.vault_id,
            new_operator : arg2,
            new_epoch    : arg0.operator_epoch,
        };
        0x2::event::emit<OperatorRotatedEvent>(v1);
        0x2::transfer::public_transfer<DnOperatorCap>(v0, arg2);
    }

    public(friend) fun set_access_restricted_internal<T0, T1>(arg0: &mut 0x2::object::UID, arg1: &DnCoreState<T0, T1>, arg2: &DnAdminCap, arg3: bool) {
        assert_admin<T0, T1>(arg1, arg2);
        assert_version<T0, T1>(arg1);
        let v0 = AccessRestrictedKey{dummy_field: false};
        if (0x2::dynamic_field::exists<AccessRestrictedKey>(arg0, v0)) {
            let v1 = AccessRestrictedKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<AccessRestrictedKey, bool>(arg0, v1) = arg3;
        } else {
            let v2 = AccessRestrictedKey{dummy_field: false};
            0x2::dynamic_field::add<AccessRestrictedKey, bool>(arg0, v2, arg3);
        };
        let v3 = AccessRestrictionUpdatedEvent{
            vault_id   : arg1.vault_id,
            restricted : arg3,
        };
        0x2::event::emit<AccessRestrictionUpdatedEvent>(v3);
    }

    public(friend) fun set_fee_treasury_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: address) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        assert!(arg2 != @0x0, 122);
        arg0.fee_treasury = arg2;
    }

    public(friend) fun set_max_tvl_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: u64) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        assert!(arg2 > 0, 120);
        arg0.max_tvl_quote = arg2;
        emit_config_event<T0, T1>(arg0);
    }

    public(friend) fun set_operator_cooldown_internal<T0, T1>(arg0: &mut 0x2::object::UID, arg1: &DnCoreState<T0, T1>, arg2: &DnAdminCap, arg3: u64) {
        assert_admin<T0, T1>(arg1, arg2);
        assert_version<T0, T1>(arg1);
        assert!(arg3 <= 86400000, 120);
        let v0 = MinOperatorCooldownMsKey{dummy_field: false};
        if (0x2::dynamic_field::exists<MinOperatorCooldownMsKey>(arg0, v0)) {
            let v1 = MinOperatorCooldownMsKey{dummy_field: false};
            *0x2::dynamic_field::borrow_mut<MinOperatorCooldownMsKey, u64>(arg0, v1) = arg3;
        } else {
            let v2 = MinOperatorCooldownMsKey{dummy_field: false};
            0x2::dynamic_field::add<MinOperatorCooldownMsKey, u64>(arg0, v2, arg3);
        };
    }

    public(friend) fun set_paused_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: bool) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        arg0.paused = arg2;
        emit_config_event<T0, T1>(arg0);
    }

    public(friend) fun set_performance_fee_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: u64) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        assert!(arg2 <= 2500, 121);
        arg0.performance_fee_bps = arg2;
    }

    public(friend) fun set_risk_params_internal<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: &DnAdminCap, arg2: u64, arg3: u256, arg4: u256, arg5: u64, arg6: u64) {
        assert_admin<T0, T1>(arg0, arg1);
        assert_version<T0, T1>(arg0);
        assert!(arg2 >= 2000 && arg2 <= 6500, 120);
        assert!(arg3 >= 1300000000000000000000000000, 120);
        let v0 = if (arg4 >= 1100000000000000000000000000) {
            if (arg4 <= 1450000000000000000000000000) {
                arg4 < arg3
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 120);
        assert!(arg5 >= 25 && arg5 <= 500, 120);
        assert!(arg6 >= 5 && arg6 <= 200, 120);
        arg0.target_ltv_bps = arg2;
        arg0.min_health_factor_ray = arg3;
        arg0.emergency_hf_threshold_ray = arg4;
        arg0.max_oracle_spot_diff_bps = arg5;
        arg0.max_operator_nav_drop_bps = arg6;
        emit_config_event<T0, T1>(arg0);
    }

    public fun share_amount<T0, T1>(arg0: &DnVaultShare<T0, T1>) : u64 {
        arg0.shares
    }

    public fun share_vault_id<T0, T1>(arg0: &DnVaultShare<T0, T1>) : 0x2::object::ID {
        arg0.vault_id
    }

    public fun snap_base_price(arg0: &NavSnapshot) : (u256, u8) {
        (arg0.base_price, arg0.base_price_dec)
    }

    public fun snap_gross_assets_usd9(arg0: &NavSnapshot) : u256 {
        arg0.gross_assets_usd9
    }

    public fun snap_health_factor_ray(arg0: &NavSnapshot) : u256 {
        arg0.health_factor_ray
    }

    public fun snap_lp_base_usd9(arg0: &NavSnapshot) : u256 {
        arg0.lp_base_usd9
    }

    public fun snap_lp_quote_usd9(arg0: &NavSnapshot) : u256 {
        arg0.lp_quote_usd9
    }

    public fun snap_nav_usd9(arg0: &NavSnapshot) : u256 {
        arg0.nav_usd9
    }

    public fun snap_navi_coll_quote_raw(arg0: &NavSnapshot) : u64 {
        arg0.navi_coll_quote_raw
    }

    public fun snap_navi_debt_base_raw(arg0: &NavSnapshot) : u64 {
        arg0.navi_debt_base_raw
    }

    public fun snap_quote_price(arg0: &NavSnapshot) : (u256, u8) {
        (arg0.quote_price, arg0.quote_price_dec)
    }

    public fun split_share<T0, T1>(arg0: &mut DnVaultShare<T0, T1>, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : DnVaultShare<T0, T1> {
        assert!(arg1 > 0, 107);
        assert!(arg0.shares > arg1, 106);
        arg0.shares = arg0.shares - arg1;
        DnVaultShare<T0, T1>{
            id       : 0x2::object::new(arg2),
            vault_id : arg0.vault_id,
            shares   : arg1,
        }
    }

    public(friend) fun take_all_idle_base<T0, T1>(arg0: &mut DnCoreState<T0, T1>) : 0x2::balance::Balance<T1> {
        0x2::balance::withdraw_all<T1>(&mut arg0.idle_base)
    }

    public(friend) fun take_all_idle_quote<T0, T1>(arg0: &mut DnCoreState<T0, T1>) : 0x2::balance::Balance<T0> {
        0x2::balance::withdraw_all<T0>(&mut arg0.idle_quote)
    }

    public(friend) fun take_idle_base<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: u64) : 0x2::balance::Balance<T1> {
        if (arg1 == 0) {
            return 0x2::balance::zero<T1>()
        };
        0x2::balance::split<T1>(&mut arg0.idle_base, arg1)
    }

    public(friend) fun take_idle_quote<T0, T1>(arg0: &mut DnCoreState<T0, T1>, arg1: u64) : 0x2::balance::Balance<T0> {
        if (arg1 == 0) {
            return 0x2::balance::zero<T0>()
        };
        0x2::balance::split<T0>(&mut arg0.idle_quote, arg1)
    }

    public fun target_ltv_bps<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.target_ltv_bps
    }

    public fun tick_aligned(arg0: u32, arg1: u32) : bool {
        if (arg1 == 0) {
            return false
        };
        let v0 = if (arg0 < 2147483648) {
            (arg0 as u64)
        } else {
            4294967296 - (arg0 as u64)
        };
        v0 % (arg1 as u64) == 0
    }

    public fun tick_lt(arg0: u32, arg1: u32) : bool {
        arg0 ^ 2147483648 < arg1 ^ 2147483648
    }

    public fun to_u64_checked(arg0: u256) : u64 {
        assert!(arg0 <= 18446744073709551615, 123);
        (arg0 as u64)
    }

    public fun total_shares<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.total_shares
    }

    fun unnormal_amount_up(arg0: u256, arg1: u8) : u64 {
        if (arg0 == 0) {
            return 0
        };
        to_u64_checked(mul_div_up(arg0, 1, pow10_u256(9 - arg1)))
    }

    public fun usd9_to_raw_down(arg0: u256, arg1: u8, arg2: u256, arg3: u8) : u64 {
        if (arg0 == 0) {
            return 0
        };
        assert!(arg2 > 0, 112);
        to_u64_checked(arg0 * pow10_u256(arg3) / arg2 / pow10_u256(9 - arg1))
    }

    public fun usd9_to_raw_up(arg0: u256, arg1: u8, arg2: u256, arg3: u8) : u64 {
        if (arg0 == 0) {
            return 0
        };
        assert!(arg2 > 0, 112);
        to_u64_checked(mul_div_up(arg0, pow10_u256(arg3), arg2 * pow10_u256(9 - arg1)))
    }

    public fun version<T0, T1>(arg0: &DnCoreState<T0, T1>) : u64 {
        arg0.version
    }

    // decompiled from Move bytecode v7
}

