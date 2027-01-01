module 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_turbos {
    struct DnTurbosVaultCreatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        turbos_pool_id: 0x2::object::ID,
        navi_account_owner: address,
        quote_asset_id: u8,
        base_asset_id: u8,
        max_tvl_quote: u64,
        performance_fee_bps: u64,
        fee_treasury: address,
    }

    struct DnTurbosDepositEvent has copy, drop {
        vault_id: 0x2::object::ID,
        depositor: address,
        deposit_quote_raw: u64,
        shares_minted: u64,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
        health_factor_ray: u256,
    }

    struct DnTurbosWithdrawEvent has copy, drop {
        vault_id: 0x2::object::ID,
        withdrawer: address,
        shares_burned: u64,
        usdc_returned_raw: u64,
        debt_repaid_raw: u64,
        coll_withdrawn_raw: u64,
        health_factor_after_ray: u256,
    }

    struct DnTurbosWithdrawInKindEvent has copy, drop {
        vault_id: 0x2::object::ID,
        withdrawer: address,
        shares_burned: u64,
        quote_returned_raw: u64,
        base_returned_raw: u64,
        debt_repaid_raw: u64,
        coll_withdrawn_raw: u64,
        health_factor_after_ray: u256,
    }

    struct DnTurbosRehedgeEvent has copy, drop {
        vault_id: 0x2::object::ID,
        operator: address,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
        debt_before_raw: u64,
        debt_after_raw: u64,
        health_factor_after_ray: u256,
    }

    struct DnTurbosRebalanceEvent has copy, drop {
        vault_id: 0x2::object::ID,
        operator: address,
        old_lower_tick: u32,
        old_upper_tick: u32,
        new_lower_tick: u32,
        new_upper_tick: u32,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
        health_factor_after_ray: u256,
    }

    struct DnTurbosEmergencyDeleverageEvent has copy, drop {
        vault_id: 0x2::object::ID,
        caller: address,
        deleverage_bps: u64,
        hf_before_ray: u256,
        hf_after_ray: u256,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
    }

    struct DnTurbosFeeHarvestedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        gross_quote: u64,
        gross_base: u64,
        perf_fee_quote: u64,
        perf_fee_base: u64,
    }

    struct DnTurbosRewardCollectedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        reward_index: u64,
        treasury: address,
        reward_amount: u64,
    }

    struct DnTurbosVault<phantom T0, phantom T1, phantom T2> has key {
        id: 0x2::object::UID,
        core: 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnCoreState<T0, T1>,
        turbos_pool_id: 0x2::object::ID,
        turbos_positions_id: 0x2::object::ID,
        turbos_versioned_id: 0x2::object::ID,
        position: 0x1::option::Option<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>,
        lower_tick: u32,
        upper_tick: u32,
        total_fees_harvested_quote: u64,
        total_fees_harvested_base: u64,
        rehedge_count: u64,
        rebalance_count: u64,
    }

    public fun is_access_restricted<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : bool {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::is_access_restricted(&arg0.id)
    }

    public fun is_address_allowed<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: address) : bool {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::is_address_allowed(&arg0.id, arg1)
    }

    public fun is_address_allowlisted<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: address) : bool {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::is_address_allowlisted(&arg0.id, arg1)
    }

    public fun min_operator_cooldown_ms<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : u64 {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::min_operator_cooldown_ms(&arg0.id)
    }

    public fun navi_account_owner<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : address {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_account_owner<T0, T1>(&arg0.core)
    }

    public fun total_shares<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : u64 {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::total_shares<T0, T1>(&arg0.core)
    }

    public fun add_allowed_address<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::add_allowed_address_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    fun assert_pinned_turbos<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned) {
        assert!(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>>(arg1) == arg0.turbos_pool_id, 300);
        assert!(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions>(arg2) == arg0.turbos_positions_id, 300);
        assert!(0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned>(arg3) == arg0.turbos_versioned_id, 300);
    }

    public fun claim_navi_reward<T0, T1, T2, T3>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T3>, arg6: vector<0x1::ascii::String>, arg7: vector<address>, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T3> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::claim_navi_reward_internal<T0, T1, T3>(&arg0.core, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun claim_navi_reward_to_treasury<T0, T1, T2, T3>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T3>, arg6: vector<0x1::ascii::String>, arg7: vector<address>, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::claim_navi_reward_to_treasury_internal<T0, T1, T3>(&arg0.core, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun claim_protocol_fees<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::claim_protocol_fees_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun collect_turbos_reward<T0, T1, T2, T3>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg3: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::PoolRewardVault<T3>, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg2, arg3, arg4);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        let v0 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::fee_treasury<T0, T1>(&arg0.core);
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::collect_reward_with_return_<T1, T0, T2, T3>(arg2, arg3, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), arg5, arg6, 18446744073709551615, v0, 0x2::clock::timestamp_ms(arg7) + 60000, arg7, arg4, arg8);
        let v2 = 0x2::coin::value<T3>(&v1);
        if (v2 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T3>>(v1, v0);
        } else {
            0x2::coin::destroy_zero<T3>(v1);
        };
        let v3 = DnTurbosRewardCollectedEvent{
            vault_id      : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            reward_index  : arg6,
            treasury      : v0,
            reward_amount : v2,
        };
        0x2::event::emit<DnTurbosRewardCollectedEvent>(v3);
    }

    fun compute_base_for_quote_in_range(arg0: u128, arg1: u32, arg2: u32, arg3: u64) : u64 {
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from_u32(arg1));
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from_u32(arg2));
        assert!(v0 < arg0 && arg0 < v1, 303);
        let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_liquidity::get_liquidity_for_amount_b(v0, arg0, (arg3 as u128));
        assert!(v2 > 0, 306);
        let v3 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_liquidity::get_amount_a_for_liquidity(arg0, v1, v2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked((v3 as u256) + (v3 as u256) / 100000 + 100)
    }

    public fun core<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnCoreState<T0, T1> {
        &arg0.core
    }

    public fun create_vault<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg3: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: u8, arg8: u8, arg9: u8, arg10: u8, arg11: u8, arg12: u8, arg13: u64, arg14: u64, arg15: address, arg16: &mut 0x2::tx_context::TxContext) : (0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap) {
        let v0 = 0x2::object::new(arg16);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>>(arg0);
        let (v3, v4, v5) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::new_core_state<T0, T1>(v1, 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg3), 0x2::object::id<0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle>(arg4), 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>>(arg5), 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>>(arg6), arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16);
        let v6 = v3;
        let v7 = DnTurbosVaultCreatedEvent{
            vault_id            : v1,
            turbos_pool_id      : v2,
            navi_account_owner  : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_account_owner<T0, T1>(&v6),
            quote_asset_id      : arg7,
            base_asset_id       : arg8,
            max_tvl_quote       : arg13,
            performance_fee_bps : arg14,
            fee_treasury        : arg15,
        };
        0x2::event::emit<DnTurbosVaultCreatedEvent>(v7);
        let v8 = DnTurbosVault<T0, T1, T2>{
            id                         : v0,
            core                       : v6,
            turbos_pool_id             : v2,
            turbos_positions_id        : 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions>(arg1),
            turbos_versioned_id        : 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned>(arg2),
            position                   : 0x1::option::none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(),
            lower_tick                 : 0,
            upper_tick                 : 0,
            total_fees_harvested_quote : 0,
            total_fees_harvested_base  : 0,
            rehedge_count              : 0,
            rebalance_count            : 0,
        };
        0x2::transfer::share_object<DnTurbosVault<T0, T1, T2>>(v8);
        (v4, v5)
    }

    fun current_position_amounts<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions) : (u64, u64) {
        if (0x1::option::is_none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)) {
            return (0, 0)
        };
        let (v0, v1, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(0x1::option::borrow<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)));
        if (v2 == 0) {
            return (0, 0)
        };
        let (v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_liquidity::get_amount_for_liquidity(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg1), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v0), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v1), v2);
        (0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked((v4 as u256)), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked((v3 as u256)))
    }

    public fun deposit_usdc<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: &0x2::clock::Clock, arg12: 0x2::coin::Coin<T0>, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg14);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg1, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        let v0 = 0x2::coin::value<T0>(&arg12);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_min_deposit<T0, T1>(&arg0.core, v0);
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg1);
        let (v2, v3, v4, v5) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg11, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, v1, v2, v3, v4, v5, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let (_, _) = harvest_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg11, arg14);
        let v8 = snapshot_vault<T0, T1, T2>(arg0, arg1, arg2, arg11, arg4, arg5, arg6, arg7);
        let v9 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_lp_quote_usd9(&v8);
        let v10 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_lp_base_usd9(&v8);
        let (v11, v12) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_deposit_split<T0, T1>(&arg0.core, v0, v9, v10);
        let v13 = 0x2::coin::into_balance<T0>(arg12);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, 0x2::balance::split<T0>(&mut v13, v11), arg14);
        let v14 = 0x2::balance::zero<T1>();
        let v15 = if (v9 > 0) {
            if (v10 > 0) {
                v12 > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v15) {
            let v16 = compute_base_for_quote_in_range(v1, arg0.lower_tick, arg0.upper_tick, v12);
            let v17 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
            0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v17, 0x2::coin::from_balance<T1>(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, arg10, v16, arg14), arg14));
            let v18 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
            0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v18, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v13, v12), arg14));
            let (v19, v20) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::increase_liquidity_with_return_<T1, T0, T2>(arg1, arg2, v17, v18, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), v16, v12, 0, 0, 0x2::clock::timestamp_ms(arg11) + 60000, arg11, arg3, arg14);
            0x2::balance::join<T1>(&mut v14, 0x2::coin::into_balance<T1>(v19));
            0x2::balance::join<T0>(&mut v13, 0x2::coin::into_balance<T0>(v20));
        } else if (v9 == 0 && v10 > 0) {
            let v21 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::usd9_to_raw_down(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::raw_to_usd9(v0, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::quote_decimals<T0, T1>(&arg0.core), v2, v3), (0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::target_ltv_bps<T0, T1>(&arg0.core) as u256), 10000), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::base_decimals<T0, T1>(&arg0.core), v4, v5);
            if (v21 > 0) {
                let v22 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
                0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v22, 0x2::coin::from_balance<T1>(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, arg10, v21, arg14), arg14));
                let v23 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
                0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v23, 0x2::coin::zero<T0>(arg14));
                let (v24, v25) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::increase_liquidity_with_return_<T1, T0, T2>(arg1, arg2, v22, v23, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), v21, 0, 0, 0, 0x2::clock::timestamp_ms(arg11) + 60000, arg11, arg3, arg14);
                0x2::balance::join<T1>(&mut v14, 0x2::coin::into_balance<T1>(v24));
                0x2::balance::join<T0>(&mut v13, 0x2::coin::into_balance<T0>(v25));
            };
        };
        sweep_leftover_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v13, arg14);
        let v26 = &mut arg0.core;
        sweep_leftover_base<T0, T1>(v26, arg11, arg5, arg4, arg7, arg8, arg9, v14, arg14);
        let v27 = snapshot_vault<T0, T1, T2>(arg0, arg1, arg2, arg11, arg4, arg5, arg6, arg7);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_health_factor_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v27));
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_tvl_cap<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v27), v2, v3);
        let v28 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mint_shares_from_nav_delta<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v8), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v27), arg13, arg14);
        let v29 = DnTurbosDepositEvent{
            vault_id          : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            depositor         : 0x2::tx_context::sender(arg14),
            deposit_quote_raw : v0,
            shares_minted     : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::share_amount<T0, T1>(&v28),
            nav_before_usd9   : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v8),
            nav_after_usd9    : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v27),
            health_factor_ray : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v27),
        };
        0x2::event::emit<DnTurbosDepositEvent>(v29);
        v28
    }

    public fun donate_yield_quote<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::donate_yield_quote_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun emergency_deleverage<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &0x2::clock::Clock, arg11: u64, arg12: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg12);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg1, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        assert!(arg11 >= 2500 && arg11 <= 10000, 305);
        let (v0, v1, v2, v3) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg10, arg5);
        let v4 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::emergency_max_spot_oracle_diff_bps<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg1), v0, v1, v2, v3, true, v4);
        let v5 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, true, false, v4 + 50, 4295048017, 79226673515401279992447579054);
        let (_, _) = harvest_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg10, arg12);
        let v8 = snapshot_vault_saturating<T0, T1, T2>(arg0, arg1, arg2, arg10, arg4, arg5, arg6, arg7);
        let v9 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v8);
        let v10 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v8);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v8);
        let v12 = v11;
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_emergency_eligible<T0, T1>(&arg0.core, v9);
        let (_, _, v15) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(0x1::option::borrow<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)));
        let v16 = (((v15 as u256) * (arg11 as u256) / 10000) as u128);
        let (v17, v18) = if (v16 > 0) {
            let (v19, v20) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T1, T0, T2>(arg1, arg2, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), v16, 0, 0, 0x2::clock::timestamp_ms(arg10) + 60000, arg10, arg3, arg12);
            (0x2::coin::into_balance<T1>(v19), 0x2::coin::into_balance<T0>(v20))
        } else {
            (0x2::balance::zero<T1>(), 0x2::balance::zero<T0>())
        };
        let v21 = v18;
        let v22 = v17;
        0x2::balance::join<T0>(&mut v21, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core));
        0x2::balance::join<T1>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_base<T0, T1>(&mut arg0.core));
        if (0x2::balance::value<T1>(&v22) > 0 && v11 > 0) {
            let v23 = if (0x2::balance::value<T1>(&v22) > v11) {
                v11
            } else {
                0x2::balance::value<T1>(&v22)
            };
            let v24 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg10, arg5, arg4, arg7, arg8, arg9, 0x2::balance::split<T1>(&mut v22, v23), arg12);
            let v25 = v23 - 0x2::balance::value<T1>(&v24);
            let v26 = if (v11 > v25) {
                v11 - v25
            } else {
                0
            };
            v12 = v26;
            0x2::balance::join<T1>(&mut v22, v24);
        };
        if (v12 > 0 && 0x2::balance::value<T0>(&v21) > 0) {
            let (v27, v28) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_quote_price(&v8);
            let (v29, v30) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_base_price(&v8);
            let (v31, v32) = swap_quote_for_base_bounded<T0, T1, T2>(arg1, arg3, v21, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::usd9_to_raw_up(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_up(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::raw_to_usd9(v12, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::base_decimals<T0, T1>(&arg0.core), v29, v30), 10200, 10000), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::quote_decimals<T0, T1>(&arg0.core), v27, v28), v5, arg10, arg12);
            let v33 = v31;
            v21 = v32;
            if (0x2::balance::value<T1>(&v33) > 0) {
                0x2::balance::join<T1>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg10, arg5, arg4, arg7, arg8, arg9, v33, arg12));
            } else {
                0x2::balance::destroy_zero<T1>(v33);
            };
        };
        sweep_leftover_quote<T0, T1>(&arg0.core, arg10, arg4, arg6, arg8, arg9, v21, arg12);
        if (0x2::balance::value<T1>(&v22) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v22);
        } else {
            0x2::balance::destroy_zero<T1>(v22);
        };
        let v34 = snapshot_vault_saturating<T0, T1, T2>(arg0, arg1, arg2, arg10, arg4, arg5, arg6, arg7);
        let v35 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v34);
        let v36 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v34);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_emergency_result(v9, v35, v10, v36, 300);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_emergency_completion<T0, T1>(&arg0.core, arg11, 10000, v35);
        let v37 = DnTurbosEmergencyDeleverageEvent{
            vault_id        : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            caller          : 0x2::tx_context::sender(arg12),
            deleverage_bps  : arg11,
            hf_before_ray   : v9,
            hf_after_ray    : v35,
            nav_before_usd9 : v10,
            nav_after_usd9  : v36,
        };
        0x2::event::emit<DnTurbosEmergencyDeleverageEvent>(v37);
    }

    public fun harvest_and_supply_fees<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg11);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg1, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        let (v0, v1) = harvest_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg10, arg11);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_permissionless_harvest_non_dust(v0, v1);
        sweep_leftover_quote<T0, T1>(&arg0.core, arg10, arg4, arg6, arg8, arg9, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core), arg11);
    }

    fun harvest_fees_internal<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : (u64, u64) {
        if (0x1::option::is_none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)) {
            return (0, 0)
        };
        let (v0, v1) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::collect_with_return_<T1, T0, T2>(arg1, arg2, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), 18446744073709551615, 18446744073709551615, 0x2::tx_context::sender(arg5), 0x2::clock::timestamp_ms(arg4) + 60000, arg4, arg3, arg5);
        let (v2, v3, v4, v5) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::absorb_harvested_fees<T0, T1>(&mut arg0.core, 0x2::coin::into_balance<T0>(v1), 0x2::coin::into_balance<T1>(v0));
        if (v2 > 0 || v3 > 0) {
            arg0.total_fees_harvested_quote = arg0.total_fees_harvested_quote + v2;
            arg0.total_fees_harvested_base = arg0.total_fees_harvested_base + v3;
            let v6 = DnTurbosFeeHarvestedEvent{
                vault_id       : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
                gross_quote    : v2,
                gross_base     : v3,
                perf_fee_quote : v4,
                perf_fee_base  : v5,
            };
            0x2::event::emit<DnTurbosFeeHarvestedEvent>(v6);
        };
        (v2, v3)
    }

    public fun has_position<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : bool {
        0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)
    }

    public fun migrate_version<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::migrate_version_internal<T0, T1>(&mut arg0.core, arg1);
    }

    public fun open_initial_position<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg3: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: &0x2::clock::Clock, arg13: u32, arg14: u32, arg15: 0x2::coin::Coin<T0>, arg16: u64, arg17: &mut 0x2::tx_context::TxContext) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg2, arg3, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg5, arg6, arg7, arg8);
        assert!(0x1::option::is_none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 301);
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_tick_spacing<T1, T0, T2>(arg2);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_lt(arg13, arg14), 303);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg13, v0) && 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg14, v0), 303);
        let v1 = 0x2::coin::value<T0>(&arg15);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_min_deposit<T0, T1>(&arg0.core, v1);
        let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg2);
        let (v3, v4, v5, v6) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg12, arg6);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, v2, v3, v4, v5, v6, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let v7 = snapshot_vault<T0, T1, T2>(arg0, arg2, arg3, arg12, arg5, arg6, arg7, arg8);
        let (v8, v9) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_centered_deposit_split<T0, T1>(&arg0.core, v1);
        assert!(v9 > 0, 306);
        let v10 = 0x2::coin::into_balance<T0>(arg15);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, 0x2::balance::split<T0>(&mut v10, v8), arg17);
        let v11 = compute_base_for_quote_in_range(v2, arg13, arg14, v9);
        let (v12, v13) = tick_to_abs_neg(arg13);
        let (v14, v15) = tick_to_abs_neg(arg14);
        let v16 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
        0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v16, 0x2::coin::from_balance<T1>(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg12, arg6, arg5, arg8, arg9, arg10, arg11, v11, arg17), arg17));
        let v17 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
        0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v17, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v10, v9), arg17));
        let (v18, v19, v20) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::mint_with_return_<T1, T0, T2>(arg2, arg3, v16, v17, v12, v13, v14, v15, v11, v9, 0, 0, 0x2::clock::timestamp_ms(arg12) + 60000, arg12, arg4, arg17);
        0x2::balance::join<T0>(&mut v10, 0x2::coin::into_balance<T0>(v20));
        sweep_leftover_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, v10, arg17);
        let v21 = &mut arg0.core;
        sweep_leftover_base<T0, T1>(v21, arg12, arg6, arg5, arg8, arg9, arg10, 0x2::coin::into_balance<T1>(v19), arg17);
        0x1::option::fill<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position, v18);
        arg0.lower_tick = arg13;
        arg0.upper_tick = arg14;
        let v22 = snapshot_vault<T0, T1, T2>(arg0, arg2, arg3, arg12, arg5, arg6, arg7, arg8);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_health_factor_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v22));
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_tvl_cap<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v22), v3, v4);
        let v23 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mint_shares_from_nav_delta<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v7), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v22), arg16, arg17);
        let v24 = DnTurbosDepositEvent{
            vault_id          : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            depositor         : 0x2::tx_context::sender(arg17),
            deposit_quote_raw : v1,
            shares_minted     : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::share_amount<T0, T1>(&v23),
            nav_before_usd9   : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v7),
            nav_after_usd9    : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v22),
            health_factor_ray : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v22),
        };
        0x2::event::emit<DnTurbosDepositEvent>(v24);
        v23
    }

    public fun position_id<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : 0x2::object::ID {
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(0x1::option::borrow<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position))
    }

    public fun position_liquidity<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions) : u128 {
        if (0x1::option::is_none<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)) {
            return 0
        };
        let (_, _, v2) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg1, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(0x1::option::borrow<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)));
        v2
    }

    public fun rebalance_count<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : u64 {
        arg0.rebalance_count
    }

    public fun rebalance_range<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg3: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: &0x2::clock::Clock, arg13: u32, arg14: u32, arg15: u64, arg16: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg2, arg3, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg5, arg6, arg7, arg8);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        assert!(arg15 > 0, 306);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_and_touch_operator_cooldown(&mut arg0.id, arg12);
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_tick_spacing<T1, T0, T2>(arg2);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_lt(arg13, arg14), 303);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg13, v0) && 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg14, v0), 303);
        let (v1, v2, v3, v4) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg12, arg6);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg2), v1, v2, v3, v4, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let v5 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::operator_swap_limit_bps<T0, T1>(&arg0.core);
        let v6 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v1, v2, v3, v4, true, true, v5, 4295048017, 79226673515401279992447579054);
        let v7 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v1, v2, v3, v4, true, false, v5, 4295048017, 79226673515401279992447579054);
        let (_, _) = harvest_fees_internal<T0, T1, T2>(arg0, arg2, arg3, arg4, arg12, arg16);
        let v10 = snapshot_vault<T0, T1, T2>(arg0, arg2, arg3, arg12, arg5, arg6, arg7, arg8);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v10);
        let v12 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v10);
        let v13 = 0x2::clock::timestamp_ms(arg12) + 60000;
        let v14 = 0x1::option::extract<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position);
        let (_, _, v17) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg3, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&v14));
        let (v18, v19) = if (v17 > 0) {
            let (v20, v21) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T1, T0, T2>(arg2, arg3, &mut v14, v17, 0, 0, v13, arg12, arg4, arg16);
            (0x2::coin::into_balance<T1>(v20), 0x2::coin::into_balance<T0>(v21))
        } else {
            (0x2::balance::zero<T1>(), 0x2::balance::zero<T0>())
        };
        let v22 = v19;
        let v23 = v18;
        let (v24, v25) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::collect_with_return_<T1, T0, T2>(arg2, arg3, &mut v14, 18446744073709551615, 18446744073709551615, 0x2::tx_context::sender(arg16), v13, arg12, arg4, arg16);
        0x2::balance::join<T1>(&mut v23, 0x2::coin::into_balance<T1>(v24));
        0x2::balance::join<T0>(&mut v22, 0x2::coin::into_balance<T0>(v25));
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::burn<T1, T0, T2>(arg3, v14, arg4, arg16);
        0x2::balance::join<T0>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core));
        0x2::balance::join<T1>(&mut v23, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_base<T0, T1>(&mut arg0.core));
        let v26 = 0x2::balance::value<T1>(&v23);
        if (v26 > v12) {
            let v27 = swap_exact_base_to_quote<T0, T1, T2>(arg2, arg4, 0x2::balance::split<T1>(&mut v23, v26 - v12), v6, arg12, arg16);
            0x2::balance::join<T0>(&mut v22, v27);
        } else if (v12 > v26) {
            let (v28, v29, v30) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg2, 0x2::tx_context::sender(arg16), false, ((v12 - v26) as u128), false, v7, arg12, arg4, arg16);
            let v31 = v30;
            0x2::coin::destroy_zero<T0>(v29);
            let (_, _, v34) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v31);
            0x2::balance::join<T1>(&mut v23, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg12, arg6, arg5, arg8, arg9, arg10, 0x2::coin::into_balance<T1>(v28), arg16));
            if (0x2::balance::value<T0>(&v22) < v34) {
                0x2::balance::join<T0>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg12, arg6, arg5, arg7, arg9, arg10, arg11, v34 - 0x2::balance::value<T0>(&v22), arg16));
            };
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg2, 0x2::coin::zero<T1>(arg16), 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v22, v34), arg16), v31, arg4);
        };
        let v35 = compute_base_for_quote_in_range(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg2), arg13, arg14, arg15);
        if (0x2::balance::value<T0>(&v22) > arg15) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, 0x2::balance::split<T0>(&mut v22, 0x2::balance::value<T0>(&v22) - arg15), arg16);
        };
        if (0x2::balance::value<T1>(&v23) > v35) {
            let v36 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg12, arg6, arg5, arg8, arg9, arg10, 0x2::balance::split<T1>(&mut v23, 0x2::balance::value<T1>(&v23) - v35), arg16);
            if (0x2::balance::value<T1>(&v36) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v36);
            } else {
                0x2::balance::destroy_zero<T1>(v36);
            };
        };
        if (0x2::balance::value<T1>(&v23) < v35) {
            0x2::balance::join<T1>(&mut v23, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg12, arg6, arg5, arg8, arg9, arg10, arg11, v35 - 0x2::balance::value<T1>(&v23), arg16));
        };
        if (0x2::balance::value<T0>(&v22) < arg15) {
            0x2::balance::join<T0>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg12, arg6, arg5, arg7, arg9, arg10, arg11, arg15 - 0x2::balance::value<T0>(&v22), arg16));
        };
        let (v37, v38) = tick_to_abs_neg(arg13);
        let (v39, v40) = tick_to_abs_neg(arg14);
        let v41 = 0x1::vector::empty<0x2::coin::Coin<T1>>();
        0x1::vector::push_back<0x2::coin::Coin<T1>>(&mut v41, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut v23, v35), arg16));
        let v42 = 0x1::vector::empty<0x2::coin::Coin<T0>>();
        0x1::vector::push_back<0x2::coin::Coin<T0>>(&mut v42, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v22, arg15), arg16));
        let (v43, v44, v45) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::mint_with_return_<T1, T0, T2>(arg2, arg3, v41, v42, v37, v38, v39, v40, v35, arg15, 0, 0, v13, arg12, arg4, arg16);
        0x2::balance::join<T0>(&mut v22, 0x2::coin::into_balance<T0>(v45));
        0x2::balance::join<T1>(&mut v23, 0x2::coin::into_balance<T1>(v44));
        sweep_leftover_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, v22, arg16);
        let v46 = &mut arg0.core;
        sweep_leftover_base<T0, T1>(v46, arg12, arg6, arg5, arg8, arg9, arg10, v23, arg16);
        0x1::option::fill<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position, v43);
        arg0.lower_tick = arg13;
        arg0.upper_tick = arg14;
        arg0.rebalance_count = arg0.rebalance_count + 1;
        let v47 = snapshot_vault<T0, T1, T2>(arg0, arg2, arg3, arg12, arg5, arg6, arg7, arg8);
        let v48 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v47);
        let v49 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v47);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_health_factor_ok<T0, T1>(&arg0.core, v49);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator_nav_preserved<T0, T1>(&arg0.core, v11, v48);
        let v50 = DnTurbosRebalanceEvent{
            vault_id                : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            operator                : 0x2::tx_context::sender(arg16),
            old_lower_tick          : arg0.lower_tick,
            old_upper_tick          : arg0.upper_tick,
            new_lower_tick          : arg13,
            new_upper_tick          : arg14,
            nav_before_usd9         : v11,
            nav_after_usd9          : v48,
            health_factor_after_ray : v49,
        };
        0x2::event::emit<DnTurbosRebalanceEvent>(v50);
    }

    public fun rehedge_count<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : u64 {
        arg0.rehedge_count
    }

    public fun rehedge_delta<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg3: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg6: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg10: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg11: &mut 0x3::sui_system::SuiSystemState, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg2, arg3, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg5, arg6, arg7, arg8);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_and_touch_operator_cooldown(&mut arg0.id, arg12);
        let (v0, v1, v2, v3) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg12, arg6);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg2), v0, v1, v2, v3, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let v4 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::operator_swap_limit_bps<T0, T1>(&arg0.core);
        let v5 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, true, true, v4, 4295048017, 79226673515401279992447579054);
        let v6 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, true, false, v4, 4295048017, 79226673515401279992447579054);
        let (_, _) = harvest_fees_internal<T0, T1, T2>(arg0, arg2, arg3, arg4, arg12, arg13);
        let v9 = snapshot_vault<T0, T1, T2>(arg0, arg2, arg3, arg12, arg5, arg6, arg7, arg8);
        let v10 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v9);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v9);
        let v12 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core);
        let v13 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_base<T0, T1>(&mut arg0.core);
        let (_, v15) = current_position_amounts<T0, T1, T2>(arg0, arg2, arg3);
        let v16 = 0x2::balance::value<T1>(&v13);
        let v17 = (v15 as u128) + (v16 as u128);
        let v18 = (v11 as u128);
        if (v17 > v18) {
            let v19 = ((v17 - v18) as u64);
            let v20 = if (v16 >= v19) {
                v19
            } else {
                v16
            };
            if (v20 > 0) {
                let v21 = swap_exact_base_to_quote<T0, T1, T2>(arg2, arg4, 0x2::balance::split<T1>(&mut v13, v20), v5, arg12, arg13);
                0x2::balance::join<T0>(&mut v12, v21);
            };
            sweep_leftover_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, v12, arg13);
            let v22 = v19 - v20;
            if (v22 > 0) {
                let (v23, v24, v25) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg2, 0x2::tx_context::sender(arg13), true, (v22 as u128), true, v5, arg12, arg4, arg13);
                let v26 = v25;
                0x2::coin::destroy_zero<T1>(v23);
                let (_, _, v29) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v26);
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, 0x2::coin::into_balance<T0>(v24), arg13);
                0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg2, 0x2::coin::from_balance<T1>(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg12, arg6, arg5, arg8, arg9, arg10, arg11, v29, arg13), arg13), 0x2::coin::zero<T0>(arg13), v26, arg4);
            };
            if (0x2::balance::value<T1>(&v13) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v13);
            } else {
                0x2::balance::destroy_zero<T1>(v13);
            };
        } else if (v18 > v17) {
            let v30 = ((v18 - v17) as u64);
            let (v31, v32, v33) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg2, 0x2::tx_context::sender(arg13), false, (v30 as u128), false, v6, arg12, arg4, arg13);
            let v34 = v33;
            0x2::coin::destroy_zero<T0>(v32);
            let (_, _, v37) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v34);
            0x2::balance::join<T1>(&mut v13, 0x2::coin::into_balance<T1>(v31));
            assert!(0x2::balance::value<T1>(&v13) == v30 + v16, 304);
            let v38 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg12, arg6, arg5, arg8, arg9, arg10, v13, arg13);
            if (0x2::balance::value<T1>(&v38) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v38);
            } else {
                0x2::balance::destroy_zero<T1>(v38);
            };
            let v39 = 0x2::balance::value<T0>(&v12);
            if (v39 < v37) {
                0x2::balance::join<T0>(&mut v12, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg12, arg6, arg5, arg7, arg9, arg10, arg11, v37 - v39, arg13));
            };
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg2, 0x2::coin::zero<T1>(arg13), 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v12, v37), arg13), v34, arg4);
            sweep_leftover_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, v12, arg13);
        } else {
            sweep_leftover_quote<T0, T1>(&arg0.core, arg12, arg5, arg7, arg9, arg10, v12, arg13);
            if (0x2::balance::value<T1>(&v13) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v13);
            } else {
                0x2::balance::destroy_zero<T1>(v13);
            };
        };
        let v40 = snapshot_vault<T0, T1, T2>(arg0, arg2, arg3, arg12, arg5, arg6, arg7, arg8);
        let v41 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v40);
        let v42 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v40);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator_nav_preserved<T0, T1>(&arg0.core, v10, v41);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_withdraw_hf_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v9), v42);
        arg0.rehedge_count = arg0.rehedge_count + 1;
        let v43 = DnTurbosRehedgeEvent{
            vault_id                : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            operator                : 0x2::tx_context::sender(arg13),
            nav_before_usd9         : v10,
            nav_after_usd9          : v41,
            debt_before_raw         : v11,
            debt_after_raw          : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v40),
            health_factor_after_ray : v42,
        };
        0x2::event::emit<DnTurbosRehedgeEvent>(v43);
    }

    public fun remove_allowed_address<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::remove_allowed_address_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    public fun rotate_operator<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::rotate_operator_internal<T0, T1>(&mut arg0.core, arg1, arg2, arg3);
    }

    public fun set_access_restricted<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: bool) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_access_restricted_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    public fun set_fee_treasury<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_fee_treasury_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_max_tvl_quote<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_max_tvl_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_operator_cooldown<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_operator_cooldown_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    public fun set_paused<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: bool) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_paused_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_performance_fee<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_performance_fee_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_risk_params<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64, arg3: u256, arg4: u256, arg5: u64, arg6: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_risk_params_internal<T0, T1>(&mut arg0.core, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun snapshot_vault<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x2::clock::Clock, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::NavSnapshot {
        let (v0, v1) = current_position_amounts<T0, T1, T2>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_nav_snapshot<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6, arg7, v0, v1)
    }

    fun snapshot_vault_saturating<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x2::clock::Clock, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::NavSnapshot {
        let (v0, v1) = current_position_amounts<T0, T1, T2>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_nav_snapshot_saturating<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6, arg7, v0, v1)
    }

    fun swap_exact_base_to_quote<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg2);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg0, 0x2::tx_context::sender(arg5), true, (v0 as u128), true, arg3, arg4, arg1, arg5);
        let v4 = v3;
        0x2::coin::destroy_zero<T1>(v1);
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v4);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg0, 0x2::coin::from_balance<T1>(0x2::balance::split<T1>(&mut arg2, v7), arg5), 0x2::coin::zero<T0>(arg5), v4, arg1);
        0x2::balance::destroy_zero<T1>(arg2);
        0x2::coin::into_balance<T0>(v2)
    }

    fun swap_quote_for_base_bounded<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: u128, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        let v1 = if (v0 > arg3) {
            arg3
        } else {
            v0
        };
        if (v1 == 0) {
            return (0x2::balance::zero<T1>(), arg2)
        };
        let (v2, v3, v4) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg0, 0x2::tx_context::sender(arg6), false, (v1 as u128), true, arg4, arg5, arg1, arg6);
        let v5 = v4;
        0x2::coin::destroy_zero<T0>(v3);
        let (_, _, v8) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v5);
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg0, 0x2::coin::zero<T1>(arg6), 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut arg2, v8), arg6), v5, arg1);
        (0x2::coin::into_balance<T1>(v2), arg2)
    }

    fun sweep_leftover_base<T0, T1>(arg0: &mut 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg7: 0x2::balance::Balance<T1>, arg8: &mut 0x2::tx_context::TxContext) {
        let v0 = 0x2::balance::value<T1>(&arg7);
        if (v0 >= 1000000) {
            let v1 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
            if (0x2::balance::value<T1>(&v1) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(arg0, v1);
            } else {
                0x2::balance::destroy_zero<T1>(v1);
            };
        } else if (v0 > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(arg0, arg7);
        } else {
            0x2::balance::destroy_zero<T1>(arg7);
        };
    }

    fun sweep_leftover_quote<T0, T1>(arg0: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnCoreState<T0, T1>, arg1: &0x2::clock::Clock, arg2: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg6: 0x2::balance::Balance<T0>, arg7: &mut 0x2::tx_context::TxContext) {
        if (0x2::balance::value<T0>(&arg6) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        } else {
            0x2::balance::destroy_zero<T0>(arg6);
        };
    }

    public fun tick_range<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : (u32, u32) {
        (arg0.lower_tick, arg0.upper_tick)
    }

    fun tick_to_abs_neg(arg0: u32) : (u32, bool) {
        if (arg0 < 2147483648) {
            (arg0, false)
        } else {
            (((4294967296 - (arg0 as u64)) as u32), true)
        }
    }

    public fun total_fees_harvested<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : (u64, u64) {
        (arg0.total_fees_harvested_quote, arg0.total_fees_harvested_base)
    }

    public fun turbos_pool_id<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : 0x2::object::ID {
        arg0.turbos_pool_id
    }

    public fun turbos_positions_id<T0, T1, T2>(arg0: &DnTurbosVault<T0, T1, T2>) : 0x2::object::ID {
        arg0.turbos_positions_id
    }

    public fun withdraw_in_kind<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: &0x2::clock::Clock, arg12: 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1>, arg13: 0x2::coin::Coin<T1>, arg14: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg14);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg1, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        let (_, _) = harvest_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg11, arg14);
        let v2 = snapshot_vault_saturating<T0, T1, T2>(arg0, arg1, arg2, arg11, arg4, arg5, arg6, arg7);
        let (v3, v4) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::burn_share<T0, T1>(&mut arg0.core, arg12);
        let v5 = (v3 as u256);
        let v6 = (v4 as u256);
        let (_, _, v9) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(0x1::option::borrow<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)));
        let v10 = (((v9 as u256) * v5 / v6) as u128);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_up((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v2) as u256), v5, v6));
        let v12 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_coll_quote_raw(&v2) as u256), v5, v6));
        let (v13, v14) = if (v10 > 0) {
            let (v15, v16) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T1, T0, T2>(arg1, arg2, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), v10, 0, 0, 0x2::clock::timestamp_ms(arg11) + 60000, arg11, arg3, arg14);
            (0x2::coin::into_balance<T1>(v15), 0x2::coin::into_balance<T0>(v16))
        } else {
            (0x2::balance::zero<T1>(), 0x2::balance::zero<T0>())
        };
        let v17 = v14;
        let v18 = v13;
        0x2::balance::join<T0>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_quote<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_quote_value<T0, T1>(&arg0.core) as u256), v5, v6))));
        0x2::balance::join<T1>(&mut v18, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_base<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_base_value<T0, T1>(&arg0.core) as u256), v5, v6))));
        0x2::balance::join<T1>(&mut v18, 0x2::coin::into_balance<T1>(arg13));
        assert!(0x2::balance::value<T1>(&v18) >= v11, 308);
        if (v11 > 0) {
            0x2::balance::join<T1>(&mut v18, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, 0x2::balance::split<T1>(&mut v18, v11), arg14));
        };
        0x2::balance::join<T0>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg11, arg5, arg4, arg6, arg8, arg9, arg10, v12, arg14));
        let v19 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_health_factor<T0, T1>(&arg0.core, arg11, arg4, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_withdraw_hf_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v2), v19);
        let v20 = DnTurbosWithdrawInKindEvent{
            vault_id                : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            withdrawer              : 0x2::tx_context::sender(arg14),
            shares_burned           : v3,
            quote_returned_raw      : 0x2::balance::value<T0>(&v17),
            base_returned_raw       : 0x2::balance::value<T1>(&v18),
            debt_repaid_raw         : v11,
            coll_withdrawn_raw      : v12,
            health_factor_after_ray : v19,
        };
        0x2::event::emit<DnTurbosWithdrawInKindEvent>(v20);
        (0x2::coin::from_balance<T0>(v17, arg14), 0x2::coin::from_balance<T1>(v18, arg14))
    }

    public fun withdraw_usdc<T0, T1, T2>(arg0: &mut DnTurbosVault<T0, T1, T2>, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T1, T0, T2>, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::Positions, arg3: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: &0x2::clock::Clock, arg12: 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1>, arg13: u64, arg14: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg14);
        assert_pinned_turbos<T0, T1, T2>(arg0, arg1, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position), 302);
        let (v0, v1, v2, v3) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg11, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T1, T0, T2>(arg1), v0, v1, v2, v3, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let (_, _) = harvest_fees_internal<T0, T1, T2>(arg0, arg1, arg2, arg3, arg11, arg14);
        let v6 = snapshot_vault<T0, T1, T2>(arg0, arg1, arg2, arg11, arg4, arg5, arg6, arg7);
        let (v7, v8) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::burn_share<T0, T1>(&mut arg0.core, arg12);
        let v9 = (v7 as u256);
        let v10 = (v8 as u256);
        let (_, _, v13) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::get_position_info(arg2, 0x2::object::id_address<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(0x1::option::borrow<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&arg0.position)));
        let v14 = (((v13 as u256) * v9 / v10) as u128);
        let v15 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_up((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v6) as u256), v9, v10));
        let v16 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_coll_quote_raw(&v6) as u256), v9, v10));
        let (v17, v18) = if (v14 > 0) {
            let (v19, v20) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_manager::decrease_liquidity_with_return_<T1, T0, T2>(arg1, arg2, 0x1::option::borrow_mut<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::position_nft::TurbosPositionNFT>(&mut arg0.position), v14, 0, 0, 0x2::clock::timestamp_ms(arg11) + 60000, arg11, arg3, arg14);
            (0x2::coin::into_balance<T1>(v19), 0x2::coin::into_balance<T0>(v20))
        } else {
            (0x2::balance::zero<T1>(), 0x2::balance::zero<T0>())
        };
        let v21 = v18;
        let v22 = v17;
        0x2::balance::join<T0>(&mut v21, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_quote<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_quote_value<T0, T1>(&arg0.core) as u256), v9, v10))));
        0x2::balance::join<T1>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_base<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_base_value<T0, T1>(&arg0.core) as u256), v9, v10))));
        let v23 = 0x2::balance::value<T1>(&v22);
        if (v23 < v15) {
            let (v24, v25, v26) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T1, T0, T2>(arg1, 0x2::tx_context::sender(arg14), false, ((v15 - v23) as u128), false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, true, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core) + 100, 4295048017, 79226673515401279992447579054), arg11, arg3, arg14);
            let v27 = v26;
            0x2::coin::destroy_zero<T0>(v25);
            let (_, _, v30) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T1, T0>(&v27);
            0x2::balance::join<T1>(&mut v22, 0x2::coin::into_balance<T1>(v24));
            let v31 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, v22, arg14);
            if (0x2::balance::value<T1>(&v31) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v31);
            } else {
                0x2::balance::destroy_zero<T1>(v31);
            };
            0x2::balance::join<T0>(&mut v21, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg11, arg5, arg4, arg6, arg8, arg9, arg10, v16, arg14));
            assert!(0x2::balance::value<T0>(&v21) >= v30, 307);
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T1, T0, T2>(arg1, 0x2::coin::zero<T1>(arg14), 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(&mut v21, v30), arg14), v27, arg3);
        } else {
            if (v15 > 0) {
                0x2::balance::join<T1>(&mut v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, 0x2::balance::split<T1>(&mut v22, v15), arg14));
            };
            0x2::balance::join<T0>(&mut v21, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg11, arg5, arg4, arg6, arg8, arg9, arg10, v16, arg14));
            if (0x2::balance::value<T1>(&v22) > 0) {
                let v32 = swap_exact_base_to_quote<T0, T1, T2>(arg1, arg3, v22, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, true, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core) + 100, 4295048017, 79226673515401279992447579054), arg11, arg14);
                0x2::balance::join<T0>(&mut v21, v32);
            } else {
                0x2::balance::destroy_zero<T1>(v22);
            };
        };
        let v33 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_health_factor<T0, T1>(&arg0.core, arg11, arg4, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_withdraw_hf_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v6), v33);
        let v34 = 0x2::balance::value<T0>(&v21);
        assert!(v34 >= arg13, 304);
        let v35 = DnTurbosWithdrawEvent{
            vault_id                : 0x2::object::id<DnTurbosVault<T0, T1, T2>>(arg0),
            withdrawer              : 0x2::tx_context::sender(arg14),
            shares_burned           : v7,
            usdc_returned_raw       : v34,
            debt_repaid_raw         : v15,
            coll_withdrawn_raw      : v16,
            health_factor_after_ray : v33,
        };
        0x2::event::emit<DnTurbosWithdrawEvent>(v35);
        0x2::coin::from_balance<T0>(v21, arg14)
    }

    // decompiled from Move bytecode v7
}

