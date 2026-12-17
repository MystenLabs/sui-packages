module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pool {
    struct Pool<phantom T0, phantom T1> has key {
        id: 0x2::object::UID,
        index: u64,
        balance_0: 0x2::balance::Balance<T0>,
        balance_1: 0x2::balance::Balance<T1>,
        fee_rate: u64,
        protocol_fee_rate: u8,
        protocol_fee_owed_0: u64,
        protocol_fee_owed_1: u64,
        fee_growth_global_0_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        fee_growth_global_1_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        liquidity: u128,
        ticks: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::TickManager,
        rewarder: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::RewarderManager,
        positions: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::PositionManager,
        tick_current: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        sqrt_price_x64_current: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64,
        deposit_ceiling_0: u64,
        deposit_ceiling_1: u64,
        pause_flags: u64,
    }

    struct SwapParams has copy, drop {
        amount: u64,
        zero_for_one: bool,
        by_amount_in: bool,
        sqrt_price_limit_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64,
    }

    struct SwapResult has copy, drop {
        amount_in: u64,
        amount_out: u64,
        fee_amount: u64,
        protocol_fee_amount: u64,
        sqrt_price_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64,
        tick: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        liquidity: u128,
        step_limit_reached: bool,
    }

    struct Crossing has copy, drop {
        tick: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        fee_growth_global_0_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        fee_growth_global_1_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
    }

    struct SwapPlan has drop {
        result: SwapResult,
        fee_growth_global_0_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        fee_growth_global_1_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        protocol_fee: u64,
        crossings: vector<Crossing>,
        steps: u64,
        liquidity_exhausted: bool,
    }

    public(friend) fun swap<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>, arg3: SwapParams, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, SwapResult) {
        swap_capped<T0, T1>(arg0, arg1, arg2, arg3, 500, arg4)
    }

    public(friend) fun new<T0, T1>(arg0: u64, arg1: u32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg3: u64, arg4: u64, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) : Pool<T0, T1> {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::lp_fee::fee_rate(arg1);
        assert!(v0 <= 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::lp_fee::max_fee_rate(), 13835058746771963906);
        Pool<T0, T1>{
            id                      : 0x2::object::new(arg6),
            index                   : arg0,
            balance_0               : 0x2::balance::zero<T0>(),
            balance_1               : 0x2::balance::zero<T1>(),
            fee_rate                : v0,
            protocol_fee_rate       : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::protocol_fee::rate_off(),
            protocol_fee_owed_0     : 0,
            protocol_fee_owed_1     : 0,
            fee_growth_global_0_x64 : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(),
            fee_growth_global_1_x64 : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(),
            liquidity               : 0,
            ticks                   : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::new(arg1, arg6),
            rewarder                : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::new(0x2::clock::timestamp_ms(arg5), arg6),
            positions               : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::new_manager(arg6),
            tick_current            : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_tick_at_sqrt_price(arg2),
            sqrt_price_x64_current  : arg2,
            deposit_ceiling_0       : arg3,
            deposit_ceiling_1       : arg4,
            pause_flags             : 0,
        }
    }

    public fun fee_rate<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        arg0.fee_rate
    }

    public(friend) fun pause<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u64, arg2: address) {
        let v0 = arg0.pause_flags;
        arg0.pause_flags = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::set(v0, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_pool_pause_updated(0x2::object::id<Pool<T0, T1>>(arg0), v0, arg0.pause_flags, arg2);
    }

    public(friend) fun add_liquidity<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg2: u128, arg3: 0x2::balance::Balance<T0>, arg4: 0x2::balance::Balance<T1>, arg5: bool, arg6: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, u64, u64) {
        let (v0, v1, v2, v3) = settle_position<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::positive(arg2), arg5, arg6);
        assert!(0x2::balance::value<T0>(&arg3) >= v0, 13835344903263158276);
        assert!(0x2::balance::value<T1>(&arg4) >= v1, 13835344907558125572);
        0x2::balance::join<T0>(&mut arg0.balance_0, 0x2::balance::split<T0>(&mut arg3, v0));
        0x2::balance::join<T1>(&mut arg0.balance_1, 0x2::balance::split<T1>(&mut arg4, v1));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::record_deposit(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_mut_info<T0, T1>(&mut arg0.positions, arg1), v0, v1);
        0x2::balance::join<T0>(&mut arg3, 0x2::balance::split<T0>(&mut arg0.balance_0, v2));
        0x2::balance::join<T1>(&mut arg4, 0x2::balance::split<T1>(&mut arg0.balance_1, v3));
        assert!(v0 == 0 || 0x2::balance::value<T0>(&arg0.balance_0) <= arg0.deposit_ceiling_0, 13837033826138652688);
        assert!(v1 == 0 || 0x2::balance::value<T1>(&arg0.balance_1) <= arg0.deposit_ceiling_1, 13837315305410461714);
        let v4 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_info(&arg0.positions, 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1));
        let (v5, v6) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::range(v4);
        let (v7, v8) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::fees_owed(v4);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_add_liquidity(0x2::object::id<Pool<T0, T1>>(arg0), 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1), v5, v6, arg2, v0, v1, v2, v3, v7, v8, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::liquidity(v4), arg0.liquidity, 0x2::clock::timestamp_ms(arg6));
        (arg3, arg4, v0, v1)
    }

    public(friend) fun add_rewarder<T0, T1, T2>(arg0: &mut Pool<T0, T1>, arg1: u128, arg2: 0x2::balance::Balance<T2>, arg3: &0x2::clock::Clock) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg3));
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::add_rewarder<T2>(&mut arg0.rewarder, arg1, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_rewarder_added(0x2::object::id<Pool<T0, T1>>(arg0), v0, 0x1::type_name::with_defining_ids<T2>(), arg1, 0x2::balance::value<T2>(&arg2), 0x2::clock::timestamp_ms(arg3));
        v0
    }

    fun amounts_for_liquidity<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128) : (u64, u64) {
        let v0 = !0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::is_negative(arg3);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::value(arg3);
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg0.tick_current, arg1)) {
            (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount0_delta(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg1), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg2), v1, v0), 0)
        } else if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg0.tick_current, arg2)) {
            let v4 = arg0.sqrt_price_x64_current;
            arg0.liquidity = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::add_delta(arg0.liquidity, arg3);
            (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount0_delta(v4, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg2), v1, v0), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount1_delta(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg1), v4, v1, v0))
        } else {
            (0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount1_delta(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg1), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg2), v1, v0))
        }
    }

    fun assert_price_limit<T0, T1>(arg0: &Pool<T0, T1>, arg1: &SwapParams) {
        if (arg1.zero_for_one) {
            assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::lt(arg1.sqrt_price_limit_x64, arg0.sqrt_price_x64_current), 13835624909361184774);
            assert!(!0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::lt(arg1.sqrt_price_limit_x64, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::min_sqrt_price_x64()), 13835906401517895688);
        } else {
            assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::gt(arg1.sqrt_price_limit_x64, arg0.sqrt_price_x64_current), 13835624948015890438);
            assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::lte(arg1.sqrt_price_limit_x64, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::max_sqrt_price_x64()), 13835906444467568648);
        };
    }

    public fun balance_0<T0, T1>(arg0: &Pool<T0, T1>) : &0x2::balance::Balance<T0> {
        &arg0.balance_0
    }

    public fun balance_1<T0, T1>(arg0: &Pool<T0, T1>) : &0x2::balance::Balance<T1> {
        &arg0.balance_1
    }

    public(friend) fun bitmap_repair_begin<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: address) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_begin(&mut arg0.ticks);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_bitmap_repair_started(0x2::object::id<Pool<T0, T1>>(arg0), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::initialized_count(&arg0.ticks), arg1);
    }

    public(friend) fun bitmap_repair_build<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u64) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_build(&mut arg0.ticks, arg1)
    }

    public(friend) fun bitmap_repair_clear<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_clear(&mut arg0.ticks, arg1);
    }

    public(friend) fun bitmap_repair_clear_finish<T0, T1>(arg0: &mut Pool<T0, T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_clear_finish(&mut arg0.ticks);
    }

    public(friend) fun bitmap_repair_finalize<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: address) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_finalize(&mut arg0.ticks);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_bitmap_repair_finalized(0x2::object::id<Pool<T0, T1>>(arg0), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::initialized_count(&arg0.ticks), arg1);
    }

    public(friend) fun bitmap_repair_restart<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: address) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_restart(&mut arg0.ticks);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_bitmap_repair_restarted(0x2::object::id<Pool<T0, T1>>(arg0), arg1);
    }

    public fun bitmap_repair_state<T0, T1>(arg0: &Pool<T0, T1>) : (bool, u8, u64, u64, bool) {
        let (v0, v1, v2, v3) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::repair_status(&arg0.ticks);
        let (v4, v5, v6, v7, v8) = if (v0 == 4) {
            (v3, true, 1, v1, 0)
        } else {
            let (v9, v10, v11, v12, v13) = if (v0 == 5) {
                (true, 2, v1, v2, false)
            } else {
                (false, 0, 0, 0, false)
            };
            (v13, v9, v10, v11, v12)
        };
        (v5, v6, v7, v8, v4)
    }

    public(friend) fun claim_reward<T0, T1, T2>(arg0: &mut Pool<T0, T1>, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg2: &0x2::clock::Clock) : 0x2::balance::Balance<T2> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::assert_belongs_to<T0, T1>(arg1, 0x2::object::id<Pool<T0, T1>>(arg0));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg2));
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::index_of_coin<T2>(&arg0.rewarder);
        assert!(0x1::option::is_some<u64>(&v0), 13836468097341128716);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::growth_globals(&arg0.rewarder);
        let v2 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_mut_info<T0, T1>(&mut arg0.positions, arg1);
        let v3 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::rewards_growth_inside(&arg0.ticks, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::tick_lower(v2), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::tick_upper(v2), arg0.tick_current, &v1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::update_rewards(v2, &v3);
        let v4 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::claim<T2>(&mut arg0.rewarder, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::take_reward(v2, *0x1::option::borrow<u64>(&v0)));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_claim_reward(0x2::object::id<Pool<T0, T1>>(arg0), 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1), 0x1::type_name::with_defining_ids<T2>(), 0x2::balance::value<T2>(&v4), 0x2::clock::timestamp_ms(arg2));
        v4
    }

    public(friend) fun close_position<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::assert_belongs_to<T0, T1>(&arg1, 0x2::object::id<Pool<T0, T1>>(arg0));
        let v0 = 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(&arg1);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::close<T0, T1>(&mut arg0.positions, arg1);
        let v2 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::residual_rewards(&v1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<u128>(&v2)) {
            let (v4, v5) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::release_residual(&mut arg0.rewarder, v3, *0x1::vector::borrow<u128>(&v2, v3));
            if (v5 != v4) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_reward_shortfall_reduced(0x2::object::id<Pool<T0, T1>>(arg0), v0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::reward_coin(&arg0.rewarder, v3), *0x1::vector::borrow<u128>(&v2, v3), v4, v5);
            };
            v3 = v3 + 1;
        };
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_close_position(0x2::object::id<Pool<T0, T1>>(arg0), v0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::totals(&v1));
    }

    public(friend) fun collect_fees<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg2: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (_, _, v2, v3) = settle_position<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::zero(), false, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_collect_fees(0x2::object::id<Pool<T0, T1>>(arg0), 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1), v2, v3, 0x2::clock::timestamp_ms(arg2));
        (0x2::balance::split<T0>(&mut arg0.balance_0, v2), 0x2::balance::split<T1>(&mut arg0.balance_1, v3))
    }

    public(friend) fun collect_protocol_fee<T0, T1>(arg0: &mut Pool<T0, T1>) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let v0 = arg0.protocol_fee_owed_0;
        let v1 = arg0.protocol_fee_owed_1;
        arg0.protocol_fee_owed_0 = 0;
        arg0.protocol_fee_owed_1 = 0;
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_protocol_fee_collected(0x2::object::id<Pool<T0, T1>>(arg0), v0, v1);
        (0x2::balance::split<T0>(&mut arg0.balance_0, v0), 0x2::balance::split<T1>(&mut arg0.balance_1, v1))
    }

    public fun deposit_ceiling<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        (arg0.deposit_ceiling_0, arg0.deposit_ceiling_1)
    }

    public fun deposit_room<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        let v0 = 0x2::balance::value<T0>(&arg0.balance_0);
        let v1 = 0x2::balance::value<T1>(&arg0.balance_1);
        let v2 = if (v0 >= arg0.deposit_ceiling_0) {
            0
        } else {
            arg0.deposit_ceiling_0 - v0
        };
        let v3 = if (v1 >= arg0.deposit_ceiling_1) {
            0
        } else {
            arg0.deposit_ceiling_1 - v1
        };
        (v2, v3)
    }

    public(friend) fun donate<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>) {
        assert!(arg0.liquidity > 0, 13836189130625187850);
        let v0 = 0x2::balance::value<T0>(&arg1);
        let v1 = 0x2::balance::value<T1>(&arg2);
        if (v0 > 0) {
            arg0.fee_growth_global_0_x64 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::add(arg0.fee_growth_global_0_x64, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::from_fee_amount(v0, arg0.liquidity));
        };
        if (v1 > 0) {
            arg0.fee_growth_global_1_x64 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::add(arg0.fee_growth_global_1_x64, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::from_fee_amount(v1, arg0.liquidity));
        };
        0x2::balance::join<T0>(&mut arg0.balance_0, arg1);
        0x2::balance::join<T1>(&mut arg0.balance_1, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_donate(0x2::object::id<Pool<T0, T1>>(arg0), v0, v1, arg0.liquidity);
    }

    public(friend) fun emergency_withdraw_reward<T0, T1, T2>(arg0: &mut Pool<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock, arg3: address) : 0x2::balance::Balance<T2> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg2));
        let (v0, v1, v2, v3, v4) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::emergency_withdraw<T2>(&mut arg0.rewarder, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_reward_emergency_withdrawn(0x2::object::id<Pool<T0, T1>>(arg0), 0x1::type_name::with_defining_ids<T2>(), arg1, v1, v2, v2 - arg1, v3, v4, arg3, 0x2::clock::timestamp_ms(arg2));
        v0
    }

    public(friend) fun emit_initial_deposit_ceiling<T0, T1>(arg0: &Pool<T0, T1>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_deposit_ceiling_updated(0x2::object::id<Pool<T0, T1>>(arg0), 0, 0, arg0.deposit_ceiling_0, arg0.deposit_ceiling_1);
    }

    fun execute_swap<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: SwapParams, arg2: u64) : (SwapResult, u64) {
        let SwapPlan {
            result                  : v0,
            fee_growth_global_0_x64 : v1,
            fee_growth_global_1_x64 : v2,
            protocol_fee            : v3,
            crossings               : v4,
            steps                   : v5,
            liquidity_exhausted     : _,
        } = plan_swap<T0, T1>(arg0, arg1, arg2);
        let v7 = v4;
        let v8 = v0;
        if (!0x1::vector::is_empty<Crossing>(&v7)) {
            let v9 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::growth_globals(&arg0.rewarder);
            0x1::vector::reverse<Crossing>(&mut v7);
            let v10 = 0;
            while (v10 < 0x1::vector::length<Crossing>(&v7)) {
                let v11 = 0x1::vector::pop_back<Crossing>(&mut v7);
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::cross(&mut arg0.ticks, v11.tick, v11.fee_growth_global_0_x64, v11.fee_growth_global_1_x64, &v9);
                v10 = v10 + 1;
            };
            0x1::vector::destroy_empty<Crossing>(v7);
        };
        arg0.fee_growth_global_0_x64 = v1;
        arg0.fee_growth_global_1_x64 = v2;
        if (arg1.zero_for_one) {
            arg0.protocol_fee_owed_0 = arg0.protocol_fee_owed_0 + v3;
        } else {
            arg0.protocol_fee_owed_1 = arg0.protocol_fee_owed_1 + v3;
        };
        arg0.sqrt_price_x64_current = v8.sqrt_price_x64;
        arg0.tick_current = v8.tick;
        arg0.liquidity = v8.liquidity;
        (v8, v5)
    }

    public fun fee_growth_inside<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::check_range(&arg0.ticks, arg1, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::fee_growth_inside(&arg0.ticks, arg1, arg2, arg0.tick_current, arg0.fee_growth_global_0_x64, arg0.fee_growth_global_1_x64)
    }

    public fun fetch_positions<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x1::option::Option<0x2::object::ID>, arg2: u64) : (vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::PositionInfo>, 0x1::option::Option<0x2::object::ID>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::fetch(&arg0.positions, arg1, arg2)
    }

    public fun fetch_ticks<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>, arg2: u64) : (vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::Tick>, 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::fetch(&arg0.ticks, arg1, arg2)
    }

    public(friend) fun fund_rewarder<T0, T1, T2>(arg0: &mut Pool<T0, T1>, arg1: 0x2::balance::Balance<T2>, arg2: &0x2::clock::Clock) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg2));
        let (v0, v1) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::fund<T2>(&mut arg0.rewarder, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_rewarder_funded(0x2::object::id<Pool<T0, T1>>(arg0), 0x1::type_name::with_defining_ids<T2>(), 0x2::balance::value<T2>(&arg1), v0, v1, 0x2::clock::timestamp_ms(arg2));
    }

    public fun has_position<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : bool {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::contains(&arg0.positions, arg1)
    }

    public fun index<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        arg0.index
    }

    public fun liquidity<T0, T1>(arg0: &Pool<T0, T1>) : u128 {
        arg0.liquidity
    }

    public fun liquidity_for_amounts<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: u64, arg4: u64) : u128 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::check_range(&arg0.ticks, arg1, arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::get_liquidity_for_amounts(arg0.sqrt_price_x64_current, arg0.tick_current, arg1, arg2, arg3, arg4)
    }

    public fun max_tick_crossings() : u64 {
        500
    }

    public fun new_swap_params(arg0: u64, arg1: bool, arg2: bool, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64) : SwapParams {
        SwapParams{
            amount               : arg0,
            zero_for_one         : arg1,
            by_amount_in         : arg2,
            sqrt_price_limit_x64 : arg3,
        }
    }

    public(friend) fun open_position<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: &mut 0x2::tx_context::TxContext) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::check_range(&arg0.ticks, arg1, arg2);
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::open<T0, T1>(&mut arg0.positions, 0x2::object::id<Pool<T0, T1>>(arg0), arg1, arg2, arg3);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_open_position(0x2::object::id<Pool<T0, T1>>(arg0), 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(&v0), arg1, arg2);
        v0
    }

    public fun pause_flags<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        arg0.pause_flags
    }

    fun plan_swap<T0, T1>(arg0: &Pool<T0, T1>, arg1: SwapParams, arg2: u64) : SwapPlan {
        assert!(arg1.amount > 0, 13837877057068269590);
        let v0 = arg1.amount;
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        let v4 = arg0.sqrt_price_x64_current;
        let v5 = arg0.tick_current;
        let v6 = v5;
        let v7 = arg0.liquidity;
        let v8 = arg0.fee_growth_global_0_x64;
        let v9 = arg0.fee_growth_global_1_x64;
        let v10 = 0x1::vector::empty<Crossing>();
        let v11 = 0;
        let v12 = if (arg1.zero_for_one) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::next_initialized_below(&arg0.ticks, v5, true)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::next_initialized_above(&arg0.ticks, v5, false)
        };
        let v13 = v12;
        loop {
            let v14 = if (v0 > 0) {
                if (!0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::eq(v4, arg1.sqrt_price_limit_x64)) {
                    if (0x1::vector::length<Crossing>(&v10) < arg2) {
                        0x1::option::is_some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v13)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (v14) {
                v11 = v11 + 1;
                let v15 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(*0x1::option::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v13));
                let (v16, v17, v18, v19) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::swap_math::compute_swap_step(v4, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::swap_math::get_sqrt_price_target(arg1.zero_for_one, v15, arg1.sqrt_price_limit_x64), v7, v0, arg1.by_amount_in, arg0.fee_rate);
                if (arg1.by_amount_in) {
                    v0 = v0 - v17 + v19;
                    v1 = v1 + v18;
                } else {
                    v0 = v0 - v18;
                    let v20 = v1 + v17;
                    v1 = v20 + v19;
                };
                v2 = v2 + v19;
                if (v7 > 0 && v19 > 0) {
                    let v21 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::protocol_fee::share_of(v19, arg0.protocol_fee_rate);
                    v3 = v3 + v21;
                    if (arg1.zero_for_one) {
                        v8 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::add(v8, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::from_fee_amount(v19 - v21, v7));
                    } else {
                        v9 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::add(v9, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::from_fee_amount(v19 - v21, v7));
                    };
                };
                if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::eq(v16, v15)) {
                    let v22 = *0x1::option::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v13);
                    let v23 = Crossing{
                        tick                    : v22,
                        fee_growth_global_0_x64 : v8,
                        fee_growth_global_1_x64 : v9,
                    };
                    0x1::vector::push_back<Crossing>(&mut v10, v23);
                    let (v24, v25) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::borrow_tick_for_swap(&arg0.ticks, v22, arg1.zero_for_one);
                    let v26 = if (arg1.zero_for_one) {
                        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::add_delta(v7, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::neg(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::liquidity_net(v24)))
                    } else {
                        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::add_delta(v7, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::liquidity_net(v24))
                    };
                    v7 = v26;
                    let v27 = if (arg1.zero_for_one) {
                        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::sub(v22, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::positive(1))
                    } else {
                        v22
                    };
                    v6 = v27;
                    v13 = v25;
                } else if (!0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::eq(v16, v4)) {
                    v6 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_tick_at_sqrt_price(v16);
                };
                v4 = v16;
            } else {
                break
            };
        };
        let (v28, v29) = if (arg1.by_amount_in) {
            (arg1.amount - v0, v1)
        } else {
            (v1, arg1.amount - v0)
        };
        let v30 = v0 > 0 && !0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::eq(v4, arg1.sqrt_price_limit_x64);
        let v31 = v30 && 0x1::option::is_none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v13);
        assert!(!v31 || v0 < arg1.amount, 13838159051736154136);
        let v32 = v30 && !v31;
        let v33 = SwapResult{
            amount_in           : v28,
            amount_out          : v29,
            fee_amount          : v2,
            protocol_fee_amount : v3,
            sqrt_price_x64      : v4,
            tick                : v6,
            liquidity           : v7,
            step_limit_reached  : v32,
        };
        SwapPlan{
            result                  : v33,
            fee_growth_global_0_x64 : v8,
            fee_growth_global_1_x64 : v9,
            protocol_fee            : v3,
            crossings               : v10,
            steps                   : v11,
            liquidity_exhausted     : v31,
        }
    }

    public fun position_count<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::count(&arg0.positions)
    }

    public fun position_info<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x2::object::ID) : &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::PositionInfo {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_info(&arg0.positions, arg1)
    }

    public fun protocol_fee_owed<T0, T1>(arg0: &Pool<T0, T1>) : (u64, u64) {
        (arg0.protocol_fee_owed_0, arg0.protocol_fee_owed_1)
    }

    public fun protocol_fee_rate<T0, T1>(arg0: &Pool<T0, T1>) : u8 {
        arg0.protocol_fee_rate
    }

    public fun quote_swap<T0, T1>(arg0: &Pool<T0, T1>, arg1: SwapParams) : SwapResult {
        assert_price_limit<T0, T1>(arg0, &arg1);
        let v0 = plan_swap<T0, T1>(arg0, arg1, 500);
        v0.result
    }

    public(friend) fun raise_deposit_ceiling<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u64, arg2: u64) {
        let v0 = arg0.deposit_ceiling_0;
        let v1 = arg0.deposit_ceiling_1;
        assert!(arg1 >= v0 && arg2 >= v1, 13837592670103601172);
        arg0.deposit_ceiling_0 = arg1;
        arg0.deposit_ceiling_1 = arg2;
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_deposit_ceiling_updated(0x2::object::id<Pool<T0, T1>>(arg0), v0, v1, arg1, arg2);
    }

    public(friend) fun reclaim_unemitted_rewards<T0, T1, T2>(arg0: &mut Pool<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock) : 0x2::balance::Balance<T2> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg2));
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::reclaim_unemitted<T2>(&mut arg0.rewarder, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_rewards_reclaimed(0x2::object::id<Pool<T0, T1>>(arg0), 0x1::type_name::with_defining_ids<T2>(), 0x2::balance::value<T2>(&v0), 0x2::clock::timestamp_ms(arg2));
        v0
    }

    public(friend) fun remove_liquidity<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg2: u128, arg3: bool, arg4: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        let (v0, v1, v2, v3) = settle_position<T0, T1>(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::negative(arg2), arg3, arg4);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::record_withdrawal(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_mut_info<T0, T1>(&mut arg0.positions, arg1), v0, v1);
        let v4 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_info(&arg0.positions, 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1));
        let (v5, v6) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::range(v4);
        let (v7, v8) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::fees_owed(v4);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_remove_liquidity(0x2::object::id<Pool<T0, T1>>(arg0), 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1), v5, v6, arg2, v0, v1, v2, v3, v7, v8, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::liquidity(v4), arg0.liquidity, 0x2::clock::timestamp_ms(arg4));
        (0x2::balance::split<T0>(&mut arg0.balance_0, v0 + v2), 0x2::balance::split<T1>(&mut arg0.balance_1, v1 + v3))
    }

    public fun rewarder<T0, T1>(arg0: &Pool<T0, T1>) : &0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::RewarderManager {
        &arg0.rewarder
    }

    public fun rewarder_count<T0, T1>(arg0: &Pool<T0, T1>) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::count(&arg0.rewarder)
    }

    public fun rewards_growth_inside<T0, T1>(arg0: &Pool<T0, T1>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::check_range(&arg0.ticks, arg1, arg2);
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::growth_globals(&arg0.rewarder);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::rewards_growth_inside(&arg0.ticks, arg1, arg2, arg0.tick_current, &v0)
    }

    public(friend) fun set_protocol_fee_rate<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u8) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::protocol_fee::assert_valid_rate(arg1);
        arg0.protocol_fee_rate = arg1;
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_protocol_fee_rate_updated(0x2::object::id<Pool<T0, T1>>(arg0), arg0.protocol_fee_rate, arg1);
    }

    public(friend) fun set_rewarder_emissions<T0, T1, T2>(arg0: &mut Pool<T0, T1>, arg1: u128, arg2: &0x2::clock::Clock) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg2));
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::index_of_coin<T2>(&arg0.rewarder);
        let v1 = if (0x1::option::is_some<u64>(&v0)) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::emissions_per_ms(&arg0.rewarder, *0x1::option::borrow<u64>(&v0))
        } else {
            0
        };
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::set_emissions<T2>(&mut arg0.rewarder, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_rewarder_emissions_updated(0x2::object::id<Pool<T0, T1>>(arg0), 0x1::type_name::with_defining_ids<T2>(), v1, arg1, 0x2::clock::timestamp_ms(arg2));
    }

    fun settle_position<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &mut 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128, arg3: bool, arg4: &0x2::clock::Clock) : (u64, u64, u64, u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg4));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::assert_belongs_to<T0, T1>(arg1, 0x2::object::id<Pool<T0, T1>>(arg0));
        let (v0, v1) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::range(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_info(&arg0.positions, 0x2::object::id<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::Position<T0, T1>>(arg1)));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::check_range(&arg0.ticks, v0, v1);
        let v2 = arg0.fee_growth_global_0_x64;
        let v3 = arg0.fee_growth_global_1_x64;
        let v4 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::growth_globals(&arg0.rewarder);
        if (!0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::is_zero(arg2)) {
            let v5 = arg0.tick_current;
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::update(&mut arg0.ticks, v0, v5, arg2, false, v2, v3, &v4);
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::update(&mut arg0.ticks, v1, v5, arg2, true, v2, v3, &v4);
        };
        let (v6, v7) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::fee_growth_inside(&arg0.ticks, v0, v1, arg0.tick_current, v2, v3);
        let v8 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::rewards_growth_inside(&arg0.ticks, v0, v1, arg0.tick_current, &v4);
        let v9 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::borrow_mut_info<T0, T1>(&mut arg0.positions, arg1);
        let (_, _) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::update(v9, arg2, v6, v7, &v8);
        let (v12, v13) = if (arg3) {
            (0, 0)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::position::take_fees(v9)
        };
        if (!0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::is_zero(arg2)) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::clear_if_empty(&mut arg0.ticks, v0);
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::clear_if_empty(&mut arg0.ticks, v1);
        };
        let (v14, v15) = if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::is_zero(arg2)) {
            (0, 0)
        } else {
            amounts_for_liquidity<T0, T1>(arg0, v0, v1, arg2)
        };
        (v14, v15, v12, v13)
    }

    public(friend) fun settle_rewards<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: &0x2::clock::Clock) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg1));
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_rewards_settled(0x2::object::id<Pool<T0, T1>>(arg0), arg0.liquidity, 0x2::clock::timestamp_ms(arg1));
    }

    public(friend) fun share<T0, T1>(arg0: Pool<T0, T1>) {
        assert!(arg0.liquidity > 0, 13836747746956869646);
        0x2::transfer::share_object<Pool<T0, T1>>(arg0);
    }

    public fun sqrt_price<T0, T1>(arg0: &Pool<T0, T1>) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64 {
        arg0.sqrt_price_x64_current
    }

    fun stop_reason(arg0: bool, arg1: &SwapResult, arg2: &SwapParams) : u8 {
        if (!arg0) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::stop_completed()
        } else if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::eq(arg1.sqrt_price_x64, arg2.sqrt_price_limit_x64)) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::stop_price_limit()
        } else if (arg1.step_limit_reached) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::stop_step_cap()
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::stop_liquidity_exhausted()
        }
    }

    public fun swap_amount_in(arg0: &SwapResult) : u64 {
        arg0.amount_in
    }

    public fun swap_amount_out(arg0: &SwapResult) : u64 {
        arg0.amount_out
    }

    fun swap_capped<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: 0x2::balance::Balance<T0>, arg2: 0x2::balance::Balance<T1>, arg3: SwapParams, arg4: u64, arg5: &0x2::clock::Clock) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>, SwapResult) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::rewarder::settle(&mut arg0.rewarder, arg0.liquidity, 0x2::clock::timestamp_ms(arg5));
        assert_price_limit<T0, T1>(arg0, &arg3);
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(arg0.sqrt_price_x64_current);
        let (v1, v2) = execute_swap<T0, T1>(arg0, arg3, arg4);
        let v3 = v1;
        if (arg3.zero_for_one) {
            assert!(0x2::balance::value<T0>(&arg1) >= v3.amount_in, 13835343198161141764);
            0x2::balance::join<T0>(&mut arg0.balance_0, 0x2::balance::split<T0>(&mut arg1, v3.amount_in));
            0x2::balance::join<T1>(&mut arg2, 0x2::balance::split<T1>(&mut arg0.balance_1, v3.amount_out));
        } else {
            assert!(0x2::balance::value<T1>(&arg2) >= v3.amount_in, 13835343223930945540);
            0x2::balance::join<T1>(&mut arg0.balance_1, 0x2::balance::split<T1>(&mut arg2, v3.amount_in));
            0x2::balance::join<T0>(&mut arg1, 0x2::balance::split<T0>(&mut arg0.balance_0, v3.amount_out));
        };
        let v4 = arg3.by_amount_in && v3.amount_in < arg3.amount || v3.amount_out < arg3.amount;
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_swap(0x2::object::id<Pool<T0, T1>>(arg0), arg3.zero_for_one, v3.amount_in, v3.amount_out, v3.fee_amount, v3.protocol_fee_amount, v0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(v3.sqrt_price_x64), v3.tick, v3.liquidity, 0x2::balance::value<T0>(&arg0.balance_0), 0x2::balance::value<T1>(&arg0.balance_1), v2, v4, stop_reason(v4, &v3, &arg3), 0x2::clock::timestamp_ms(arg5));
        (arg1, arg2, v3)
    }

    public fun swap_fee_amount(arg0: &SwapResult) : u64 {
        arg0.fee_amount
    }

    public fun swap_liquidity(arg0: &SwapResult) : u128 {
        arg0.liquidity
    }

    public fun swap_protocol_fee_amount(arg0: &SwapResult) : u64 {
        arg0.protocol_fee_amount
    }

    public fun swap_sqrt_price(arg0: &SwapResult) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64 {
        arg0.sqrt_price_x64
    }

    public fun swap_step_limit_reached(arg0: &SwapResult) : bool {
        arg0.step_limit_reached
    }

    public fun swap_tick(arg0: &SwapResult) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        arg0.tick
    }

    public fun tick_current<T0, T1>(arg0: &Pool<T0, T1>) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        arg0.tick_current
    }

    public fun tick_spacing<T0, T1>(arg0: &Pool<T0, T1>) : u32 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick::tick_spacing(&arg0.ticks)
    }

    public(friend) fun unpause<T0, T1>(arg0: &mut Pool<T0, T1>, arg1: u64, arg2: address) {
        let v0 = arg0.pause_flags;
        arg0.pause_flags = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::pause::clear(v0, arg1);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::events::emit_pool_pause_updated(0x2::object::id<Pool<T0, T1>>(arg0), v0, arg0.pause_flags, arg2);
    }

    // decompiled from Move bytecode v7
}

