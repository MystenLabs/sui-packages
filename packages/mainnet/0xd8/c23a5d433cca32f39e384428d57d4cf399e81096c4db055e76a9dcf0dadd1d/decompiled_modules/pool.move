module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool {
    struct POOL has drop {
        dummy_field: bool,
    }

    struct Pool<phantom T0, phantom T1> has store, key {
        id: 0x2::object::UID,
        coin_a: 0x2::balance::Balance<T0>,
        coin_b: 0x2::balance::Balance<T1>,
        tick_spacing: u32,
        fee_rate: u64,
        liquidity: u128,
        current_sqrt_price: u128,
        current_tick_index: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        fee_growth_global_a: u128,
        fee_growth_global_b: u128,
        fee_protocol_coin_a: u64,
        fee_protocol_coin_b: u64,
        tick_manager: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::TickManager,
        rewarder_manager: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderManager,
        position_manager: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::PositionManager,
        is_pause: bool,
        index: u64,
        url: 0x1::string::String,
    }

    struct SwapResult has copy, drop {
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        protocol_fee_amount: u64,
        ref_fee_amount: u64,
        steps: u64,
    }

    struct CalculatedSwapResult has copy, drop, store {
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        fee_rate: u64,
        ref_fee_amount: u64,
        protocol_fee_amount: u64,
        after_sqrt_price: u128,
        is_exceed: bool,
        step_results: vector<SwapStepResult>,
    }

    struct SwapStepResult has copy, drop, store {
        current_sqrt_price: u128,
        target_sqrt_price: u128,
        current_liquidity: u128,
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        remainder_amount: u64,
    }

    struct OpenPositionEvent has copy, drop, store {
        pool: 0x2::object::ID,
        tick_lower: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        tick_upper: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        position: 0x2::object::ID,
    }

    struct ClosePositionEvent has copy, drop, store {
        pool: 0x2::object::ID,
        position: 0x2::object::ID,
    }

    struct AddLiquidityEvent has copy, drop, store {
        pool: 0x2::object::ID,
        position: 0x2::object::ID,
        tick_lower: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        tick_upper: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        liquidity: u128,
        after_liquidity: u128,
        amount_a: u64,
        amount_b: u64,
    }

    struct RemoveLiquidityEvent has copy, drop, store {
        pool: 0x2::object::ID,
        position: 0x2::object::ID,
        tick_lower: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        tick_upper: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        liquidity: u128,
        after_liquidity: u128,
        amount_a: u64,
        amount_b: u64,
    }

    struct SwapEvent has copy, drop, store {
        atob: bool,
        pool: 0x2::object::ID,
        partner: 0x2::object::ID,
        amount_in: u64,
        amount_out: u64,
        protocol_fee_amount: u64,
        ref_fee_amount: u64,
        fee_amount: u64,
        vault_a_amount: u64,
        vault_b_amount: u64,
        before_sqrt_price: u128,
        after_sqrt_price: u128,
        steps: u64,
    }

    struct CollectProtocolFeeEvent has copy, drop, store {
        pool: 0x2::object::ID,
        amount_a: u64,
        amount_b: u64,
    }

    struct CollectFeeEvent has copy, drop, store {
        position: 0x2::object::ID,
        pool: 0x2::object::ID,
        amount_a: u64,
        amount_b: u64,
    }

    struct UpdateFeeRateEvent has copy, drop, store {
        pool: 0x2::object::ID,
        old_fee_rate: u64,
        new_fee_rate: u64,
    }

    struct UpdateEmissionEvent has copy, drop, store {
        pool: 0x2::object::ID,
        rewarder_type: 0x1::type_name::TypeName,
        emissions_per_second: u128,
    }

    struct AllocateRewardEvent has copy, drop, store {
        pool: 0x2::object::ID,
        rewarder_type: 0x1::type_name::TypeName,
        amount: u64,
        allocated: bool,
    }

    struct AddRewarderEvent has copy, drop, store {
        pool: 0x2::object::ID,
        rewarder_type: 0x1::type_name::TypeName,
    }

    struct RemoveRewarderEvent has copy, drop {
        pool: 0x2::object::ID,
        rewarder_type: 0x1::type_name::TypeName,
    }

    struct CollectRewardEvent has copy, drop, store {
        position: 0x2::object::ID,
        pool: 0x2::object::ID,
        amount: u64,
        token_type: 0x1::type_name::TypeName,
    }

    struct UpdatePoolUrlEvent has copy, drop, store {
        pool: 0x2::object::ID,
        new_url: 0x1::string::String,
    }

    struct PausePoolEvent has copy, drop, store {
        pool_id: 0x2::object::ID,
    }

    struct UnpausePoolEvent has copy, drop, store {
        pool_id: 0x2::object::ID,
    }

    struct UpdateFeeGrowthGlobalEvent has copy, drop, store {
        pool_id: 0x2::object::ID,
        fee_growth_global_a: u128,
        fee_growth_global_b: u128,
    }

    public fun swap<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: bool, arg5: bool, arg6: u64, arg7: u64, arg8: u128, arg9: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(!arg1.is_pause, 928340672346982340);
        let (v0, v1, v2, v3) = swap_internal<T0, T1>(arg1, arg0, 0x1::option::none<0x2::object::ID>(), 0, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
        0x2::balance::destroy_zero<T0>(v2);
        0x2::balance::destroy_zero<T1>(v3);
        (v0, v1)
    }

    public(friend) fun new<T0, T1>(arg0: u32, arg1: u128, arg2: u64, arg3: 0x1::string::String, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : Pool<T0, T1> {
        Pool<T0, T1>{
            id                  : 0x2::object::new(arg6),
            coin_a              : 0x2::balance::zero<T0>(),
            coin_b              : 0x2::balance::zero<T1>(),
            tick_spacing        : arg0,
            fee_rate            : arg2,
            liquidity           : 0,
            current_sqrt_price  : arg1,
            current_tick_index  : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_tick_at_sqrt_price(arg1),
            fee_growth_global_a : 0,
            fee_growth_global_b : 0,
            fee_protocol_coin_a : 0,
            fee_protocol_coin_b : 0,
            tick_manager        : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::new(arg0, arg6),
            rewarder_manager    : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::new(),
            position_manager    : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::new(arg0, arg6),
            is_pause            : false,
            index               : arg4,
            url                 : arg3,
        }
    }

    public fun add_liquidity<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: u128, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(arg5 != 0, 932860927360234786);
        validate_pool_position<T0, T1>(arg1, arg2);
        add_liquidity_internal<T0, T1>(arg1, arg2, arg3, arg4, false, arg5, 0, false, arg6, arg7, 0, 0x2::clock::timestamp_ms(arg8) / 1000)
    }

    public fun add_liquidity_fix_coin<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: u64, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(arg5 > 0, 923603470923486023);
        add_liquidity_internal<T0, T1>(arg1, arg2, arg3, arg4, true, 0, arg5, arg6, arg7, arg8, arg9, 0x2::clock::timestamp_ms(arg10) / 1000)
    }

    fun add_liquidity_internal<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg2: 0x2::balance::Balance<T0>, arg3: 0x2::balance::Balance<T1>, arg4: bool, arg5: u128, arg6: u64, arg7: bool, arg8: u64, arg9: u64, arg10: u128, arg11: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        assert!(!arg0.is_pause, 928340672346982340);
        validate_pool_position<T0, T1>(arg0, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg0.rewarder_manager, 0x2::object::uid_to_inner(&arg0.id), arg0.liquidity, arg11);
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(arg1);
        let (v2, v3, v4) = if (arg4) {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::get_liquidity_by_amount(v0, v1, arg0.current_tick_index, arg0.current_sqrt_price, arg6, arg7)
        } else {
            let (v5, v6) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::get_amount_by_liquidity(v0, v1, arg0.current_tick_index, arg0.current_sqrt_price, arg5, true);
            (arg5, v5, v6)
        };
        assert!(v2 > 0, 922337820442781287);
        assert!(v3 <= arg8 && v4 <= arg9, 922337820442781292);
        assert!(v2 >= arg10, 922337820442781297);
        assert!(0x2::balance::value<T0>(&arg2) >= v3 && 0x2::balance::value<T1>(&arg3) >= v4, 922337820442781291);
        let (v7, v8, v9) = get_all_growths_in_tick_range<T0, T1>(arg0, v0, v1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::increase_liquidity(&mut arg0.tick_manager, arg0.current_tick_index, v0, v1, v2, arg0.fee_growth_global_a, arg0.fee_growth_global_b, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewards_growth_global(&arg0.rewarder_manager));
        if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::gte(arg0.current_tick_index, v0) && 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg0.current_tick_index, v1)) {
            assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::add_check(arg0.liquidity, v2), 934264306820934862);
            arg0.liquidity = arg0.liquidity + v2;
        };
        let v10 = AddLiquidityEvent{
            pool            : 0x2::object::id<Pool<T0, T1>>(arg0),
            position        : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(arg1),
            tick_lower      : v0,
            tick_upper      : v1,
            liquidity       : v2,
            after_liquidity : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::increase_liquidity(&mut arg0.position_manager, arg1, v2, v7, v8, v9),
            amount_a        : v3,
            amount_b        : v4,
        };
        0x2::event::emit<AddLiquidityEvent>(v10);
        0x2::balance::join<T0>(&mut arg0.coin_a, 0x2::balance::split<T0>(&mut arg2, v3));
        0x2::balance::join<T1>(&mut arg0.coin_b, 0x2::balance::split<T1>(&mut arg3, v4));
        (arg2, arg3)
    }

    public fun allocate_reward<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0, 923603470923486023);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_rewarder_manager_role(arg0, 0x2::tx_context::sender(arg5));
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg1.rewarder_manager, 0x2::object::uid_to_inner(&arg1.id), arg1.liquidity, 0x2::clock::timestamp_ms(arg4) / 1000);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::allocate_reward<T2>(arg2, &mut arg1.rewarder_manager, arg3);
        let v0 = AllocateRewardEvent{
            pool          : 0x2::object::id<Pool<T0, T1>>(arg1),
            rewarder_type : 0x1::type_name::with_defining_ids<T2>(),
            amount        : arg3,
            allocated     : true,
        };
        0x2::event::emit<AllocateRewardEvent>(v0);
    }

    public fun balances<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        (0x2::balance::value<T0>(&arg0.coin_a), 0x2::balance::value<T1>(&arg0.coin_b))
    }

    public fun borrow_position_info<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::PositionInfo {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg0.position_manager, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::borrow_position_info(&arg0.position_manager, arg1)
    }

    public fun borrow_tick<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::Tick {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::borrow_tick(&arg0.tick_manager, arg1)
    }

    public fun calculate_and_update_fee<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: 0x2::object::ID) : (u64, u64) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg1.position_manager, arg2);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::borrow_position_info(&arg1.position_manager, arg2);
        if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_liquidity(v0) != 0) {
            let (v3, v4) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_tick_range(v0);
            let (v5, v6) = get_fee_in_tick_range<T0, T1>(arg1, v3, v4);
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::update_fee(&mut arg1.position_manager, arg2, v5, v6)
        } else {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_fee_owned(v0)
        }
    }

    public fun calculate_and_update_reward<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) : u64 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewarder_index<T2>(&arg1.rewarder_manager);
        assert!(0x1::option::is_some<u64>(&v0), 983960239692604363);
        let v1 = calculate_and_update_rewards<T0, T1>(arg0, arg1, arg2, arg3);
        let v2 = 0x1::option::extract<u64>(&mut v0);
        if (v2 >= 0x1::vector::length<u64>(&v1)) {
            return 0
        };
        *0x1::vector::borrow<u64>(&v1, v2)
    }

    public fun calculate_and_update_rewards<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: 0x2::object::ID, arg3: &0x2::clock::Clock) : vector<u64> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg1.position_manager, arg2);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg1.rewarder_manager, 0x2::object::uid_to_inner(&arg1.id), arg1.liquidity, 0x2::clock::timestamp_ms(arg3) / 1000);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::borrow_position_info(&arg1.position_manager, arg2);
        if (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_liquidity(v0) != 0) {
            let (v2, v3) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_tick_range(v0);
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::update_rewards(&mut arg1.position_manager, arg2, get_rewards_in_tick_range<T0, T1>(arg1, v2, v3))
        } else {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::rewards_amount_owned(&arg1.position_manager, arg2)
        }
    }

    public fun calculate_swap_result<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64) : CalculatedSwapResult {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        calculate_swap_result_internal<T0, T1>(arg0, arg1, arg2, arg3, arg4, 0)
    }

    fun calculate_swap_result_internal<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: u64) : CalculatedSwapResult {
        let v0 = arg1.current_sqrt_price;
        let v1 = arg1.liquidity;
        let v2 = default_swap_result();
        let v3 = arg4;
        let v4 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::first_score_for_swap(&arg1.tick_manager, arg1.current_tick_index, arg2);
        let v5 = CalculatedSwapResult{
            amount_in           : 0,
            amount_out          : 0,
            fee_amount          : 0,
            fee_rate            : arg1.fee_rate,
            ref_fee_amount      : 0,
            protocol_fee_amount : 0,
            after_sqrt_price    : arg1.current_sqrt_price,
            is_exceed           : false,
            step_results        : 0x1::vector::empty<SwapStepResult>(),
        };
        while (v3 > 0) {
            if (0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::is_none(&v4)) {
                v5.is_exceed = true;
                break
            };
            let (v6, v7) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::borrow_tick_for_swap(&arg1.tick_manager, 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::borrow(&v4), arg2);
            v4 = v7;
            let v8 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::sqrt_price(v6);
            let (v9, v10, v11, v12) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::compute_swap_step(v0, v8, v1, v3, arg1.fee_rate, arg2, arg3);
            if (v9 != 0 || v12 != 0) {
                let v13 = if (arg3) {
                    check_remainer_amount_sub(check_remainer_amount_sub(v3, v9), v12)
                } else {
                    check_remainer_amount_sub(v3, v10)
                };
                v3 = v13;
                let v14 = &mut v2;
                update_swap_result(v14, v9, v10, v12, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u64::mul_div_ceil(v12, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate(arg0), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate_denom()), 0);
            };
            let v15 = SwapStepResult{
                current_sqrt_price : v0,
                target_sqrt_price  : v8,
                current_liquidity  : v1,
                amount_in          : v9,
                amount_out         : v10,
                fee_amount         : v12,
                remainder_amount   : v3,
            };
            0x1::vector::push_back<SwapStepResult>(&mut v5.step_results, v15);
            if (v11 == v8) {
                v0 = v8;
                v1 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::cross_by_swap_liqudity(v6, arg2, v1);
                continue
            };
            v0 = v11;
        };
        let v16 = &mut v2;
        split_ref_fee(v16, arg5);
        v5.amount_in = v2.amount_in;
        v5.amount_out = v2.amount_out;
        v5.fee_amount = v2.fee_amount;
        v5.protocol_fee_amount = v2.protocol_fee_amount;
        v5.ref_fee_amount = v2.ref_fee_amount;
        v5.after_sqrt_price = v0;
        v5
    }

    public fun calculate_swap_result_step_results(arg0: &CalculatedSwapResult) : &vector<SwapStepResult> {
        &arg0.step_results
    }

    public fun calculate_swap_result_with_partner<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: u64) : CalculatedSwapResult {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(arg5 <= 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate_denom(), 943963409693460349);
        calculate_swap_result_internal<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5)
    }

    public fun calculated_swap_result_after_sqrt_price(arg0: &CalculatedSwapResult) : u128 {
        arg0.after_sqrt_price
    }

    public fun calculated_swap_result_amount_in(arg0: &CalculatedSwapResult) : u64 {
        arg0.amount_in
    }

    public fun calculated_swap_result_amount_out(arg0: &CalculatedSwapResult) : u64 {
        arg0.amount_out
    }

    public fun calculated_swap_result_fees_amount(arg0: &CalculatedSwapResult) : (u64, u64, u64) {
        (arg0.fee_amount, arg0.ref_fee_amount, arg0.protocol_fee_amount)
    }

    public fun calculated_swap_result_is_exceed(arg0: &CalculatedSwapResult) : bool {
        arg0.is_exceed
    }

    public fun calculated_swap_result_step_swap_result(arg0: &CalculatedSwapResult, arg1: u64) : &SwapStepResult {
        0x1::vector::borrow<SwapStepResult>(&arg0.step_results, arg1)
    }

    public fun calculated_swap_result_steps_length(arg0: &CalculatedSwapResult) : u64 {
        0x1::vector::length<SwapStepResult>(&arg0.step_results)
    }

    fun check_remainer_amount_sub(arg0: u64, arg1: u64) : u64 {
        assert!(arg0 >= arg1, 923946802368230946);
        arg0 - arg1
    }

    public fun close_position<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        validate_pool_position<T0, T1>(arg1, &arg2);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::close_position(&mut arg1.position_manager, arg2);
        let v0 = ClosePositionEvent{
            pool     : 0x2::object::id<Pool<T0, T1>>(arg1),
            position : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(&arg2),
        };
        0x2::event::emit<ClosePositionEvent>(v0);
    }

    public fun collect_fee<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: bool) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        validate_pool_position<T0, T1>(arg1, arg2);
        let v0 = 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(arg2);
        let (v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(arg2);
        let (v3, v4) = if (arg3 && 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::liquidity(arg2) != 0) {
            let (v5, v6) = get_fee_in_tick_range<T0, T1>(arg1, v1, v2);
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::update_and_reset_fee(&mut arg1.position_manager, v0, v5, v6)
        } else {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::reset_fee(&mut arg1.position_manager, v0)
        };
        let v7 = CollectFeeEvent{
            position : v0,
            pool     : 0x2::object::id<Pool<T0, T1>>(arg1),
            amount_a : v3,
            amount_b : v4,
        };
        0x2::event::emit<CollectFeeEvent>(v7);
        (0x2::balance::split<T0>(&mut arg1.coin_a, v3), 0x2::balance::split<T1>(&mut arg1.coin_b, v4))
    }

    public fun collect_protocol_fee<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_protocol_fee_claim_role(arg0, 0x2::tx_context::sender(arg2));
        let v0 = arg1.fee_protocol_coin_a;
        let v1 = arg1.fee_protocol_coin_b;
        arg1.fee_protocol_coin_a = 0;
        arg1.fee_protocol_coin_b = 0;
        let v2 = CollectProtocolFeeEvent{
            pool     : 0x2::object::id<Pool<T0, T1>>(arg1),
            amount_a : v0,
            amount_b : v1,
        };
        0x2::event::emit<CollectProtocolFeeEvent>(v2);
        (0x2::balance::split<T0>(&mut arg1.coin_a, v0), 0x2::balance::split<T1>(&mut arg1.coin_b, v1))
    }

    public fun collect_reward<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg4: bool, arg5: &0x2::clock::Clock) : 0x2::balance::Balance<T2> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        validate_pool_position<T0, T1>(arg1, arg2);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg1.rewarder_manager, 0x2::object::uid_to_inner(&arg1.id), arg1.liquidity, 0x2::clock::timestamp_ms(arg5) / 1000);
        let v0 = 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(arg2);
        let v1 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewarder_index<T2>(&arg1.rewarder_manager);
        assert!(0x1::option::is_some<u64>(&v1), 983960239692604363);
        let v2 = 0x1::option::extract<u64>(&mut v1);
        let v3 = if (arg4 && 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::liquidity(arg2) != 0 || 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::inited_rewards_count(&arg1.position_manager, v0) <= v2) {
            let (v4, v5) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(arg2);
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::update_and_reset_rewards(&mut arg1.position_manager, v0, get_rewards_in_tick_range<T0, T1>(arg1, v4, v5), v2)
        } else {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::reset_rewarder(&mut arg1.position_manager, v0, v2)
        };
        let v6 = CollectRewardEvent{
            position   : v0,
            pool       : 0x2::object::id<Pool<T0, T1>>(arg1),
            amount     : v3,
            token_type : 0x1::type_name::with_defining_ids<T2>(),
        };
        0x2::event::emit<CollectRewardEvent>(v6);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::withdraw_reward<T2>(arg3, v3)
    }

    public fun current_sqrt_price<T0, T1>(arg0: &Pool<T0, T1>) : u128 {
        arg0.current_sqrt_price
    }

    public fun current_tick_index<T0, T1>(arg0: &Pool<T0, T1>) : 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32 {
        arg0.current_tick_index
    }

    public fun deallocate_reward<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg3: u64, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        assert!(arg3 > 0, 923603470923486023);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_rewarder_manager_role(arg0, 0x2::tx_context::sender(arg5));
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg1.rewarder_manager, 0x2::object::uid_to_inner(&arg1.id), arg1.liquidity, 0x2::clock::timestamp_ms(arg4) / 1000);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::deallocate_reward<T2>(arg2, &mut arg1.rewarder_manager, arg3);
        let v0 = AllocateRewardEvent{
            pool          : 0x2::object::id<Pool<T0, T1>>(arg1),
            rewarder_type : 0x1::type_name::with_defining_ids<T2>(),
            amount        : arg3,
            allocated     : false,
        };
        0x2::event::emit<AllocateRewardEvent>(v0);
    }

    fun default_swap_result() : SwapResult {
        SwapResult{
            amount_in           : 0,
            amount_out          : 0,
            fee_amount          : 0,
            protocol_fee_amount : 0,
            ref_fee_amount      : 0,
            steps               : 0,
        }
    }

    public fun fee_rate<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        arg0.fee_rate
    }

    public fun fees_growth_global<T0, T1>(arg0: &Pool<T0, T1>) : (u128, u128) {
        (arg0.fee_growth_global_a, arg0.fee_growth_global_b)
    }

    public fun fetch_positions<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) : vector<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::PositionInfo> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::fetch_positions(&arg0.position_manager, arg1, arg2)
    }

    public fun fetch_ticks<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x1::option::Option<u32>, arg2: u64) : vector<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::Tick> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::fetch_ticks(&arg0.tick_manager, arg1, arg2)
    }

    public fun get_all_growths_in_tick_range<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32) : (u128, u128, vector<u128>) {
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg1, arg2), 922337820442781300);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::try_borrow_tick(&arg0.tick_manager, arg1);
        let v1 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::try_borrow_tick(&arg0.tick_manager, arg2);
        let (v2, v3) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::get_fee_in_range(arg0.current_tick_index, arg0.fee_growth_global_a, arg0.fee_growth_global_b, v0, v1);
        (v2, v3, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::get_rewards_in_range(arg0.current_tick_index, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewards_growth_global(&arg0.rewarder_manager), v0, v1))
    }

    public fun get_fee_in_tick_range<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32) : (u128, u128) {
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg1, arg2), 922337820442781300);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::get_fee_in_range(arg0.current_tick_index, arg0.fee_growth_global_a, arg0.fee_growth_global_b, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::try_borrow_tick(&arg0.tick_manager, arg1), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::try_borrow_tick(&arg0.tick_manager, arg2))
    }

    public fun get_position_amounts<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : (u64, u64) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg0.position_manager, arg1);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::borrow_position_info(&arg0.position_manager, arg1);
        let (v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_tick_range(v0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::get_amount_by_liquidity(v1, v2, arg0.current_tick_index, arg0.current_sqrt_price, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_liquidity(v0), false)
    }

    public fun get_position_fee<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : (u64, u64) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg0.position_manager, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::info_fee_owned(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::borrow_position_info(&arg0.position_manager, arg1))
    }

    public fun get_position_reward<T0, T1, T2>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : u64 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg0.position_manager, arg1);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewarder_index<T2>(&arg0.rewarder_manager);
        assert!(0x1::option::is_some<u64>(&v0), 983960239692604363);
        let v1 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::rewards_amount_owned(&arg0.position_manager, arg1);
        let v2 = 0x1::option::extract<u64>(&mut v0);
        if (v2 >= 0x1::vector::length<u64>(&v1)) {
            return 0
        };
        *0x1::vector::borrow<u64>(&v1, v2)
    }

    public fun get_position_rewards<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : vector<u64> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::validate_position_exists(&arg0.position_manager, arg1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::rewards_amount_owned(&arg0.position_manager, arg1)
    }

    public fun get_rewards_in_tick_range<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32) : vector<u128> {
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg1, arg2), 922337820442781300);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::get_rewards_in_range(arg0.current_tick_index, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewards_growth_global(&arg0.rewarder_manager), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::try_borrow_tick(&arg0.tick_manager, arg1), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::try_borrow_tick(&arg0.tick_manager, arg2))
    }

    public fun index<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        arg0.index
    }

    fun init(arg0: POOL, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0x2::package::Publisher>(0x2::package::claim<POOL>(arg0, arg1), 0x2::tx_context::sender(arg1));
    }

    public fun initialize_rewarder<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(!arg1.is_pause, 928340672346982340);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_rewarder_manager_role(arg0, 0x2::tx_context::sender(arg2));
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::add_rewarder<T2>(&mut arg1.rewarder_manager);
        let v0 = AddRewarderEvent{
            pool          : 0x2::object::id<Pool<T0, T1>>(arg1),
            rewarder_type : 0x1::type_name::with_defining_ids<T2>(),
        };
        0x2::event::emit<AddRewarderEvent>(v0);
    }

    public fun is_pause<T0, T1>(arg0: &Pool<T0, T1>) : bool {
        arg0.is_pause
    }

    public fun is_position_exist<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : bool {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::is_position_exist(&arg0.position_manager, arg1)
    }

    public fun liquidity<T0, T1>(arg0: &Pool<T0, T1>) : u128 {
        arg0.liquidity
    }

    public fun open_position<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: u32, arg3: u32, arg4: &mut 0x2::tx_context::TxContext) : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(!arg1.is_pause, 928340672346982340);
        let v0 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::from_u32(arg2);
        let v1 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::from_u32(arg3);
        let v2 = 0x2::object::id<Pool<T0, T1>>(arg1);
        let v3 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::open_position<T0, T1>(&mut arg1.position_manager, v2, arg1.index, arg1.url, v0, v1, arg4);
        let v4 = OpenPositionEvent{
            pool       : v2,
            tick_lower : v0,
            tick_upper : v1,
            position   : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(&v3),
        };
        0x2::event::emit<OpenPositionEvent>(v4);
        v3
    }

    public fun pause<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::assert_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_pool_manager_role(arg0, 0x2::tx_context::sender(arg2));
        assert!(!arg1.is_pause, 922337673984396492);
        arg1.is_pause = true;
        let v0 = PausePoolEvent{pool_id: 0x2::object::id<Pool<T0, T1>>(arg1)};
        0x2::event::emit<PausePoolEvent>(v0);
    }

    public fun position_manager<T0, T1>(arg0: &Pool<T0, T1>) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::PositionManager {
        &arg0.position_manager
    }

    public fun protocol_fee<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        (arg0.fee_protocol_coin_a, arg0.fee_protocol_coin_b)
    }

    public fun remove_liquidity<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: u128, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(arg3 > 0, 932860927360234786);
        validate_pool_position<T0, T1>(arg1, arg2);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg1.rewarder_manager, 0x2::object::uid_to_inner(&arg1.id), arg1.liquidity, 0x2::clock::timestamp_ms(arg6) / 1000);
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(arg2);
        let (v2, v3, v4) = get_all_growths_in_tick_range<T0, T1>(arg1, v0, v1);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::decrease_liquidity(&mut arg1.tick_manager, arg1.current_tick_index, v0, v1, arg3, arg1.fee_growth_global_a, arg1.fee_growth_global_b, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewards_growth_global(&arg1.rewarder_manager));
        if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lte(v0, arg1.current_tick_index) && 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg1.current_tick_index, v1)) {
            arg1.liquidity = arg1.liquidity - arg3;
        };
        let (v5, v6) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::get_amount_by_liquidity(v0, v1, arg1.current_tick_index, arg1.current_sqrt_price, arg3, false);
        assert!(v5 >= arg4 && v6 >= arg5, 922337820442781292);
        let v7 = RemoveLiquidityEvent{
            pool            : 0x2::object::id<Pool<T0, T1>>(arg1),
            position        : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(arg2),
            tick_lower      : v0,
            tick_upper      : v1,
            liquidity       : arg3,
            after_liquidity : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::decrease_liquidity(&mut arg1.position_manager, arg2, arg3, v2, v3, v4),
            amount_a        : v5,
            amount_b        : v6,
        };
        0x2::event::emit<RemoveLiquidityEvent>(v7);
        (0x2::balance::split<T0>(&mut arg1.coin_a, v5), 0x2::balance::split<T1>(&mut arg1.coin_b, v6))
    }

    public fun remove_rewarder<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_rewarder_manager_role(arg0, 0x2::tx_context::sender(arg2));
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::remove_last_rewarder<T2>(&mut arg1.rewarder_manager);
        let v0 = RemoveRewarderEvent{
            pool          : 0x2::object::id<Pool<T0, T1>>(arg1),
            rewarder_type : 0x1::type_name::with_defining_ids<T2>(),
        };
        0x2::event::emit<RemoveRewarderEvent>(v0);
    }

    public fun rewarder_manager<T0, T1>(arg0: &Pool<T0, T1>) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderManager {
        &arg0.rewarder_manager
    }

    public fun set_display<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: &mut 0x2::tx_context::TxContext) {
        assert!(0x2::package::from_module<Pool<T0, T1>>(arg2), 9843325239567326443);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        let (v0, v1) = 0x2::display_registry::new_with_publisher<Pool<T0, T1>>(arg1, arg2, arg9);
        let v2 = v1;
        let v3 = v0;
        let v4 = vector[b"name", b"coin_a", b"coin_b", b"link", b"image_url", b"description", b"project_url", b"creator"];
        let v5 = 0x1::vector::empty<0x1::string::String>();
        let v6 = &mut v5;
        0x1::vector::push_back<0x1::string::String>(v6, arg3);
        0x1::vector::push_back<0x1::string::String>(v6, 0x1::string::from_ascii(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T0>())));
        0x1::vector::push_back<0x1::string::String>(v6, 0x1::string::from_ascii(0x1::type_name::into_string(0x1::type_name::with_defining_ids<T1>())));
        0x1::vector::push_back<0x1::string::String>(v6, arg6);
        0x1::vector::push_back<0x1::string::String>(v6, arg5);
        0x1::vector::push_back<0x1::string::String>(v6, arg4);
        0x1::vector::push_back<0x1::string::String>(v6, arg7);
        0x1::vector::push_back<0x1::string::String>(v6, arg8);
        let v7 = 0;
        while (v7 < 0x1::vector::length<vector<u8>>(&v4)) {
            0x2::display_registry::set<Pool<T0, T1>>(&mut v3, &v2, 0x1::string::utf8(*0x1::vector::borrow<vector<u8>>(&v4, v7)), *0x1::vector::borrow<0x1::string::String>(&v5, v7));
            v7 = v7 + 1;
        };
        0x2::display_registry::share<Pool<T0, T1>>(v3);
        0x2::transfer::public_transfer<0x2::display_registry::DisplayCap<Pool<T0, T1>>>(v2, 0x2::tx_context::sender(arg9));
    }

    fun split_ref_fee(arg0: &mut SwapResult, arg1: u64) {
        if (arg1 == 0 || arg0.protocol_fee_amount == 0) {
            return
        };
        let v0 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u64::mul_div_floor(arg0.protocol_fee_amount, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate_denom());
        arg0.ref_fee_amount = arg0.ref_fee_amount + v0;
        arg0.protocol_fee_amount = arg0.protocol_fee_amount - v0;
    }

    public fun step_swap_result_amount_in(arg0: &SwapStepResult) : u64 {
        arg0.amount_in
    }

    public fun step_swap_result_amount_out(arg0: &SwapStepResult) : u64 {
        arg0.amount_out
    }

    public fun step_swap_result_current_liquidity(arg0: &SwapStepResult) : u128 {
        arg0.current_liquidity
    }

    public fun step_swap_result_current_sqrt_price(arg0: &SwapStepResult) : u128 {
        arg0.current_sqrt_price
    }

    public fun step_swap_result_fee_amount(arg0: &SwapStepResult) : u64 {
        arg0.fee_amount
    }

    public fun step_swap_result_remainder_amount(arg0: &SwapStepResult) : u64 {
        arg0.remainder_amount
    }

    public fun step_swap_result_target_sqrt_price(arg0: &SwapStepResult) : u128 {
        arg0.target_sqrt_price
    }

    fun swap_in_pool<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: bool, arg2: bool, arg3: u128, arg4: u64, arg5: u64, arg6: u64) : (SwapResult, u128) {
        assert!(arg6 <= 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate_denom(), 943963409693460349);
        let v0 = default_swap_result();
        let v1 = 0;
        let v2 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::first_score_for_swap(&arg0.tick_manager, arg0.current_tick_index, arg1);
        while (arg4 > 0 && arg0.current_sqrt_price != arg3) {
            if (0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::is_none(&v2)) {
                abort 929345720697230670
            };
            let (v3, v4) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::borrow_tick_for_swap(&arg0.tick_manager, 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::borrow(&v2), arg1);
            v2 = v4;
            let v5 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::index(v3);
            let v6 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::sqrt_price(v3);
            let v7 = if (arg1) {
                0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::max(arg3, v6)
            } else {
                0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::min(arg3, v6)
            };
            let (v8, v9, v10, v11) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math::compute_swap_step(arg0.current_sqrt_price, v7, arg0.liquidity, arg4, arg0.fee_rate, arg1, arg2);
            if (v8 != 0 || v11 != 0) {
                if (arg2) {
                    let v12 = check_remainer_amount_sub(arg4, v8);
                    arg4 = check_remainer_amount_sub(v12, v11);
                } else {
                    arg4 = check_remainer_amount_sub(arg4, v9);
                };
                let v13 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u64::mul_div_ceil(v11, arg5, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate_denom());
                let v14 = v11 - v13;
                let v15 = 0;
                if (v14 > 0) {
                    v15 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::mul_div_floor((v14 as u128), 18446744073709551616, arg0.liquidity);
                };
                let v16 = &mut v0;
                update_swap_result(v16, v8, v9, v11, v13, 0);
                if (v15 > 0) {
                    update_fee_growth_global<T0, T1>(arg0, v15, arg1);
                    v1 = v1 + v15;
                };
            };
            if (v10 == v6) {
                arg0.current_sqrt_price = v7;
                let v17 = if (arg1) {
                    0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::sub(v5, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::from(1))
                } else {
                    v5
                };
                arg0.current_tick_index = v17;
                arg0.liquidity = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::cross_by_swap(&mut arg0.tick_manager, v5, arg1, arg0.liquidity, arg0.fee_growth_global_a, arg0.fee_growth_global_b, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::rewards_growth_global(&arg0.rewarder_manager));
                continue
            };
            if (arg0.current_sqrt_price != v10) {
                arg0.current_sqrt_price = v10;
                arg0.current_tick_index = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_tick_at_sqrt_price(v10);
            };
        };
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::gte(arg0.current_tick_index, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_tick()) && 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg0.current_tick_index, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_tick()), 922337820442781289);
        let v18 = &mut v0;
        split_ref_fee(v18, arg6);
        if (arg1) {
            arg0.fee_protocol_coin_a = arg0.fee_protocol_coin_a + v0.protocol_fee_amount;
        } else {
            arg0.fee_protocol_coin_b = arg0.fee_protocol_coin_b + v0.protocol_fee_amount;
        };
        (v0, v1)
    }

    fun swap_internal<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: 0x1::option::Option<0x2::object::ID>, arg3: u64, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>, arg6: bool, arg7: bool, arg8: u64, arg9: u64, arg10: u128, arg11: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, 0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        assert!(arg8 > 0, 923603470923486023);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::settle(&mut arg0.rewarder_manager, 0x2::object::uid_to_inner(&arg0.id), arg0.liquidity, 0x2::clock::timestamp_ms(arg11) / 1000);
        if (arg6) {
            assert!(arg0.current_sqrt_price > arg10 && arg10 >= 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_sqrt_price(), 923968203463984585);
        } else {
            assert!(arg0.current_sqrt_price < arg10 && arg10 <= 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price(), 923968203463984585);
        };
        let v0 = arg0.current_sqrt_price;
        let (v1, v2) = swap_in_pool<T0, T1>(arg0, arg6, arg7, arg10, arg8, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::protocol_fee_rate(arg1), arg3);
        let v3 = v1;
        assert!(v3.amount_out > 0, 934962834703470457);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(v3.amount_in, v3.fee_amount), 928346890236709234);
        let v4 = v3.amount_in + v3.fee_amount;
        if (arg7) {
            assert!(v3.amount_out >= arg9, 922337820442781292);
        } else {
            assert!(v3.amount_out == arg8, 922337820442781293);
            assert!(v4 <= arg9, 922337820442781292);
        };
        let v5 = 0x2::balance::zero<T0>();
        let v6 = 0x2::balance::zero<T1>();
        if (arg6) {
            assert!(0x2::balance::value<T0>(&arg4) >= v4, 922337820442781291);
            let v7 = 0x2::balance::split<T0>(&mut arg4, v4);
            if (v3.ref_fee_amount > 0) {
                0x2::balance::join<T0>(&mut v5, 0x2::balance::split<T0>(&mut v7, v3.ref_fee_amount));
            };
            0x2::balance::join<T0>(&mut arg0.coin_a, v7);
            0x2::balance::join<T1>(&mut arg5, 0x2::balance::split<T1>(&mut arg0.coin_b, v3.amount_out));
        } else {
            assert!(0x2::balance::value<T1>(&arg5) >= v4, 922337820442781291);
            let v8 = 0x2::balance::split<T1>(&mut arg5, v4);
            if (v3.ref_fee_amount > 0) {
                0x2::balance::join<T1>(&mut v6, 0x2::balance::split<T1>(&mut v8, v3.ref_fee_amount));
            };
            0x2::balance::join<T1>(&mut arg0.coin_b, v8);
            0x2::balance::join<T0>(&mut arg4, 0x2::balance::split<T0>(&mut arg0.coin_a, v3.amount_out));
        };
        let v9 = if (0x1::option::is_none<0x2::object::ID>(&arg2)) {
            0x2::object::id_from_address(@0x0)
        } else {
            *0x1::option::borrow<0x2::object::ID>(&arg2)
        };
        let v10 = 0x2::object::id<Pool<T0, T1>>(arg0);
        let v11 = SwapEvent{
            atob                : arg6,
            pool                : v10,
            partner             : v9,
            amount_in           : v4,
            amount_out          : v3.amount_out,
            protocol_fee_amount : v3.protocol_fee_amount,
            ref_fee_amount      : v3.ref_fee_amount,
            fee_amount          : v3.fee_amount,
            vault_a_amount      : 0x2::balance::value<T0>(&arg0.coin_a),
            vault_b_amount      : 0x2::balance::value<T1>(&arg0.coin_b),
            before_sqrt_price   : v0,
            after_sqrt_price    : arg0.current_sqrt_price,
            steps               : v3.steps,
        };
        0x2::event::emit<SwapEvent>(v11);
        if (v2 > 0) {
            let v12 = UpdateFeeGrowthGlobalEvent{
                pool_id             : v10,
                fee_growth_global_a : arg0.fee_growth_global_a,
                fee_growth_global_b : arg0.fee_growth_global_b,
            };
            0x2::event::emit<UpdateFeeGrowthGlobalEvent>(v12);
        };
        (arg4, arg5, v5, v6)
    }

    public fun swap_with_partner<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: bool, arg6: bool, arg7: u64, arg8: u64, arg9: u128, arg10: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(!arg1.is_pause, 928340672346982340);
        let (v0, v1, v2, v3) = swap_internal<T0, T1>(arg1, arg0, 0x1::option::some<0x2::object::ID>(0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner>(arg2)), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::current_ref_fee_rate(arg2, 0x2::clock::timestamp_ms(arg10) / 1000), arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        let v4 = v3;
        let v5 = v2;
        if (0x2::balance::value<T0>(&v5) > 0) {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::receive_ref_fee<T0>(arg2, v5);
        } else {
            0x2::balance::destroy_zero<T0>(v5);
        };
        if (0x2::balance::value<T1>(&v4) > 0) {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::receive_ref_fee<T1>(arg2, v4);
        } else {
            0x2::balance::destroy_zero<T1>(v4);
        };
        (v0, v1)
    }

    public fun tick_manager<T0, T1>(arg0: &Pool<T0, T1>) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick::TickManager {
        &arg0.tick_manager
    }

    public fun tick_spacing<T0, T1>(arg0: &Pool<T0, T1>) : u32 {
        arg0.tick_spacing
    }

    public fun unpause<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_pool_manager_role(arg0, 0x2::tx_context::sender(arg2));
        assert!(arg1.is_pause, 922337820442781286);
        arg1.is_pause = false;
        let v0 = UnpausePoolEvent{pool_id: 0x2::object::id<Pool<T0, T1>>(arg1)};
        0x2::event::emit<UnpausePoolEvent>(v0);
    }

    public fun update_emission<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: u128, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_rewarder_manager_role(arg0, 0x2::tx_context::sender(arg4));
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::update_emission<T2>(&mut arg1.rewarder_manager, 0x2::object::uid_to_inner(&arg1.id), arg1.liquidity, arg2, 0x2::clock::timestamp_ms(arg3) / 1000);
        let v0 = UpdateEmissionEvent{
            pool                 : 0x2::object::id<Pool<T0, T1>>(arg1),
            rewarder_type        : 0x1::type_name::with_defining_ids<T2>(),
            emissions_per_second : arg2,
        };
        0x2::event::emit<UpdateEmissionEvent>(v0);
    }

    fun update_fee_growth_global<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u128, arg2: bool) {
        if (arg1 == 0 || arg0.liquidity == 0) {
            return
        };
        if (arg2) {
            arg0.fee_growth_global_a = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::wrapping_add(arg0.fee_growth_global_a, arg1);
        } else {
            arg0.fee_growth_global_b = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::wrapping_add(arg0.fee_growth_global_b, arg1);
        };
    }

    public fun update_fee_rate<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(!arg1.is_pause, 928340672346982340);
        assert!(arg2 <= 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::max_fee_rate(), 923949369432090349);
        assert!(arg2 != arg1.fee_rate, 922337820442781298);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_fee_rate_manager_role(arg0, 0x2::tx_context::sender(arg3));
        let v0 = UpdateFeeRateEvent{
            pool         : 0x2::object::id<Pool<T0, T1>>(arg1),
            old_fee_rate : arg1.fee_rate,
            new_fee_rate : arg2,
        };
        arg1.fee_rate = arg2;
        0x2::event::emit<UpdateFeeRateEvent>(v0);
    }

    public fun update_pool_url<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut Pool<T0, T1>, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(!arg1.is_pause, 928340672346982340);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::check_pool_manager_role(arg0, 0x2::tx_context::sender(arg3));
        assert!(0x1::string::length(&arg2) <= 512, 922337820442781299);
        arg1.url = arg2;
        let v0 = UpdatePoolUrlEvent{
            pool    : 0x2::object::id<Pool<T0, T1>>(arg1),
            new_url : arg2,
        };
        0x2::event::emit<UpdatePoolUrlEvent>(v0);
    }

    fun update_swap_result(arg0: &mut SwapResult, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(arg0.amount_in, arg1), 928346890236709234);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(arg0.amount_out, arg2), 932847098437837467);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u64::add_check(arg0.fee_amount, arg3), 986092346024366377);
        arg0.amount_in = arg0.amount_in + arg1;
        arg0.amount_out = arg0.amount_out + arg2;
        arg0.fee_amount = arg0.fee_amount + arg3;
        arg0.protocol_fee_amount = arg0.protocol_fee_amount + arg4;
        arg0.ref_fee_amount = arg0.ref_fee_amount + arg5;
        arg0.steps = arg0.steps + 1;
    }

    public fun url<T0, T1>(arg0: &Pool<T0, T1>) : 0x1::string::String {
        arg0.url
    }

    fun validate_pool_position<T0, T1>(arg0: &Pool<T0, T1>, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position) {
        assert!(0x2::object::id<Pool<T0, T1>>(arg0) == 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::pool_id(arg1), 922337380638130175);
    }

    // decompiled from Move bytecode v7
}

