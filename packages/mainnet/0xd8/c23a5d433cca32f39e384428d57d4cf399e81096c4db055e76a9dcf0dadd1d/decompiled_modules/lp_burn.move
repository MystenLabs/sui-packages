module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::lp_burn {
    struct LP_BURN has drop {
        dummy_field: bool,
    }

    struct BurnedPosition has store, key {
        id: 0x2::object::UID,
        position: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position,
    }

    struct BurnPositionEvent has copy, drop {
        pool: 0x2::object::ID,
        position: 0x2::object::ID,
        burned_position: 0x2::object::ID,
        liquidity: u128,
        tick_lower: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        tick_upper: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32,
        full_range: bool,
        sender: address,
    }

    public fun borrow_position(arg0: &BurnedPosition) : &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position {
        &arg0.position
    }

    fun burn_new_position(arg0: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg1: u32, arg2: &mut 0x2::tx_context::TxContext) : BurnedPosition {
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(&arg0);
        let v2 = BurnedPosition{
            id       : 0x2::object::new(arg2),
            position : arg0,
        };
        let v3 = BurnPositionEvent{
            pool            : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::pool_id(&arg0),
            position        : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(&arg0),
            burned_position : 0x2::object::id<BurnedPosition>(&v2),
            liquidity       : 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::liquidity(&arg0),
            tick_lower      : v0,
            tick_upper      : v1,
            full_range      : is_full_range_range(v0, v1, arg1),
            sender          : 0x2::tx_context::sender(arg2),
        };
        0x2::event::emit<BurnPositionEvent>(v3);
        v2
    }

    public fun burn_position<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position, arg3: &mut 0x2::tx_context::TxContext) : BurnedPosition {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::checked_package_version(arg0);
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::pool_id(&arg2) == 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>>(arg1), 935872340912873401);
        let v0 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::liquidity(&arg2);
        assert!(v0 > 0, 935872340912873402);
        let (v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(&arg2);
        let v3 = BurnedPosition{
            id       : 0x2::object::new(arg3),
            position : arg2,
        };
        let v4 = BurnPositionEvent{
            pool            : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>>(arg1),
            position        : 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(&arg2),
            burned_position : 0x2::object::id<BurnedPosition>(&v3),
            liquidity       : v0,
            tick_lower      : v1,
            tick_upper      : v2,
            full_range      : is_full_range_range(v1, v2, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::tick_spacing<T0, T1>(arg1)),
            sender          : 0x2::tx_context::sender(arg3),
        };
        0x2::event::emit<BurnPositionEvent>(v4);
        v3
    }

    public fun collect_fee<T0, T1>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut BurnedPosition) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::collect_fee<T0, T1>(arg0, arg1, &mut arg2.position, true)
    }

    public fun collect_reward<T0, T1, T2>(arg0: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg1: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>, arg2: &mut BurnedPosition, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::rewarder::RewarderGlobalVault, arg4: &0x2::clock::Clock) : 0x2::balance::Balance<T2> {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::collect_reward<T0, T1, T2>(arg0, arg1, &mut arg2.position, arg3, true, arg4)
    }

    public fun create_pool_and_burn<T0, T1>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::PoolCreationCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: u32, arg7: u32, arg8: 0x2::coin::Coin<T0>, arg9: 0x2::coin::Coin<T1>, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (BurnedPosition, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool_with_liquidity_with_cap<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14);
        (burn_new_position(v0, arg3, arg14), v1, v2)
    }

    public fun create_pool_and_burn_by_creator<T0, T1>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::PoolCreatorCap, arg3: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::PoolCreationCap, arg4: u32, arg5: u128, arg6: 0x1::string::String, arg7: u32, arg8: u32, arg9: 0x2::coin::Coin<T0>, arg10: 0x2::coin::Coin<T1>, arg11: u64, arg12: u64, arg13: bool, arg14: &0x2::clock::Clock, arg15: &mut 0x2::tx_context::TxContext) : (BurnedPosition, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool_with_liquidity_by_creator_with_cap<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15);
        (burn_new_position(v0, arg4, arg15), v1, v2)
    }

    public fun create_pool_and_burn_by_creator_no_cap<T0, T1>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::PoolCreatorCap, arg3: u32, arg4: u128, arg5: 0x1::string::String, arg6: u32, arg7: u32, arg8: 0x2::coin::Coin<T0>, arg9: 0x2::coin::Coin<T1>, arg10: u64, arg11: u64, arg12: bool, arg13: &0x2::clock::Clock, arg14: &mut 0x2::tx_context::TxContext) : (BurnedPosition, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool_with_liquidity_by_creator<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14);
        (burn_new_position(v0, arg3, arg14), v1, v2)
    }

    public fun create_pool_and_burn_no_cap<T0, T1>(arg0: &mut 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::Pools, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::GlobalConfig, arg2: u32, arg3: u128, arg4: 0x1::string::String, arg5: u32, arg6: u32, arg7: 0x2::coin::Coin<T0>, arg8: 0x2::coin::Coin<T1>, arg9: u64, arg10: u64, arg11: bool, arg12: &0x2::clock::Clock, arg13: &mut 0x2::tx_context::TxContext) : (BurnedPosition, 0x2::coin::Coin<T0>, 0x2::coin::Coin<T1>) {
        let (v0, v1, v2) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::factory::create_pool_with_liquidity<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13);
        (burn_new_position(v0, arg2, arg13), v1, v2)
    }

    fun init(arg0: LP_BURN, arg1: &mut 0x2::tx_context::TxContext) {
        0x2::package::claim_and_keep<LP_BURN>(arg0, arg1);
    }

    public fun is_full_range<T0, T1>(arg0: &BurnedPosition, arg1: &0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>) : bool {
        assert!(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::pool_id(&arg0.position) == 0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::Pool<T0, T1>>(arg1), 935872340912873401);
        let (v0, v1) = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::tick_range(&arg0.position);
        is_full_range_range(v0, v1, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::pool::tick_spacing<T0, T1>(arg1))
    }

    fun is_full_range_range(arg0: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: u32) : bool {
        let v0 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::as_u32(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_tick());
        let v1 = v0 - v0 % arg2;
        arg0 == 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::neg_from(v1) && arg1 == 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::from(v1)
    }

    public fun liquidity(arg0: &BurnedPosition) : u128 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::liquidity(&arg0.position)
    }

    public fun pool_id(arg0: &BurnedPosition) : 0x2::object::ID {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::pool_id(&arg0.position)
    }

    public fun position_id(arg0: &BurnedPosition) : 0x2::object::ID {
        0x2::object::id<0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::position::Position>(&arg0.position)
    }

    // decompiled from Move bytecode v7
}

