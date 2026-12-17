module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_list {
    struct TickList<phantom T0: store> has store {
        ticks: 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::SkipList<T0>,
    }

    public fun length<T0: store>(arg0: &TickList<T0>) : u64 {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::length<T0>(&arg0.ticks)
    }

    public fun borrow<T0: store>(arg0: &TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : &T0 {
        assert!(contains<T0>(arg0, arg1), 13835903085803339787);
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::borrow<T0>(&arg0.ticks, score(arg1))
    }

    public fun borrow_mut<T0: store>(arg0: &mut TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : &mut T0 {
        assert!(contains<T0>(arg0, arg1), 13835903124458045451);
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::borrow_mut<T0>(&mut arg0.ticks, score(arg1))
    }

    public fun destroy_empty<T0: drop + store>(arg0: TickList<T0>) {
        let TickList { ticks: v0 } = arg0;
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::destroy_empty<T0>(v0);
    }

    fun ceiling() : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::positive(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick())
    }

    public(friend) fun check_repair_limit(arg0: u64) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_check_limit(arg0);
    }

    public fun contains<T0: store>(arg0: &TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : bool {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::contains<T0>(&arg0.ticks, score(arg1))
    }

    public fun first<T0: store>(arg0: &TickList<T0>) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        let v0 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::head<T0>(&arg0.ticks);
        if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v0)) {
            0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        } else {
            0x1::option::some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(tick_at_score(0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v0)))
        }
    }

    fun floor() : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::negative(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick())
    }

    public fun insert<T0: store>(arg0: &mut TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: T0) {
        let v0 = score(arg1);
        assert!(!0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::contains<T0>(&arg0.ticks, v0), 13835621705315778569);
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::insert<T0>(&mut arg0.ticks, v0, arg2);
    }

    public fun is_above_ceiling(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : bool {
        !0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::is_negative(arg0) && 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::value(arg0) > 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick()
    }

    public fun is_below_floor(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : bool {
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::is_negative(arg0) && 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::value(arg0) > 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick()
    }

    public fun is_empty<T0: store>(arg0: &TickList<T0>) : bool {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::is_empty<T0>(&arg0.ticks)
    }

    public fun last<T0: store>(arg0: &TickList<T0>) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        let v0 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::tail<T0>(&arg0.ticks);
        if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v0)) {
            0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        } else {
            0x1::option::some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(tick_at_score(0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v0)))
        }
    }

    public fun neighbor<T0: store>(arg0: &TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: bool) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        assert!(contains<T0>(arg0, arg1), 13835903553954775051);
        let v0 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_checked_neighbor<T0>(&arg0.ticks, score(arg1), arg2);
        if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v0)) {
            0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        } else {
            0x1::option::some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(tick_at_score(0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v0)))
        }
    }

    public fun new<T0: store>(arg0: u32, arg1: &mut 0x2::tx_context::TxContext) : TickList<T0> {
        assert!(arg0 > 0, 13836184354621751309);
        let v0 = (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick() as u64);
        let v1 = (arg0 as u64);
        let v2 = v0 / v1 * v1;
        let v3 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::new<T0>(16, 2, 0, arg1);
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_begin<T0>(&mut v3, v0 - v2, v0 + v2, v1);
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_finalize<T0>(&mut v3);
        TickList<T0>{ticks: v3}
    }

    public fun next_above<T0: store>(arg0: &TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: bool) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        if (is_above_ceiling(arg1)) {
            return 0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        };
        let (v0, v1) = if (is_below_floor(arg1)) {
            (floor(), true)
        } else {
            (arg1, arg2)
        };
        let v2 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::find_next<T0>(&arg0.ticks, score(v0), v1);
        if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v2)) {
            0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        } else {
            0x1::option::some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(tick_at_score(0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v2)))
        }
    }

    public fun next_below<T0: store>(arg0: &TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: bool) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        if (is_below_floor(arg1)) {
            return 0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        };
        let (v0, v1) = if (is_above_ceiling(arg1)) {
            (ceiling(), true)
        } else {
            (arg1, arg2)
        };
        let v2 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::find_prev<T0>(&arg0.ticks, score(v0), v1);
        if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v2)) {
            0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        } else {
            0x1::option::some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(tick_at_score(0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v2)))
        }
    }

    public fun remove<T0: store>(arg0: &mut TickList<T0>, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : T0 {
        assert!(contains<T0>(arg0, arg1), 13835903218947325963);
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::remove<T0>(&mut arg0.ticks, score(arg1))
    }

    public(friend) fun repair_begin<T0: store>(arg0: &mut TickList<T0>) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_repair_begin<T0>(&mut arg0.ticks);
    }

    public(friend) fun repair_build_step<T0: store>(arg0: &mut TickList<T0>) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_build_step<T0>(&mut arg0.ticks);
    }

    public(friend) fun repair_clear<T0: store>(arg0: &mut TickList<T0>, arg1: u64) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_repair_clear_batch<T0>(&mut arg0.ticks, arg1);
    }

    public(friend) fun repair_clear_finish<T0: store>(arg0: &mut TickList<T0>) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_repair_clear_finish<T0>(&mut arg0.ticks);
    }

    public(friend) fun repair_cursor<T0: store>(arg0: &TickList<T0>) : 0x1::option::Option<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32> {
        let v0 = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_cursor<T0>(&arg0.ticks);
        if (0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::is_none(&v0)) {
            0x1::option::none<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>()
        } else {
            0x1::option::some<0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32>(tick_at_score(0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::option_u64::borrow(&v0)))
        }
    }

    public(friend) fun repair_finalize<T0: store>(arg0: &mut TickList<T0>) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_repair_finalize<T0>(&mut arg0.ticks);
    }

    public(friend) fun repair_restart<T0: store>(arg0: &mut TickList<T0>) {
        0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_repair_restart<T0>(&mut arg0.ticks);
    }

    public fun repair_status<T0: store>(arg0: &TickList<T0>) : (u8, u64, u64, bool) {
        let (v0, v1, v2, _, _, _) = 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_status<T0>(&arg0.ticks);
        let v6 = v0 == 4 && 0xbe21a06129308e0495431d12286127897aff07a8ade3970495a4404d97f9eaaa::skip_list::bitmap_cleanup_done<T0>(&arg0.ticks);
        (v0, v1, v2, v6)
    }

    public fun score(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32) : u64 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::value(arg0);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick();
        assert!(v0 <= v1, 13835058300095561733);
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::is_negative(arg0)) {
            ((v1 - v0) as u64)
        } else {
            ((v1 + v0) as u64)
        }
    }

    public fun tick_at_score(arg0: u64) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::max_tick();
        assert!(arg0 <= (v0 as u64) * 2, 13835339835201945607);
        if (arg0 >= (v0 as u64)) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::positive(((arg0 - (v0 as u64)) as u32))
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::negative((((v0 as u64) - arg0) as u32))
        }
    }

    // decompiled from Move bytecode v7
}

