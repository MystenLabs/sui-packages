module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_index {
    struct TickIndex<phantom T0: store> has store {
        top: u256,
        mid: 0x2::table::Table<u64, u256>,
        low: 0x2::table::Table<u64, u256>,
        values: 0x2::table::Table<u64, T0>,
    }

    public(friend) fun length<T0: store>(arg0: &TickIndex<T0>) : u64 {
        0x2::table::length<u64, T0>(&arg0.values)
    }

    public fun borrow<T0: store>(arg0: &TickIndex<T0>, arg1: u64) : &T0 {
        assert!(0x2::table::contains<u64, T0>(&arg0.values, arg1), 934862304673206990);
        0x2::table::borrow<u64, T0>(&arg0.values, arg1)
    }

    public(friend) fun borrow_mut<T0: store>(arg0: &mut TickIndex<T0>, arg1: u64) : &mut T0 {
        assert!(0x2::table::contains<u64, T0>(&arg0.values, arg1), 934862304673206990);
        0x2::table::borrow_mut<u64, T0>(&mut arg0.values, arg1)
    }

    public fun contains<T0: store>(arg0: &TickIndex<T0>, arg1: u64) : bool {
        0x2::table::contains<u64, T0>(&arg0.values, arg1)
    }

    public(friend) fun new<T0: store>(arg0: &mut 0x2::tx_context::TxContext) : TickIndex<T0> {
        TickIndex<T0>{
            top    : 0,
            mid    : 0x2::table::new<u64, u256>(arg0),
            low    : 0x2::table::new<u64, u256>(arg0),
            values : 0x2::table::new<u64, T0>(arg0),
        }
    }

    public(friend) fun remove<T0: store>(arg0: &mut TickIndex<T0>, arg1: u64) : T0 {
        assert!(0x2::table::contains<u64, T0>(&arg0.values, arg1), 934862304673206990);
        let v0 = arg1 >> 8;
        let v1 = arg1 >> 16;
        let v2 = &mut arg0.low;
        let v3 = if (clear_bit(v2, v0, ((arg1 & 255) as u8))) {
            let v4 = &mut arg0.mid;
            clear_bit(v4, v1, ((v0 & 255) as u8))
        } else {
            false
        };
        if (v3) {
            arg0.top = arg0.top & (115792089237316195423570985008687907853269984665640564039457584007913129639935 ^ 1 << (v1 as u8));
        };
        0x2::table::remove<u64, T0>(&mut arg0.values, arg1)
    }

    fun clear_bit(arg0: &mut 0x2::table::Table<u64, u256>, arg1: u64, arg2: u8) : bool {
        let v0 = 0x2::table::borrow_mut<u64, u256>(arg0, arg1);
        *v0 = *v0 & (115792089237316195423570985008687907853269984665640564039457584007913129639935 ^ 1 << arg2);
        if (*v0 != 0) {
            return false
        };
        0x2::table::remove<u64, u256>(arg0, arg1);
        true
    }

    public fun find_next<T0: store>(arg0: &TickIndex<T0>, arg1: u64, arg2: bool) : 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::OptionU64 {
        if (arg1 > 16777215) {
            0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::none()
        } else {
            next_at<T0>(arg0, arg1, arg2)
        }
    }

    public fun find_prev<T0: store>(arg0: &TickIndex<T0>, arg1: u64, arg2: bool) : 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::OptionU64 {
        if (arg1 > 16777215) {
            prev_at<T0>(arg0, 16777215, true)
        } else {
            prev_at<T0>(arg0, arg1, arg2)
        }
    }

    fun first_in_low<T0: store>(arg0: &TickIndex<T0>, arg1: u64) : u64 {
        arg1 << 8 | (lowest_bit(*0x2::table::borrow<u64, u256>(&arg0.low, arg1)) as u64)
    }

    public fun head<T0: store>(arg0: &TickIndex<T0>) : 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::OptionU64 {
        next_at<T0>(arg0, 0, true)
    }

    fun highest_bit(arg0: u256) : u8 {
        let v0 = 128;
        let v1 = 0;
        while (v0 > 0) {
            if (arg0 >> v0 != 0) {
                arg0 = arg0 >> v0;
                v1 = v1 + v0;
            };
            v0 = v0 / 2;
        };
        v1
    }

    public(friend) fun insert<T0: store>(arg0: &mut TickIndex<T0>, arg1: u64, arg2: T0) {
        assert!(arg1 <= 16777215, 934862304673206988);
        assert!(!0x2::table::contains<u64, T0>(&arg0.values, arg1), 934862304673206989);
        0x2::table::add<u64, T0>(&mut arg0.values, arg1, arg2);
        let v0 = arg1 >> 8;
        let v1 = arg1 >> 16;
        let v2 = &mut arg0.low;
        or_bit(v2, v0, ((arg1 & 255) as u8));
        let v3 = &mut arg0.mid;
        or_bit(v3, v1, ((v0 & 255) as u8));
        arg0.top = arg0.top | 1 << (v1 as u8);
    }

    fun last_in_low<T0: store>(arg0: &TickIndex<T0>, arg1: u64) : u64 {
        arg1 << 8 | (highest_bit(*0x2::table::borrow<u64, u256>(&arg0.low, arg1)) as u64)
    }

    fun lowest_bit(arg0: u256) : u8 {
        let v0 = 128;
        let v1 = 0;
        while (v0 > 0) {
            if (arg0 & (1 << v0) - 1 == 0) {
                arg0 = arg0 >> v0;
                v1 = v1 + v0;
            };
            v0 = v0 / 2;
        };
        v1
    }

    fun next_at<T0: store>(arg0: &TickIndex<T0>, arg1: u64, arg2: bool) : 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::OptionU64 {
        if (!arg2 && arg1 >= 16777215) {
            return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::none()
        };
        let v0 = if (arg2) {
            arg1
        } else {
            arg1 + 1
        };
        let v1 = v0 >> 8;
        let v2 = v0 >> 16;
        if (0x2::table::contains<u64, u256>(&arg0.low, v1)) {
            let v3 = *0x2::table::borrow<u64, u256>(&arg0.low, v1) >> ((v0 & 255) as u8);
            if (v3 != 0) {
                return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::some(v0 + (lowest_bit(v3) as u64))
            };
        };
        let v4 = v1 & 255;
        if (v4 < 255 && 0x2::table::contains<u64, u256>(&arg0.mid, v2)) {
            let v5 = *0x2::table::borrow<u64, u256>(&arg0.mid, v2) >> ((v4 + 1) as u8);
            if (v5 != 0) {
                return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::some(first_in_low<T0>(arg0, v2 << 8 | v4 + 1 + (lowest_bit(v5) as u64)))
            };
        };
        if (v2 < 255) {
            let v6 = arg0.top >> ((v2 + 1) as u8);
            if (v6 != 0) {
                let v7 = v2 + 1 + (lowest_bit(v6) as u64);
                return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::some(first_in_low<T0>(arg0, v7 << 8 | (lowest_bit(*0x2::table::borrow<u64, u256>(&arg0.mid, v7)) as u64)))
            };
        };
        0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::none()
    }

    fun or_bit(arg0: &mut 0x2::table::Table<u64, u256>, arg1: u64, arg2: u8) {
        if (0x2::table::contains<u64, u256>(arg0, arg1)) {
            let v0 = 0x2::table::borrow_mut<u64, u256>(arg0, arg1);
            *v0 = *v0 | 1 << arg2;
        } else {
            0x2::table::add<u64, u256>(arg0, arg1, 1 << arg2);
        };
    }

    fun prev_at<T0: store>(arg0: &TickIndex<T0>, arg1: u64, arg2: bool) : 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::OptionU64 {
        if (!arg2 && arg1 == 0) {
            return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::none()
        };
        let v0 = if (arg2) {
            arg1
        } else {
            arg1 - 1
        };
        let v1 = v0 >> 8;
        let v2 = v0 >> 16;
        if (0x2::table::contains<u64, u256>(&arg0.low, v1)) {
            let v3 = *0x2::table::borrow<u64, u256>(&arg0.low, v1) & up_to(((v0 & 255) as u8));
            if (v3 != 0) {
                return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::some(v1 << 8 | (highest_bit(v3) as u64))
            };
        };
        let v4 = v1 & 255;
        if (v4 > 0 && 0x2::table::contains<u64, u256>(&arg0.mid, v2)) {
            let v5 = *0x2::table::borrow<u64, u256>(&arg0.mid, v2) & up_to(((v4 - 1) as u8));
            if (v5 != 0) {
                return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::some(last_in_low<T0>(arg0, v2 << 8 | (highest_bit(v5) as u64)))
            };
        };
        if (v2 > 0) {
            let v6 = arg0.top & up_to(((v2 - 1) as u8));
            if (v6 != 0) {
                let v7 = (highest_bit(v6) as u64);
                return 0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::some(last_in_low<T0>(arg0, v7 << 8 | (highest_bit(*0x2::table::borrow<u64, u256>(&arg0.mid, v7)) as u64)))
            };
        };
        0x3b3ad1c1f5aef9856bd302c9947dd210798865b4d4f54efb524ec00123931a8a::option_u64::none()
    }

    fun up_to(arg0: u8) : u256 {
        if (arg0 == 255) {
            115792089237316195423570985008687907853269984665640564039457584007913129639935
        } else {
            (1 << arg0 + 1) - 1
        }
    }

    // decompiled from Move bytecode v7
}

