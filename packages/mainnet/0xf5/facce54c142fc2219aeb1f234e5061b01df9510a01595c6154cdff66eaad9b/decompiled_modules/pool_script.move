module 0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::pool_script {
    public fun create_pool<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg5, arg6);
    }

    public fun create_pool_with_liquidity<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: 0x2::coin::Coin<T0>, arg6: 0x2::coin::Coin<T1>, arg7: u32, arg8: u32, arg9: u64, arg10: u64, arg11: bool, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool_with_liquidity<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg7, arg8, arg5, arg6, arg9, arg10, arg11, arg12, arg13);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(v1, 0x2::tx_context::sender(arg13));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(v2, 0x2::tx_context::sender(arg13));
        0x2::transfer::public_transfer<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(v0, 0x2::tx_context::sender(arg13));
    }

    public fun create_pool_with_liquidity_by_creator<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::PoolCreatorCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: 0x2::coin::Coin<T0>, arg7: 0x2::coin::Coin<T1>, arg8: u32, arg9: u32, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool_with_liquidity_by_creator<T0, T1>(arg1, arg0, arg2, arg3, arg4, arg5, arg8, arg9, arg6, arg7, arg10, arg11, arg12, arg13, arg14);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(v1, 0x2::tx_context::sender(arg14));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(v2, 0x2::tx_context::sender(arg14));
        0x2::transfer::public_transfer<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(v0, 0x2::tx_context::sender(arg14));
    }

    public fun add_liquidity<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: u128, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        add_liquidity_and_refund<T0, T1>(arg0, arg1, arg2, false, arg7, 0, false, arg3, arg4, arg5, arg6, 0, arg8, arg9);
    }

    public fun close_position<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::liquidity(&arg2);
        if (v0 > 0) {
            let v1 = &mut arg2;
            remove_liquidity<T0, T1>(arg0, arg1, v1, v0, arg3, arg4, arg5, arg6);
        } else {
            let v2 = &mut arg2;
            collect_fee<T0, T1>(arg0, arg1, v2, arg6);
        };
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::assert_no_rewards_owed<T0, T1>(arg1, 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(&arg2));
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::close_position<T0, T1>(arg0, arg1, arg2);
    }

    public fun collect_fee<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::collect_fee<T0, T1>(arg0, arg1, arg2, true);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(v0, arg3), 0x2::tx_context::sender(arg3));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(0x2::coin::from_balance<T1>(v1, arg3), 0x2::tx_context::sender(arg3));
    }

    public fun collect_protocol_fee<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::collect_protocol_fee<T0, T1>(arg0, arg1, arg2);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(v0, arg2), 0x2::tx_context::sender(arg2));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(0x2::coin::from_balance<T1>(v1, arg2), 0x2::tx_context::sender(arg2));
    }

    public fun collect_reward<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T2>(0x2::coin::from_balance<T2>(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::collect_reward<T0, T1, T2>(arg0, arg1, arg2, arg3, true, arg4), arg5), 0x2::tx_context::sender(arg5));
    }

    public fun initialize_rewarder<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::initialize_rewarder<T0, T1, T2>(arg0, arg1, arg2);
    }

    public fun open_position<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u32, arg3: u32, arg4: &mut 0x2::tx_context::TxContext) {
        0x2::transfer::public_transfer<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::open_position<T0, T1>(arg0, arg1, arg2, arg3, arg4), 0x2::tx_context::sender(arg4));
    }

    public fun remove_liquidity<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: u128, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::remove_liquidity<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        let v2 = v1;
        let v3 = v0;
        let (v4, v5) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::collect_fee<T0, T1>(arg0, arg1, arg2, false);
        0x2::balance::join<T0>(&mut v3, v4);
        0x2::balance::join<T1>(&mut v2, v5);
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(v3, arg7), 0x2::tx_context::sender(arg7));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(0x2::coin::from_balance<T1>(v2, arg7), 0x2::tx_context::sender(arg7));
    }

    public fun remove_rewarder<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::remove_rewarder<T0, T1, T2>(arg0, arg1, arg2);
    }

    public fun set_display<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0x2::display_registry::DisplayRegistry, arg2: &mut 0x2::package::Publisher, arg3: 0x1::string::String, arg4: 0x1::string::String, arg5: 0x1::string::String, arg6: 0x1::string::String, arg7: 0x1::string::String, arg8: 0x1::string::String, arg9: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::set_display<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9);
    }

    public fun update_fee_rate<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::update_fee_rate<T0, T1>(arg0, arg1, arg2, arg3);
    }

    public fun update_pool_url<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x1::string::String, arg3: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::update_pool_url<T0, T1>(arg0, arg1, arg2, arg3);
    }

    fun add_liquidity_and_refund<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: bool, arg4: u128, arg5: u64, arg6: bool, arg7: 0x2::coin::Coin<T0>, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: u64, arg11: u128, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = if (arg3) {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::add_liquidity_fix_coin<T0, T1>(arg0, arg1, arg2, 0x2::coin::into_balance<T0>(arg7), 0x2::coin::into_balance<T1>(arg8), arg5, arg6, arg9, arg10, arg11, arg12)
        } else {
            0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::add_liquidity<T0, T1>(arg0, arg1, arg2, 0x2::coin::into_balance<T0>(arg7), 0x2::coin::into_balance<T1>(arg8), arg4, arg9, arg10, arg12)
        };
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(v0, arg13), 0x2::tx_context::sender(arg13));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(0x2::coin::from_balance<T1>(v1, arg13), 0x2::tx_context::sender(arg13));
    }

    public fun add_liquidity_by_fix_coin<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: 0x2::coin::Coin<T0>, arg4: 0x2::coin::Coin<T1>, arg5: u64, arg6: u64, arg7: bool, arg8: u128, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg7) {
            arg5
        } else {
            arg6
        };
        add_liquidity_and_refund<T0, T1>(arg0, arg1, arg2, true, 0, v0, arg7, arg3, arg4, arg5, arg6, arg8, arg9, arg10);
    }

    public fun fund_rewarder_emission<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        assert!(arg4 >= 86400, 3);
        assert!(arg4 <= 315360000, 4);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::allocate_reward<T0, T1, T2>(arg0, arg1, arg2, arg3, arg5, arg6);
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::update_emission<T0, T1, T2>(arg0, arg1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::reward_budget(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::borrow_rewarder<T2>(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::rewarder_manager<T0, T1>(arg1))) / (arg4 as u128), arg5, arg6);
    }

    public fun open_position_with_liquidity<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u32, arg3: u32, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: u64, arg8: u128, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) {
        let v0 = open_position_with_liquidity_return<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10);
        0x2::transfer::public_transfer<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(v0, 0x2::tx_context::sender(arg10));
    }

    public fun open_position_with_liquidity_by_fix_coin<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u32, arg3: u32, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: u64, arg8: bool, arg9: u128, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) {
        let v0 = open_position_with_liquidity_by_fix_coin_return<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        0x2::transfer::public_transfer<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(v0, 0x2::tx_context::sender(arg11));
    }

    public fun open_position_with_liquidity_by_fix_coin_return<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u32, arg3: u32, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: u64, arg8: bool, arg9: u128, arg10: &0x2::clock::Clock, arg11: &mut 0x2::tx_context::TxContext) : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position {
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::open_position<T0, T1>(arg0, arg1, arg2, arg3, arg11);
        let v1 = if (arg8) {
            arg6
        } else {
            arg7
        };
        let v2 = &mut v0;
        add_liquidity_and_refund<T0, T1>(arg0, arg1, v2, true, 0, v1, arg8, arg4, arg5, arg6, arg7, arg9, arg10, arg11);
        v0
    }

    public fun open_position_with_liquidity_return<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u32, arg3: u32, arg4: 0x2::coin::Coin<T0>, arg5: 0x2::coin::Coin<T1>, arg6: u64, arg7: u64, arg8: u128, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position {
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::open_position<T0, T1>(arg0, arg1, arg2, arg3, arg10);
        let v1 = &mut v0;
        add_liquidity_and_refund<T0, T1>(arg0, arg1, v1, false, arg8, 0, false, arg4, arg5, arg6, arg7, 0, arg9, arg10);
        v0
    }

    public fun pause_pool<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::pause<T0, T1>(arg0, arg1, arg2);
    }

    fun settle_swap<T0, T1>(arg0: 0x2::balance::Balance<T0>, arg1: 0x2::balance::Balance<T1>, arg2: bool, arg3: u64, arg4: bool, arg5: u64, arg6: &mut 0x2::tx_context::TxContext) {
        if (arg4) {
            let v0 = if (arg2) {
                0x2::balance::value<T0>(&arg0)
            } else {
                0x2::balance::value<T1>(&arg1)
            };
            assert!(arg3 - v0 == arg5, 2);
        };
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T0>(0x2::coin::from_balance<T0>(arg0, arg6), 0x2::tx_context::sender(arg6));
        0xf5facce54c142fc2219aeb1f234e5061b01df9510a01595c6154cdff66eaad9b::utils::send_coin<T1>(0x2::coin::from_balance<T1>(arg1, arg6), 0x2::tx_context::sender(arg6));
    }

    public fun swap_a2b<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T0>, arg3: bool, arg4: u64, arg5: u64, arg6: u128, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::swap<T0, T1>(arg0, arg1, 0x2::coin::into_balance<T0>(arg2), 0x2::balance::zero<T1>(), true, arg3, arg4, arg5, arg6, arg7);
        settle_swap<T0, T1>(v0, v1, true, 0x2::coin::value<T0>(&arg2), arg3, arg4, arg8);
    }

    public fun swap_a2b_with_partner<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg3: 0x2::coin::Coin<T0>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::swap_with_partner<T0, T1>(arg0, arg1, arg2, 0x2::coin::into_balance<T0>(arg3), 0x2::balance::zero<T1>(), true, arg4, arg5, arg6, arg7, arg8);
        settle_swap<T0, T1>(v0, v1, true, 0x2::coin::value<T0>(&arg3), arg4, arg5, arg9);
    }

    public fun swap_b2a<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0x2::coin::Coin<T1>, arg3: bool, arg4: u64, arg5: u64, arg6: u128, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::swap<T0, T1>(arg0, arg1, 0x2::balance::zero<T0>(), 0x2::coin::into_balance<T1>(arg2), false, arg3, arg4, arg5, arg6, arg7);
        settle_swap<T0, T1>(v0, v1, false, 0x2::coin::value<T1>(&arg2), arg3, arg4, arg8);
    }

    public fun swap_b2a_with_partner<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::partner::Partner, arg3: 0x2::coin::Coin<T1>, arg4: bool, arg5: u64, arg6: u64, arg7: u128, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::swap_with_partner<T0, T1>(arg0, arg1, arg2, 0x2::balance::zero<T0>(), 0x2::coin::into_balance<T1>(arg3), false, arg4, arg5, arg6, arg7, arg8);
        settle_swap<T0, T1>(v0, v1, false, 0x2::coin::value<T1>(&arg3), arg4, arg5, arg9);
    }

    public fun unpause_pool<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::unpause<T0, T1>(arg0, arg1, arg2);
    }

    public fun update_rewarder_emission<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: u128, arg3: &0x2::clock::Clock, arg4: &mut 0x2::tx_context::TxContext) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::update_emission<T0, T1, T2>(arg0, arg1, arg2, arg3, arg4);
    }

    // decompiled from Move bytecode v7
}

