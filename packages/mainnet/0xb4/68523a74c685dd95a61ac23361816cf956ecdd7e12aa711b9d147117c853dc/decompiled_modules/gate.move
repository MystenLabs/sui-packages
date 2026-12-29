module 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::gate {
    struct SpotGate has copy, drop {
        product: u256,
        exp_biased: u64,
        extra_ppm: u64,
        alive: bool,
    }

    public fun add_clmm(arg0: &mut SpotGate, arg1: u128, arg2: u64, arg3: bool) {
        if (!arg0.alive || arg1 == 0) {
            arg0.alive = false;
            return
        };
        let v0 = (arg1 as u256);
        if (arg3) {
            add_ratio(arg0, v0 * v0, 340282366920938463463374607431768211456, arg2);
        } else {
            add_ratio(arg0, 340282366920938463463374607431768211456, v0 * v0, arg2);
        };
    }

    public fun add_ratio(arg0: &mut SpotGate, arg1: u256, arg2: u256, arg3: u64) {
        let v0 = if (!arg0.alive) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            arg3 >= 1000000
        };
        if (v0) {
            arg0.alive = false;
            return
        };
        let (v1, v2) = norm_msb127(arg1);
        let (v3, v4) = norm_msb127(arg2);
        let v5 = (v1 << 127) / v3;
        let (v6, v7) = if (v5 >= 170141183460469231731687303715884105728) {
            (v5, 0)
        } else {
            (v5 << 1, 1)
        };
        let v8 = arg0.product * v6 >> 127;
        let (v9, v10) = if (v8 >= 340282366920938463463374607431768211456) {
            (v8 >> 1, 1)
        } else {
            (v8, 0)
        };
        let v11 = v9;
        let v12 = v2 + v10;
        let v13 = v4 + v7;
        let v14 = arg0.exp_biased;
        let v15 = if (v12 >= v13) {
            let v16 = v12 - v13;
            if (v14 > 18446744073709551615 - v16) {
                arg0.alive = false;
                return
            };
            v14 + v16
        } else {
            let v17 = v13 - v12;
            if (v14 < v17) {
                arg0.alive = false;
                return
            };
            v14 - v17
        };
        if (arg3 > 0) {
            let v18 = v9 * ((1000000 - arg3) as u256) / (1000000 as u256);
            if (v18 == 0) {
                arg0.alive = false;
                return
            };
            let v19 = 127 - msb_pos(v18);
            if (v15 < (v19 as u64)) {
                arg0.alive = false;
                return
            };
            v11 = v18 << v19;
            v15 = v15 - (v19 as u64);
        };
        arg0.product = v11;
        arg0.exp_biased = v15;
    }

    public fun assert_sqrt_price(arg0: u128, arg1: u128, arg2: bool) {
        if (arg2) {
            assert!(arg0 >= arg1, 12);
        } else {
            assert!(arg0 <= arg1, 12);
        };
    }

    public fun check(arg0: SpotGate) {
        assert!(passes(&arg0), 13);
    }

    public fun exp_biased(arg0: &SpotGate) : u64 {
        arg0.exp_biased
    }

    public fun fresh(arg0: u64, arg1: u64) {
        fresh_with_clock(0x2::clock::borrow(), arg0, arg1);
    }

    public fun fresh_with_clock(arg0: &0x2::clock::Clock, arg1: u64, arg2: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        assert!(v0 <= arg1, 10);
        assert!(arg1 - v0 <= arg2, 11);
    }

    public fun is_alive(arg0: &SpotGate) : bool {
        arg0.alive
    }

    fun msb_pos(arg0: u256) : u8 {
        let v0 = arg0;
        let v1 = 0;
        let v2 = v1;
        if (arg0 >= 340282366920938463463374607431768211456) {
            v0 = arg0 >> 128;
            v2 = v1 + 128;
        };
        if (v0 >= 18446744073709551616) {
            v0 = v0 >> 64;
            v2 = v2 + 64;
        };
        if (v0 >= 4294967296) {
            v0 = v0 >> 32;
            v2 = v2 + 32;
        };
        if (v0 >= 65536) {
            v0 = v0 >> 16;
            v2 = v2 + 16;
        };
        if (v0 >= 256) {
            v0 = v0 >> 8;
            v2 = v2 + 8;
        };
        if (v0 >= 16) {
            v0 = v0 >> 4;
            v2 = v2 + 4;
        };
        if (v0 >= 4) {
            v0 = v0 >> 2;
            v2 = v2 + 2;
        };
        if (v0 >= 2) {
            v2 = v2 + 1;
        };
        v2
    }

    public fun new(arg0: u64) : SpotGate {
        SpotGate{
            product    : 170141183460469231731687303715884105728,
            exp_biased : 1000000,
            extra_ppm  : arg0,
            alive      : true,
        }
    }

    fun norm_msb127(arg0: u256) : (u256, u64) {
        let v0 = msb_pos(arg0);
        let v1 = if (v0 >= 127) {
            arg0 >> v0 - 127
        } else {
            arg0 << 127 - v0
        };
        (v1, (v0 as u64))
    }

    public fun passes(arg0: &SpotGate) : bool {
        if (!arg0.alive || arg0.exp_biased < 1000000) {
            return false
        };
        let v0 = arg0.exp_biased - 1000000;
        if (v0 >= 64) {
            return true
        };
        arg0.extra_ppm == 0 && arg0.product * (1000000 as u256) << (v0 as u8) > (1000000 as u256) + (arg0.extra_ppm as u256) << 127 || arg0.product * (1000000 as u256) << (v0 as u8) >= (1000000 as u256) + (arg0.extra_ppm as u256) << 127
    }

    public fun product(arg0: &SpotGate) : u256 {
        arg0.product
    }

    // decompiled from Move bytecode v7
}

