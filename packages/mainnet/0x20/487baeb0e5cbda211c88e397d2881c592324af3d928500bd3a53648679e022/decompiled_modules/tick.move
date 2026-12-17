module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick {
    struct TickManager has store {
        tick_spacing: u32,
        ticks: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::TickList<Tick>,
    }

    struct Tick has copy, drop, store {
        index: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32,
        liquidity_gross: u128,
        liquidity_net: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128,
        fee_growth_outside_0_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        fee_growth_outside_1_x64: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth,
        rewards_growth_outside: vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>,
    }

    fun borrow_checked(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : &Tick {
        let v0 = borrow_tick(arg0, arg1);
        assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::eq(v0.index, arg1), 13837028865451360271);
        v0
    }

    public fun borrow_tick(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : &Tick {
        assert!(is_initialized(arg0, arg1), 13836184410456064009);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::borrow<Tick>(&arg0.ticks, arg1)
    }

    public(friend) fun borrow_tick_for_swap(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: bool) : (&Tick, 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>) {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::neighbor<Tick>(&arg0.ticks, arg1, !arg2);
        if (0x1::option::is_some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v0)) {
            borrow_checked(arg0, *0x1::option::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v0));
        };
        (borrow_checked(arg0, arg1), v0)
    }

    public fun check_range(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) {
        assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg1, arg2), 13835058879915884545);
        check_tick(arg0, arg1);
        check_tick(arg0, arg2);
    }

    public fun check_tick(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) {
        assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::value(arg1) <= 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick(), 13835340316238020611);
        assert!(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::value(arg1) % arg0.tick_spacing == 0, 13835621795509829637);
    }

    public(friend) fun clear_if_empty(arg0: &mut TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) {
        if (!is_initialized(arg0, arg1)) {
            return
        };
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::borrow<Tick>(&arg0.ticks, arg1).liquidity_gross == 0) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::remove<Tick>(&mut arg0.ticks, arg1);
        };
    }

    public(friend) fun cross(arg0: &mut TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg4: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128 {
        assert!(is_initialized(arg0, arg1), 13836185299514294281);
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::borrow_mut<Tick>(&mut arg0.ticks, arg1);
        v0.fee_growth_outside_0_x64 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(arg2, v0.fee_growth_outside_0_x64);
        v0.fee_growth_outside_1_x64 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(arg3, v0.fee_growth_outside_1_x64);
        let v1 = 0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg4);
        while (0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&v0.rewards_growth_outside) < v1) {
            0x1::vector::push_back<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut v0.rewards_growth_outside, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero());
        };
        let v2 = 0;
        while (v2 < v1) {
            *0x1::vector::borrow_mut<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut v0.rewards_growth_outside, v2) = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(*0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg4, v2), *0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&v0.rewards_growth_outside, v2));
            v2 = v2 + 1;
        };
        v0.liquidity_net
    }

    public(friend) fun fee_growth_inside(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg5: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth) {
        let (v0, v1) = outside_or_zero(arg0, arg1);
        let (v2, v3) = outside_or_zero(arg0, arg2);
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg3, arg1)) {
            (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(v0, v2), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(v1, v3))
        } else if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::gte(arg3, arg2)) {
            (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(v2, v0), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(v3, v1))
        } else {
            (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(arg4, v0), v2), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(arg5, v1), v3))
        }
    }

    public fun fee_growth_outside_0(arg0: &Tick) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth {
        arg0.fee_growth_outside_0_x64
    }

    public fun fee_growth_outside_1(arg0: &Tick) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth {
        arg0.fee_growth_outside_1_x64
    }

    public fun fetch(arg0: &TickManager, arg1: 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>, arg2: u64) : (vector<Tick>, 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>) {
        assert!(arg2 <= 100, 13836748962432548877);
        let v0 = if (0x1::option::is_some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&arg1)) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::next_above<Tick>(&arg0.ticks, *0x1::option::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&arg1), true)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::first<Tick>(&arg0.ticks)
        };
        let v1 = v0;
        let v2 = 0x1::vector::empty<Tick>();
        while (0x1::option::is_some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v1) && 0x1::vector::length<Tick>(&v2) < arg2) {
            let v3 = *0x1::option::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v1);
            0x1::vector::push_back<Tick>(&mut v2, *borrow_checked(arg0, v3));
            v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::neighbor<Tick>(&arg0.ticks, v3, true);
        };
        (v2, v1)
    }

    fun growth_at(arg0: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>, arg1: u64) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth {
        if (arg1 < 0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg0)) {
            *0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg0, arg1)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero()
        }
    }

    public fun index(arg0: &Tick) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        arg0.index
    }

    public fun initialized_count(arg0: &TickManager) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::length<Tick>(&arg0.ticks)
    }

    public fun is_initialized(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : bool {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::contains<Tick>(&arg0.ticks, arg1)
    }

    public fun liquidity_gross(arg0: &Tick) : u128 {
        arg0.liquidity_gross
    }

    public fun liquidity_net(arg0: &Tick) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128 {
        arg0.liquidity_net
    }

    public fun max_fetch_limit() : u64 {
        100
    }

    public fun max_liquidity_per_tick(arg0: u32) : u128 {
        assert!(arg0 > 0, 13836466297749766155);
        340282366920938463463374607431768211455 / (((0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick() / arg0) as u128) * 2 + 1)
    }

    public(friend) fun new(arg0: u32, arg1: &mut 0x2::tx_context::TxContext) : TickManager {
        assert!(arg0 > 0, 13836465730814083083);
        TickManager{
            tick_spacing : arg0,
            ticks        : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::new<Tick>(arg0, arg1),
        }
    }

    public(friend) fun next_initialized_above(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: bool) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::next_above<Tick>(&arg0.ticks, arg1, arg2)
    }

    public(friend) fun next_initialized_below(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: bool) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::next_below<Tick>(&arg0.ticks, arg1, arg2)
    }

    fun outside_or_zero(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth) {
        if (is_initialized(arg0, arg1)) {
            let v2 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::borrow<Tick>(&arg0.ticks, arg1);
            (v2.fee_growth_outside_0_x64, v2.fee_growth_outside_1_x64)
        } else {
            (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero())
        }
    }

    public(friend) fun repair_begin(arg0: &mut TickManager) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_begin<Tick>(&mut arg0.ticks);
    }

    public(friend) fun repair_build(arg0: &mut TickManager, arg1: u64) : u64 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::check_repair_limit(arg1);
        let v0 = 0;
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_cursor<Tick>(&arg0.ticks);
        while (v0 < arg1 && 0x1::option::is_some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v1)) {
            borrow_checked(arg0, *0x1::option::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(&v1));
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_build_step<Tick>(&mut arg0.ticks);
            v0 = v0 + 1;
            v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_cursor<Tick>(&arg0.ticks);
        };
        v0
    }

    public(friend) fun repair_clear(arg0: &mut TickManager, arg1: u64) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_clear<Tick>(&mut arg0.ticks, arg1);
    }

    public(friend) fun repair_clear_finish(arg0: &mut TickManager) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_clear_finish<Tick>(&mut arg0.ticks);
    }

    public(friend) fun repair_finalize(arg0: &mut TickManager) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_finalize<Tick>(&mut arg0.ticks);
    }

    public(friend) fun repair_restart(arg0: &mut TickManager) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_restart<Tick>(&mut arg0.ticks);
    }

    public fun repair_status(arg0: &TickManager) : (u8, u64, u64, bool) {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::repair_status<Tick>(&arg0.ticks)
    }

    public(friend) fun rewards_growth_inside(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>) : vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth> {
        let v0 = rewards_outside_or_empty(arg0, arg1);
        let v1 = rewards_outside_or_empty(arg0, arg2);
        let v2 = 0x1::vector::empty<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>();
        let v3 = 0;
        while (v3 < 0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg4)) {
            let v4 = if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg3, arg1)) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(growth_at(&v0, v3), growth_at(&v1, v3))
            } else if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::gte(arg3, arg2)) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(growth_at(&v1, v3), growth_at(&v0, v3))
            } else {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::sub(*0x1::vector::borrow<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg4, v3), growth_at(&v0, v3)), growth_at(&v1, v3))
            };
            0x1::vector::push_back<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut v2, v4);
            v3 = v3 + 1;
        };
        v2
    }

    public fun rewards_growth_outside(arg0: &Tick) : vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth> {
        arg0.rewards_growth_outside
    }

    fun rewards_outside_or_empty(arg0: &TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth> {
        if (is_initialized(arg0, arg1)) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::borrow<Tick>(&arg0.ticks, arg1).rewards_growth_outside
        } else {
            0x1::vector::empty<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>()
        }
    }

    public fun tick_spacing(arg0: &TickManager) : u32 {
        arg0.tick_spacing
    }

    public(friend) fun update(arg0: &mut TickManager, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128, arg4: bool, arg5: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg6: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth, arg7: &vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>) {
        check_tick(arg0, arg1);
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::is_zero(arg3)) {
            return
        };
        if (!is_initialized(arg0, arg1)) {
            let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::add_delta(0, arg3);
            assert!(v0 <= max_liquidity_per_tick(arg0.tick_spacing), 13835903506709872647);
            let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lte(arg1, arg2);
            let (v2, v3) = if (v1) {
                (arg5, arg6)
            } else {
                (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero(), 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero())
            };
            let v4 = if (v1) {
                *arg7
            } else {
                zeros(0x1::vector::length<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(arg7))
            };
            let v5 = if (arg4) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::sub(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::zero(), arg3)
            } else {
                arg3
            };
            let v6 = Tick{
                index                    : arg1,
                liquidity_gross          : v0,
                liquidity_net            : v5,
                fee_growth_outside_0_x64 : v2,
                fee_growth_outside_1_x64 : v3,
                rewards_growth_outside   : v4,
            };
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::insert<Tick>(&mut arg0.ticks, arg1, v6);
            return
        };
        let v7 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list::borrow_mut<Tick>(&mut arg0.ticks, arg1);
        let v8 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math::add_delta(v7.liquidity_gross, arg3);
        assert!(v8 <= max_liquidity_per_tick(arg0.tick_spacing), 13835903657033728007);
        v7.liquidity_gross = v8;
        let v9 = if (arg4) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::sub(v7.liquidity_net, arg3)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::add(v7.liquidity_net, arg3)
        };
        v7.liquidity_net = v9;
    }

    fun zeros(arg0: u64) : vector<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth> {
        let v0 = 0x1::vector::empty<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>();
        let v1 = 0;
        while (v1 < arg0) {
            0x1::vector::push_back<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::FeeGrowth>(&mut v0, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::fee_growth::zero());
            v1 = v1 + 1;
        };
        v0
    }

    // decompiled from Move bytecode v7
}

