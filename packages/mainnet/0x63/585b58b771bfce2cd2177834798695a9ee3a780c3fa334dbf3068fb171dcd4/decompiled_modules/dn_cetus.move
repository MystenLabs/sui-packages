module 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_cetus {
    struct DnVaultCreatedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        cetus_pool_id: 0x2::object::ID,
        navi_account_owner: address,
        quote_asset_id: u8,
        base_asset_id: u8,
        max_tvl_quote: u64,
        performance_fee_bps: u64,
        fee_treasury: address,
    }

    struct DnDepositEvent has copy, drop {
        vault_id: 0x2::object::ID,
        depositor: address,
        deposit_quote_raw: u64,
        shares_minted: u64,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
        health_factor_ray: u256,
    }

    struct DnWithdrawEvent has copy, drop {
        vault_id: 0x2::object::ID,
        withdrawer: address,
        shares_burned: u64,
        usdc_returned_raw: u64,
        debt_repaid_raw: u64,
        coll_withdrawn_raw: u64,
        health_factor_after_ray: u256,
    }

    struct DnWithdrawInKindEvent has copy, drop {
        vault_id: 0x2::object::ID,
        withdrawer: address,
        shares_burned: u64,
        quote_returned_raw: u64,
        base_returned_raw: u64,
        debt_repaid_raw: u64,
        coll_withdrawn_raw: u64,
        health_factor_after_ray: u256,
    }

    struct DnRehedgeEvent has copy, drop {
        vault_id: 0x2::object::ID,
        operator: address,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
        debt_before_raw: u64,
        debt_after_raw: u64,
        health_factor_after_ray: u256,
    }

    struct DnRebalanceEvent has copy, drop {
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

    struct DnEmergencyDeleverageEvent has copy, drop {
        vault_id: 0x2::object::ID,
        caller: address,
        deleverage_bps: u64,
        hf_before_ray: u256,
        hf_after_ray: u256,
        nav_before_usd9: u256,
        nav_after_usd9: u256,
    }

    struct DnFeeHarvestedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        gross_quote: u64,
        gross_base: u64,
        perf_fee_quote: u64,
        perf_fee_base: u64,
    }

    struct DnCetusRewardCollectedEvent has copy, drop {
        vault_id: 0x2::object::ID,
        treasury: address,
        reward_amount: u64,
    }

    struct DnCetusVault<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        core: 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnCoreState<T0, T1>,
        cetus_pool_id: 0x2::object::ID,
        cetus_global_config_id: 0x2::object::ID,
        position: 0x1::option::Option<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>,
        lower_tick: u32,
        upper_tick: u32,
        total_fees_harvested_quote: u64,
        total_fees_harvested_base: u64,
        rehedge_count: u64,
        rebalance_count: u64,
    }

    public fun add_allowed_address<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::add_allowed_address_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    fun assert_pinned_cetus<T0, T1>(arg0: &DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>) {
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig>(arg1) == arg0.cetus_global_config_id, 200);
        assert!(0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2) == arg0.cetus_pool_id, 200);
    }

    public fun cetus_pool_id<T0, T1>(arg0: &DnCetusVault<T0, T1>) : 0x2::object::ID {
        arg0.cetus_pool_id
    }

    public fun claim_navi_reward<T0, T1, T2>(arg0: &DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T2>, arg6: vector<0x1::ascii::String>, arg7: vector<address>, arg8: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T2> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::claim_navi_reward_internal<T0, T1, T2>(&arg0.core, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun claim_navi_reward_to_treasury<T0, T1, T2>(arg0: &DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::RewardFund<T2>, arg6: vector<0x1::ascii::String>, arg7: vector<address>, arg8: &mut 0x2::tx_context::TxContext) : u64 {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::claim_navi_reward_to_treasury_internal<T0, T1, T2>(&arg0.core, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
    }

    public fun claim_protocol_fees<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::claim_protocol_fees_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun collect_cetus_reward<T0, T1, T2>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::rewarder::RewarderGlobalVault, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_cetus<T0, T1>(arg0, arg2, arg3);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_reward<T0, T1, T2>(arg2, arg3, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), arg4, true, arg5);
        let v1 = 0x2::balance::value<T2>(&v0);
        let v2 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::fee_treasury<T0, T1>(&arg0.core);
        if (v1 > 0) {
            0x2::transfer::public_transfer<0x2::coin::Coin<T2>>(0x2::coin::from_balance<T2>(v0, arg6), v2);
        } else {
            0x2::balance::destroy_zero<T2>(v0);
        };
        let v3 = DnCetusRewardCollectedEvent{
            vault_id      : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            treasury      : v2,
            reward_amount : v1,
        };
        0x2::event::emit<DnCetusRewardCollectedEvent>(v3);
    }

    public fun core<T0, T1>(arg0: &DnCetusVault<T0, T1>) : &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnCoreState<T0, T1> {
        &arg0.core
    }

    public fun create_vault<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg3: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg4: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg6: u8, arg7: u8, arg8: u8, arg9: u8, arg10: u8, arg11: u8, arg12: u64, arg13: u64, arg14: address, arg15: &mut 0x2::tx_context::TxContext) : (0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap) {
        let v0 = 0x2::object::new(arg15);
        let v1 = 0x2::object::uid_to_inner(&v0);
        let v2 = 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg1);
        let (v3, v4, v5) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::new_core_state<T0, T1>(v1, 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage>(arg2), 0x2::object::id<0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle>(arg3), 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>>(arg4), 0x2::object::id<0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>>(arg5), arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        let v6 = v3;
        let v7 = DnVaultCreatedEvent{
            vault_id            : v1,
            cetus_pool_id       : v2,
            navi_account_owner  : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_account_owner<T0, T1>(&v6),
            quote_asset_id      : arg6,
            base_asset_id       : arg7,
            max_tvl_quote       : arg12,
            performance_fee_bps : arg13,
            fee_treasury        : arg14,
        };
        0x2::event::emit<DnVaultCreatedEvent>(v7);
        let v8 = DnCetusVault<T0, T1>{
            id                         : v0,
            core                       : v6,
            cetus_pool_id              : v2,
            cetus_global_config_id     : 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig>(arg0),
            position                   : 0x1::option::none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(),
            lower_tick                 : 0,
            upper_tick                 : 0,
            total_fees_harvested_quote : 0,
            total_fees_harvested_base  : 0,
            rehedge_count              : 0,
            rebalance_count            : 0,
        };
        0x2::transfer::share_object<DnCetusVault<T0, T1>>(v8);
        (v4, v5)
    }

    fun current_position_amounts<T0, T1>(arg0: &DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>) : (u64, u64) {
        if (0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) {
            return (0, 0)
        };
        let v0 = 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position);
        if (0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(v0) == 0) {
            return (0, 0)
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::get_position_amounts_v2<T0, T1>(arg1, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(v0))
    }

    public fun deposit_usdc<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: 0x2::coin::Coin<T0>, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg13);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        assert_pinned_cetus<T0, T1>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        let v0 = 0x2::coin::value<T0>(&arg11);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_min_deposit<T0, T1>(&arg0.core, v0);
        let (v1, v2, v3, v4) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg10, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2), v1, v2, v3, v4, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let (_, _) = harvest_fees_internal<T0, T1>(arg0, arg1, arg2);
        let v7 = snapshot_vault<T0, T1>(arg0, arg2, arg10, arg3, arg4, arg5, arg6);
        let v8 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_lp_quote_usd9(&v7);
        let v9 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_lp_base_usd9(&v7);
        let (v10, v11) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_deposit_split<T0, T1>(&arg0.core, v0, v8, v9);
        let v12 = v10;
        let v13 = if (v8 == 0) {
            if (v9 > 0) {
                v10 > 10
            } else {
                false
            }
        } else {
            false
        };
        if (v13) {
            v12 = v10 - 10;
        };
        let v14 = 0x2::coin::into_balance<T0>(arg11);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg10, arg3, arg5, arg7, arg8, 0x2::balance::split<T0>(&mut v14, v12), arg13);
        let v15 = if (v8 > 0) {
            if (v9 > 0) {
                v11 > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v15) {
            let v16 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg1, arg2, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v11, true, arg10);
            let (v17, v18) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v16);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut v14, v17), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg10, arg4, arg3, arg6, arg7, arg8, arg9, v18, arg13), v16);
        } else if (v8 == 0 && v9 > 0) {
            let v19 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::usd9_to_raw_down(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::raw_to_usd9(v0, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::quote_decimals<T0, T1>(&arg0.core), v1, v2), (0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::target_ltv_bps<T0, T1>(&arg0.core) as u256), 10000), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::base_decimals<T0, T1>(&arg0.core), v3, v4);
            if (v19 > 0) {
                let v20 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg1, arg2, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v19, false, arg10);
                let (v21, v22) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v20);
                let v23 = if (v21 > 0) {
                    0x2::balance::split<T0>(&mut v14, v21)
                } else {
                    0x2::balance::zero<T0>()
                };
                0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg1, arg2, v23, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg10, arg4, arg3, arg6, arg7, arg8, arg9, v22, arg13), v20);
            };
        };
        if (0x2::balance::value<T0>(&v14) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg10, arg3, arg5, arg7, arg8, v14, arg13);
        } else {
            0x2::balance::destroy_zero<T0>(v14);
        };
        let v24 = snapshot_vault<T0, T1>(arg0, arg2, arg10, arg3, arg4, arg5, arg6);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_health_factor_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v24));
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_tvl_cap<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v24), v1, v2);
        let v25 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mint_shares_from_nav_delta<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v7), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v24), arg12, arg13);
        let v26 = DnDepositEvent{
            vault_id          : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            depositor         : 0x2::tx_context::sender(arg13),
            deposit_quote_raw : v0,
            shares_minted     : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::share_amount<T0, T1>(&v25),
            nav_before_usd9   : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v7),
            nav_after_usd9    : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v24),
            health_factor_ray : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v24),
        };
        0x2::event::emit<DnDepositEvent>(v26);
        v25
    }

    public fun donate_yield_quote<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: 0x2::coin::Coin<T0>, arg2: &0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::donate_yield_quote_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun emergency_deleverage<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &0x2::clock::Clock, arg10: u64, arg11: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg11);
        assert_pinned_cetus<T0, T1>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        assert!(arg10 >= 2500 && arg10 <= 10000, 205);
        let (v0, v1, v2, v3) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg9, arg4);
        let v4 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::emergency_max_spot_oracle_diff_bps<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2), v0, v1, v2, v3, false, v4);
        let v5 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, false, true, v4 + 50, 4295048017, 79226673515401279992447579054);
        let (_, _) = harvest_fees_internal<T0, T1>(arg0, arg1, arg2);
        let v8 = snapshot_vault_saturating<T0, T1>(arg0, arg2, arg9, arg3, arg4, arg5, arg6);
        let v9 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v8);
        let v10 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v8);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v8);
        let v12 = v11;
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_emergency_eligible<T0, T1>(&arg0.core, v9);
        let v13 = (((0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) as u256) * (arg10 as u256) / 10000) as u128);
        let (v14, v15) = if (v13 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg1, arg2, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v13, arg9)
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::zero<T1>())
        };
        let v16 = v15;
        let v17 = v14;
        0x2::balance::join<T0>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core));
        0x2::balance::join<T1>(&mut v16, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_base<T0, T1>(&mut arg0.core));
        if (0x2::balance::value<T1>(&v16) > 0 && v11 > 0) {
            let v18 = if (0x2::balance::value<T1>(&v16) > v11) {
                v11
            } else {
                0x2::balance::value<T1>(&v16)
            };
            let v19 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg9, arg4, arg3, arg6, arg7, arg8, 0x2::balance::split<T1>(&mut v16, v18), arg11);
            let v20 = v18 - 0x2::balance::value<T1>(&v19);
            let v21 = if (v11 > v20) {
                v11 - v20
            } else {
                0
            };
            v12 = v21;
            0x2::balance::join<T1>(&mut v16, v19);
        };
        if (v12 > 0 && 0x2::balance::value<T0>(&v17) > 0) {
            let (v22, v23) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_quote_price(&v8);
            let (v24, v25) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_base_price(&v8);
            let (v26, v27) = swap_quote_for_base_bounded<T0, T1>(arg1, arg2, v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::usd9_to_raw_up(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_up(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::raw_to_usd9(v12, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::base_decimals<T0, T1>(&arg0.core), v24, v25), 10200, 10000), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::quote_decimals<T0, T1>(&arg0.core), v22, v23), v5, arg9);
            let v28 = v26;
            v17 = v27;
            if (0x2::balance::value<T1>(&v28) > 0) {
                0x2::balance::join<T1>(&mut v16, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg9, arg4, arg3, arg6, arg7, arg8, v28, arg11));
            } else {
                0x2::balance::destroy_zero<T1>(v28);
            };
        };
        if (0x2::balance::value<T0>(&v17) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg9, arg3, arg5, arg7, arg8, v17, arg11);
        } else {
            0x2::balance::destroy_zero<T0>(v17);
        };
        if (0x2::balance::value<T1>(&v16) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v16);
        } else {
            0x2::balance::destroy_zero<T1>(v16);
        };
        let v29 = snapshot_vault_saturating<T0, T1>(arg0, arg2, arg9, arg3, arg4, arg5, arg6);
        let v30 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v29);
        let v31 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v29);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_emergency_result(v9, v30, v10, v31, 300);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_emergency_completion<T0, T1>(&arg0.core, arg10, 10000, v30);
        let v32 = DnEmergencyDeleverageEvent{
            vault_id        : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            caller          : 0x2::tx_context::sender(arg11),
            deleverage_bps  : arg10,
            hf_before_ray   : v9,
            hf_after_ray    : v30,
            nav_before_usd9 : v10,
            nav_after_usd9  : v31,
        };
        0x2::event::emit<DnEmergencyDeleverageEvent>(v32);
    }

    public fun harvest_and_supply_fees<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg10);
        assert_pinned_cetus<T0, T1>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        let (v0, v1) = harvest_fees_internal<T0, T1>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_permissionless_harvest_non_dust(v0, v1);
        let v2 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core);
        if (0x2::balance::value<T0>(&v2) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg9, arg3, arg5, arg7, arg8, v2, arg10);
        } else {
            0x2::balance::destroy_zero<T0>(v2);
        };
    }

    fun harvest_fees_internal<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>) : (u64, u64) {
        if (0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) {
            return (0, 0)
        };
        let (v0, v1) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg1, arg2, 0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), true);
        let (v2, v3, v4, v5) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::absorb_harvested_fees<T0, T1>(&mut arg0.core, v0, v1);
        if (v2 > 0 || v3 > 0) {
            arg0.total_fees_harvested_quote = arg0.total_fees_harvested_quote + v2;
            arg0.total_fees_harvested_base = arg0.total_fees_harvested_base + v3;
            let v6 = DnFeeHarvestedEvent{
                vault_id       : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
                gross_quote    : v2,
                gross_base     : v3,
                perf_fee_quote : v4,
                perf_fee_base  : v5,
            };
            0x2::event::emit<DnFeeHarvestedEvent>(v6);
        };
        (v2, v3)
    }

    public fun has_position<T0, T1>(arg0: &DnCetusVault<T0, T1>) : bool {
        0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)
    }

    public fun is_access_restricted<T0, T1>(arg0: &DnCetusVault<T0, T1>) : bool {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::is_access_restricted(&arg0.id)
    }

    public fun is_address_allowed<T0, T1>(arg0: &DnCetusVault<T0, T1>, arg1: address) : bool {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::is_address_allowed(&arg0.id, arg1)
    }

    public fun is_address_allowlisted<T0, T1>(arg0: &DnCetusVault<T0, T1>, arg1: address) : bool {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::is_address_allowlisted(&arg0.id, arg1)
    }

    public fun migrate_version<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::migrate_version_internal<T0, T1>(&mut arg0.core, arg1);
    }

    public fun min_operator_cooldown_ms<T0, T1>(arg0: &DnCetusVault<T0, T1>) : u64 {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::min_operator_cooldown_ms(&arg0.id)
    }

    public fun navi_account_owner<T0, T1>(arg0: &DnCetusVault<T0, T1>) : address {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_account_owner<T0, T1>(&arg0.core)
    }

    public fun open_initial_position<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: &0x2::clock::Clock, arg12: u32, arg13: u32, arg14: 0x2::coin::Coin<T0>, arg15: u64, arg16: &mut 0x2::tx_context::TxContext) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_cetus<T0, T1>(arg0, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 201);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg3);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_lt(arg12, arg13), 203);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg12, v0) && 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg13, v0), 203);
        let v1 = 0x2::coin::value<T0>(&arg14);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_min_deposit<T0, T1>(&arg0.core, v1);
        let (v2, v3, v4, v5) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg11, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), v2, v3, v4, v5, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let v6 = snapshot_vault<T0, T1>(arg0, arg3, arg11, arg4, arg5, arg6, arg7);
        let (v7, v8) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_centered_deposit_split<T0, T1>(&arg0.core, v1);
        let v9 = 0x2::coin::into_balance<T0>(arg14);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, 0x2::balance::split<T0>(&mut v9, v7), arg16);
        let v10 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg2, arg3, arg12, arg13, arg16);
        if (v8 > 0) {
            let v11 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg2, arg3, &mut v10, v8, true, arg11);
            let (v12, v13) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v11);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg2, arg3, 0x2::balance::split<T0>(&mut v9, v12), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, arg10, v13, arg16), v11);
        };
        if (0x2::balance::value<T0>(&v9) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v9, arg16);
        } else {
            0x2::balance::destroy_zero<T0>(v9);
        };
        0x1::option::fill<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position, v10);
        arg0.lower_tick = arg12;
        arg0.upper_tick = arg13;
        let v14 = snapshot_vault<T0, T1>(arg0, arg3, arg11, arg4, arg5, arg6, arg7);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_health_factor_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v14));
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_tvl_cap<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v14), v2, v3);
        let v15 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mint_shares_from_nav_delta<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v6), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v14), arg15, arg16);
        let v16 = DnDepositEvent{
            vault_id          : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            depositor         : 0x2::tx_context::sender(arg16),
            deposit_quote_raw : v1,
            shares_minted     : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::share_amount<T0, T1>(&v15),
            nav_before_usd9   : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v6),
            nav_after_usd9    : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v14),
            health_factor_ray : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v14),
        };
        0x2::event::emit<DnDepositEvent>(v16);
        v15
    }

    public fun position_id<T0, T1>(arg0: &DnCetusVault<T0, T1>) : 0x2::object::ID {
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position))
    }

    public fun position_liquidity<T0, T1>(arg0: &DnCetusVault<T0, T1>) : u128 {
        if (0x1::option::is_none<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) {
            return 0
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position))
    }

    public fun rebalance_count<T0, T1>(arg0: &DnCetusVault<T0, T1>) : u64 {
        arg0.rebalance_count
    }

    public fun rebalance_range<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: &0x2::clock::Clock, arg12: u32, arg13: u32, arg14: u64, arg15: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_cetus<T0, T1>(arg0, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        assert!(arg14 > 0, 206);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_and_touch_operator_cooldown(&mut arg0.id, arg11);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::tick_spacing<T0, T1>(arg3);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_lt(arg12, arg13), 203);
        assert!(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg12, v0) && 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::tick_aligned(arg13, v0), 203);
        let (v1, v2, v3, v4) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg11, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), v1, v2, v3, v4, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let v5 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::operator_swap_limit_bps<T0, T1>(&arg0.core);
        let v6 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v1, v2, v3, v4, false, true, v5, 4295048017, 79226673515401279992447579054);
        let v7 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v1, v2, v3, v4, false, false, v5, 4295048017, 79226673515401279992447579054);
        let (_, _) = harvest_fees_internal<T0, T1>(arg0, arg2, arg3);
        let v10 = snapshot_vault<T0, T1>(arg0, arg3, arg11, arg4, arg5, arg6, arg7);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v10);
        let v12 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v10);
        let v13 = 0x1::option::extract<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position);
        let v14 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(&v13);
        let (v15, v16) = if (v14 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg2, arg3, &mut v13, v14, arg11)
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::zero<T1>())
        };
        let v17 = v16;
        let v18 = v15;
        let (v19, v20) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::collect_fee<T0, T1>(arg2, arg3, &v13, false);
        0x2::balance::join<T0>(&mut v18, v19);
        0x2::balance::join<T1>(&mut v17, v20);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::close_position<T0, T1>(arg2, arg3, v13);
        0x2::balance::join<T0>(&mut v18, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core));
        0x2::balance::join<T1>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_base<T0, T1>(&mut arg0.core));
        let v21 = 0x2::balance::value<T1>(&v17);
        if (v21 > v12) {
            let v22 = swap_exact_base_to_quote<T0, T1>(arg2, arg3, 0x2::balance::split<T1>(&mut v17, v21 - v12), v7, arg11);
            0x2::balance::join<T0>(&mut v18, v22);
        } else if (v12 > v21) {
            let (v23, v24, v25) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg2, arg3, true, false, v12 - v21, v6, arg11);
            let v26 = v25;
            0x2::balance::destroy_zero<T0>(v23);
            let v27 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v26);
            0x2::balance::join<T1>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, v24, arg15));
            if (0x2::balance::value<T0>(&v18) < v27) {
                0x2::balance::join<T0>(&mut v18, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg11, arg5, arg4, arg6, arg8, arg9, arg10, v27 - 0x2::balance::value<T0>(&v18), arg15));
            };
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg2, arg3, 0x2::balance::split<T0>(&mut v18, v27), 0x2::balance::zero<T1>(), v26);
        };
        let v28 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::open_position<T0, T1>(arg2, arg3, arg12, arg13, arg15);
        let v29 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_fix_coin<T0, T1>(arg2, arg3, &mut v28, arg14, true, arg11);
        let (v30, v31) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::add_liquidity_pay_amount<T0, T1>(&v29);
        if (0x2::balance::value<T0>(&v18) > v30) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, 0x2::balance::split<T0>(&mut v18, 0x2::balance::value<T0>(&v18) - v30), arg15);
        };
        if (0x2::balance::value<T1>(&v17) > v31) {
            let v32 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, 0x2::balance::split<T1>(&mut v17, 0x2::balance::value<T1>(&v17) - v31), arg15);
            if (0x2::balance::value<T1>(&v32) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v32);
            } else {
                0x2::balance::destroy_zero<T1>(v32);
            };
        };
        if (0x2::balance::value<T1>(&v17) < v31) {
            0x2::balance::join<T1>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, arg10, v31 - 0x2::balance::value<T1>(&v17), arg15));
        };
        if (0x2::balance::value<T0>(&v18) < v30) {
            0x2::balance::join<T0>(&mut v18, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg11, arg5, arg4, arg6, arg8, arg9, arg10, v30 - 0x2::balance::value<T0>(&v18), arg15));
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_add_liquidity<T0, T1>(arg2, arg3, 0x2::balance::split<T0>(&mut v18, v30), 0x2::balance::split<T1>(&mut v17, v31), v29);
        if (0x2::balance::value<T0>(&v18) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v18, arg15);
        } else {
            0x2::balance::destroy_zero<T0>(v18);
        };
        if (0x2::balance::value<T1>(&v17) > 0) {
            0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v17);
        } else {
            0x2::balance::destroy_zero<T1>(v17);
        };
        0x1::option::fill<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position, v28);
        arg0.lower_tick = arg12;
        arg0.upper_tick = arg13;
        arg0.rebalance_count = arg0.rebalance_count + 1;
        let v33 = snapshot_vault<T0, T1>(arg0, arg3, arg11, arg4, arg5, arg6, arg7);
        let v34 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v33);
        let v35 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v33);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_health_factor_ok<T0, T1>(&arg0.core, v35);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator_nav_preserved<T0, T1>(&arg0.core, v11, v34);
        let v36 = DnRebalanceEvent{
            vault_id                : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            operator                : 0x2::tx_context::sender(arg15),
            old_lower_tick          : arg0.lower_tick,
            old_upper_tick          : arg0.upper_tick,
            new_lower_tick          : arg12,
            new_upper_tick          : arg13,
            nav_before_usd9         : v11,
            nav_after_usd9          : v34,
            health_factor_after_ray : v35,
        };
        0x2::event::emit<DnRebalanceEvent>(v36);
    }

    public fun rehedge_count<T0, T1>(arg0: &DnCetusVault<T0, T1>) : u64 {
        arg0.rehedge_count
    }

    public fun rehedge_delta<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnOperatorCap, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg5: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg9: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg10: &mut 0x3::sui_system::SuiSystemState, arg11: &0x2::clock::Clock, arg12: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_not_paused<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator<T0, T1>(&arg0.core, arg1);
        assert_pinned_cetus<T0, T1>(arg0, arg2, arg3);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg4, arg5, arg6, arg7);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_and_touch_operator_cooldown(&mut arg0.id, arg11);
        let (v0, v1, v2, v3) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg11, arg5);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg3), v0, v1, v2, v3, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let v4 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::operator_swap_limit_bps<T0, T1>(&arg0.core);
        let v5 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, false, true, v4, 4295048017, 79226673515401279992447579054);
        let v6 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, false, false, v4, 4295048017, 79226673515401279992447579054);
        let (_, _) = harvest_fees_internal<T0, T1>(arg0, arg2, arg3);
        let v9 = snapshot_vault<T0, T1>(arg0, arg3, arg11, arg4, arg5, arg6, arg7);
        let v10 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v9);
        let v11 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v9);
        let v12 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_quote<T0, T1>(&mut arg0.core);
        let v13 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_all_idle_base<T0, T1>(&mut arg0.core);
        let (_, v15) = current_position_amounts<T0, T1>(arg0, arg3);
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
                let v21 = swap_exact_base_to_quote<T0, T1>(arg2, arg3, 0x2::balance::split<T1>(&mut v13, v20), v6, arg11);
                0x2::balance::join<T0>(&mut v12, v21);
            };
            if (0x2::balance::value<T0>(&v12) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v12, arg12);
            } else {
                0x2::balance::destroy_zero<T0>(v12);
            };
            let v22 = v19 - v20;
            if (v22 > 0) {
                let (v23, v24, v25) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg2, arg3, false, true, v22, v6, arg11);
                let v26 = v25;
                0x2::balance::destroy_zero<T1>(v24);
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v23, arg12);
                0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg2, arg3, 0x2::balance::zero<T0>(), 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_borrow_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, arg10, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v26), arg12), v26);
            };
            if (0x2::balance::value<T1>(&v13) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v13);
            } else {
                0x2::balance::destroy_zero<T1>(v13);
            };
        } else if (v18 > v17) {
            let v27 = ((v18 - v17) as u64);
            let (v28, v29, v30) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg2, arg3, true, false, v27, v5, arg11);
            let v31 = v30;
            0x2::balance::destroy_zero<T0>(v28);
            let v32 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v31);
            0x2::balance::join<T1>(&mut v13, v29);
            assert!(0x2::balance::value<T1>(&v13) == v27 + v16, 204);
            let v33 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg11, arg5, arg4, arg7, arg8, arg9, v13, arg12);
            if (0x2::balance::value<T1>(&v33) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v33);
            } else {
                0x2::balance::destroy_zero<T1>(v33);
            };
            let v34 = 0x2::balance::value<T0>(&v12);
            if (v34 < v32) {
                0x2::balance::join<T0>(&mut v12, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg11, arg5, arg4, arg6, arg8, arg9, arg10, v32 - v34, arg12));
            };
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg2, arg3, 0x2::balance::split<T0>(&mut v12, v32), 0x2::balance::zero<T1>(), v31);
            if (0x2::balance::value<T0>(&v12) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v12, arg12);
            } else {
                0x2::balance::destroy_zero<T0>(v12);
            };
        } else {
            if (0x2::balance::value<T0>(&v12) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_deposit_quote<T0, T1>(&arg0.core, arg11, arg4, arg6, arg8, arg9, v12, arg12);
            } else {
                0x2::balance::destroy_zero<T0>(v12);
            };
            if (0x2::balance::value<T1>(&v13) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v13);
            } else {
                0x2::balance::destroy_zero<T1>(v13);
            };
        };
        let v35 = snapshot_vault<T0, T1>(arg0, arg3, arg11, arg4, arg5, arg6, arg7);
        let v36 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_nav_usd9(&v35);
        let v37 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v35);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_operator_nav_preserved<T0, T1>(&arg0.core, v10, v36);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_withdraw_hf_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v9), v37);
        arg0.rehedge_count = arg0.rehedge_count + 1;
        let v38 = DnRehedgeEvent{
            vault_id                : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            operator                : 0x2::tx_context::sender(arg12),
            nav_before_usd9         : v10,
            nav_after_usd9          : v36,
            debt_before_raw         : v11,
            debt_after_raw          : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v35),
            health_factor_after_ray : v37,
        };
        0x2::event::emit<DnRehedgeEvent>(v38);
    }

    public fun remove_allowed_address<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::remove_allowed_address_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    public fun rotate_operator<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address, arg3: &mut 0x2::tx_context::TxContext) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::rotate_operator_internal<T0, T1>(&mut arg0.core, arg1, arg2, arg3);
    }

    public fun set_access_restricted<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: bool) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_access_restricted_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    public fun set_fee_treasury<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: address) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_fee_treasury_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_max_tvl_quote<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_max_tvl_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_operator_cooldown<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_operator_cooldown_internal<T0, T1>(&mut arg0.id, &arg0.core, arg1, arg2);
    }

    public fun set_paused<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: bool) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_paused_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_performance_fee<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_performance_fee_internal<T0, T1>(&mut arg0.core, arg1, arg2);
    }

    public fun set_risk_params<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnAdminCap, arg2: u64, arg3: u256, arg4: u256, arg5: u64, arg6: u64) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::set_risk_params_internal<T0, T1>(&mut arg0.core, arg1, arg2, arg3, arg4, arg5, arg6);
    }

    fun snapshot_vault<T0, T1>(arg0: &DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::NavSnapshot {
        let (v0, v1) = current_position_amounts<T0, T1>(arg0, arg1);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_nav_snapshot<T0, T1>(&arg0.core, arg2, arg3, arg4, arg5, arg6, v0, v1)
    }

    fun snapshot_vault_saturating<T0, T1>(arg0: &DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>) : 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::NavSnapshot {
        let (v0, v1) = current_position_amounts<T0, T1>(arg0, arg1);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_nav_snapshot_saturating<T0, T1>(&arg0.core, arg2, arg3, arg4, arg5, arg6, v0, v1)
    }

    fun swap_exact_base_to_quote<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T1>, arg3: u128, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T1>(&arg2);
        if (v0 == 0) {
            0x2::balance::destroy_zero<T1>(arg2);
            return 0x2::balance::zero<T0>()
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, false, true, v0, arg3, arg4);
        let v4 = v3;
        0x2::balance::destroy_zero<T1>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)), v4);
        0x2::balance::destroy_zero<T1>(arg2);
        v1
    }

    fun swap_quote_for_base_bounded<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: u64, arg4: u128, arg5: &0x2::clock::Clock) : (0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg2);
        let v1 = if (v0 > arg3) {
            arg3
        } else {
            v0
        };
        if (v1 == 0) {
            return (0x2::balance::zero<T1>(), arg2)
        };
        let (v2, v3, v4) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg0, arg1, true, true, v1, arg4, arg5);
        let v5 = v4;
        0x2::balance::destroy_zero<T0>(v2);
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg0, arg1, 0x2::balance::split<T0>(&mut arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v5)), 0x2::balance::zero<T1>(), v5);
        (v3, arg2)
    }

    public fun tick_range<T0, T1>(arg0: &DnCetusVault<T0, T1>) : (u32, u32) {
        (arg0.lower_tick, arg0.upper_tick)
    }

    public fun total_fees_harvested<T0, T1>(arg0: &DnCetusVault<T0, T1>) : (u64, u64) {
        (arg0.total_fees_harvested_quote, arg0.total_fees_harvested_base)
    }

    public fun total_shares<T0, T1>(arg0: &DnCetusVault<T0, T1>) : u64 {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::total_shares<T0, T1>(&arg0.core)
    }

    public fun withdraw_in_kind<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1>, arg12: 0x2::coin::Coin<T1>, arg13: &mut 0x2::tx_context::TxContext) : (0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg13);
        assert_pinned_cetus<T0, T1>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        let (_, _) = harvest_fees_internal<T0, T1>(arg0, arg1, arg2);
        let v2 = snapshot_vault_saturating<T0, T1>(arg0, arg2, arg10, arg3, arg4, arg5, arg6);
        let (v3, v4) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::burn_share<T0, T1>(&mut arg0.core, arg11);
        let v5 = (v3 as u256);
        let v6 = (v4 as u256);
        let v7 = (((0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) as u256) * v5 / v6) as u128);
        let v8 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_up((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v2) as u256), v5, v6));
        let v9 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_coll_quote_raw(&v2) as u256), v5, v6));
        let (v10, v11) = if (v7 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg1, arg2, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v7, arg10)
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::zero<T1>())
        };
        let v12 = v11;
        let v13 = v10;
        0x2::balance::join<T0>(&mut v13, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_quote<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_quote_value<T0, T1>(&arg0.core) as u256), v5, v6))));
        0x2::balance::join<T1>(&mut v12, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_base<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_base_value<T0, T1>(&arg0.core) as u256), v5, v6))));
        0x2::balance::join<T1>(&mut v12, 0x2::coin::into_balance<T1>(arg12));
        assert!(0x2::balance::value<T1>(&v12) >= v8, 208);
        if (v8 > 0) {
            0x2::balance::join<T1>(&mut v12, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg10, arg4, arg3, arg6, arg7, arg8, 0x2::balance::split<T1>(&mut v12, v8), arg13));
        };
        0x2::balance::join<T0>(&mut v13, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg10, arg4, arg3, arg5, arg7, arg8, arg9, v9, arg13));
        let v14 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_health_factor<T0, T1>(&arg0.core, arg10, arg3, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_withdraw_hf_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v2), v14);
        let v15 = DnWithdrawInKindEvent{
            vault_id                : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            withdrawer              : 0x2::tx_context::sender(arg13),
            shares_burned           : v3,
            quote_returned_raw      : 0x2::balance::value<T0>(&v13),
            base_returned_raw       : 0x2::balance::value<T1>(&v12),
            debt_repaid_raw         : v8,
            coll_withdrawn_raw      : v9,
            health_factor_after_ray : v14,
        };
        0x2::event::emit<DnWithdrawInKindEvent>(v15);
        (0x2::coin::from_balance<T0>(v13, arg13), 0x2::coin::from_balance<T1>(v12, arg13))
    }

    public fun withdraw_usdc<T0, T1>(arg0: &mut DnCetusVault<T0, T1>, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::storage::Storage, arg4: &0xca441b44943c16be0e6e23c5a955bb971537ea3289ae8016fbf33fffe1fd210f::oracle::PriceOracle, arg5: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T0>, arg6: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::pool::Pool<T1>, arg7: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v2::Incentive, arg8: &mut 0xd899cf7d2b5db716bd2cf55599fb0d5ee38a3061e7b6bb6eebf73fa5bc4c81ca::incentive_v3::Incentive, arg9: &mut 0x3::sui_system::SuiSystemState, arg10: &0x2::clock::Clock, arg11: 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::DnVaultShare<T0, T1>, arg12: u64, arg13: &mut 0x2::tx_context::TxContext) : 0x2::coin::Coin<T0> {
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_version<T0, T1>(&arg0.core);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_sender_allowed(&arg0.id, arg13);
        assert_pinned_cetus<T0, T1>(arg0, arg1, arg2);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_pinned_navi<T0, T1>(&arg0.core, arg3, arg4, arg5, arg6);
        assert!(0x1::option::is_some<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position), 202);
        let (v0, v1, v2, v3) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::read_verified_prices<T0, T1>(&arg0.core, arg10, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_spot_oracle_within_bounds<T0, T1>(&arg0.core, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2), v0, v1, v2, v3, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core));
        let (_, _) = harvest_fees_internal<T0, T1>(arg0, arg1, arg2);
        let v6 = snapshot_vault<T0, T1>(arg0, arg2, arg10, arg3, arg4, arg5, arg6);
        let (v7, v8) = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::burn_share<T0, T1>(&mut arg0.core, arg11);
        let v9 = (v7 as u256);
        let v10 = (v8 as u256);
        let v11 = (((0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::liquidity(0x1::option::borrow<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&arg0.position)) as u256) * v9 / v10) as u128);
        let v12 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_up((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_debt_base_raw(&v6) as u256), v9, v10));
        let v13 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_navi_coll_quote_raw(&v6) as u256), v9, v10));
        let (v14, v15) = if (v11 > 0) {
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::remove_liquidity<T0, T1>(arg1, arg2, 0x1::option::borrow_mut<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::position::Position>(&mut arg0.position), v11, arg10)
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::zero<T1>())
        };
        let v16 = v15;
        let v17 = v14;
        0x2::balance::join<T0>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_quote<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_quote_value<T0, T1>(&arg0.core) as u256), v9, v10))));
        0x2::balance::join<T1>(&mut v16, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::take_idle_base<T0, T1>(&mut arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::to_u64_checked(0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::mul_div_down((0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::idle_base_value<T0, T1>(&arg0.core) as u256), v9, v10))));
        let v18 = 0x2::balance::value<T1>(&v16);
        if (v18 < v12) {
            let (v19, v20, v21) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, true, false, v12 - v18, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, false, true, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core) + 100, 4295048017, 79226673515401279992447579054), arg10);
            let v22 = v21;
            0x2::balance::destroy_zero<T0>(v19);
            let v23 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v22);
            0x2::balance::join<T1>(&mut v16, v20);
            let v24 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg10, arg4, arg3, arg6, arg7, arg8, v16, arg13);
            if (0x2::balance::value<T1>(&v24) > 0) {
                0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v24);
            } else {
                0x2::balance::destroy_zero<T1>(v24);
            };
            0x2::balance::join<T0>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg10, arg4, arg3, arg5, arg7, arg8, arg9, v13, arg13));
            assert!(0x2::balance::value<T0>(&v17) >= v23, 207);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::split<T0>(&mut v17, v23), 0x2::balance::zero<T1>(), v22);
        } else {
            if (v12 > 0) {
                0x2::balance::join<T1>(&mut v16, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_repay_base<T0, T1>(&arg0.core, arg10, arg4, arg3, arg6, arg7, arg8, 0x2::balance::split<T1>(&mut v16, v12), arg13));
            };
            0x2::balance::join<T0>(&mut v17, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_withdraw_quote<T0, T1>(&arg0.core, arg10, arg4, arg3, arg5, arg7, arg8, arg9, v13, arg13));
            let v25 = 0x2::balance::value<T1>(&v16);
            if (v25 > 0) {
                let (v26, v27, v28) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, false, true, v25, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::compute_oracle_sqrt_price_limit<T0, T1>(&arg0.core, v0, v1, v2, v3, false, false, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::max_oracle_spot_diff_bps<T0, T1>(&arg0.core) + 100, 4295048017, 79226673515401279992447579054), arg10);
                let v29 = v28;
                0x2::balance::destroy_zero<T1>(v27);
                0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, 0x2::balance::zero<T0>(), 0x2::balance::split<T1>(&mut v16, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v29)), v29);
                0x2::balance::join<T0>(&mut v17, v26);
                if (0x2::balance::value<T1>(&v16) > 0) {
                    0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::join_idle_base<T0, T1>(&mut arg0.core, v16);
                } else {
                    0x2::balance::destroy_zero<T1>(v16);
                };
            } else {
                0x2::balance::destroy_zero<T1>(v16);
            };
        };
        let v30 = 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::navi_health_factor<T0, T1>(&arg0.core, arg10, arg3, arg4);
        0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::assert_withdraw_hf_ok<T0, T1>(&arg0.core, 0xa7c9f7f6dc248fabaf34b592c438c7573ca98775a2b5f3441b81d3322d26abe7::dn_core::snap_health_factor_ray(&v6), v30);
        let v31 = 0x2::balance::value<T0>(&v17);
        assert!(v31 >= arg12, 204);
        let v32 = DnWithdrawEvent{
            vault_id                : 0x2::object::id<DnCetusVault<T0, T1>>(arg0),
            withdrawer              : 0x2::tx_context::sender(arg13),
            shares_burned           : v7,
            usdc_returned_raw       : v31,
            debt_repaid_raw         : v12,
            coll_withdrawn_raw      : v13,
            health_factor_after_ray : v30,
        };
        0x2::event::emit<DnWithdrawEvent>(v32);
        0x2::coin::from_balance<T0>(v17, arg13)
    }

    // decompiled from Move bytecode v7
}

