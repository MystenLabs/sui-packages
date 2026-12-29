module 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb {
    struct Curve has copy, drop {
        a: u256,
        b: u256,
        c: u256,
    }

    struct Probe has drop {
        best_amount: u64,
        best_net: u64,
        gas_floor_base: u64,
        deep_price_scaled: u128,
    }

    public fun add_u64(arg0: u64, arg1: u64) : u64 {
        arg0 + arg1
    }

    public fun begin(arg0: u64, arg1: u128) : Probe {
        Probe{
            best_amount       : 0,
            best_net          : 0,
            gas_floor_base    : arg0,
            deep_price_scaled : arg1,
        }
    }

    public fun compose(arg0: Curve, arg1: Curve) : Curve {
        let v0 = if (arg0.a == 0) {
            true
        } else if (arg0.b == 0) {
            true
        } else if (arg1.a == 0) {
            true
        } else {
            arg1.b == 0
        };
        if (v0) {
            return dead_curve()
        };
        normalize_curve(arg1.a * arg0.a, arg1.b * arg0.b, arg1.b * arg0.c + arg1.c * arg0.a)
    }

    public fun curve_clmm(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : Curve {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 >= 1000000
        };
        if (v0) {
            return dead_curve()
        };
        let v1 = (arg0 as u256);
        let v2 = (arg1 as u256);
        let v3 = (v2 << 96) / v1;
        let v4 = v2 * v1 >> 32;
        if (v3 == 0 || v4 == 0) {
            return dead_curve()
        };
        let v5 = ((1000000 - arg2) as u256);
        let (v6, v7) = if (arg3) {
            (v3, v4)
        } else {
            (v4, v3)
        };
        normalize_curve(v7 * v5, v6 * (1000000 as u256), v5 << 32)
    }

    public fun curve_clmm_checked(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: bool) : Curve {
        if (arg4) {
            dead_curve()
        } else {
            curve_clmm(arg0, arg1, arg2, arg3)
        }
    }

    public fun curve_cp(arg0: u64, arg1: u64, arg2: u64, arg3: bool) : Curve {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 >= 1000000
        };
        if (v0) {
            return dead_curve()
        };
        let v1 = ((1000000 - arg2) as u256);
        let (v2, v3) = if (arg3) {
            ((arg0 as u256), (arg1 as u256))
        } else {
            ((arg1 as u256), (arg0 as u256))
        };
        normalize_curve((v3 << 32) * v1, (v2 << 32) * (1000000 as u256), v1 << 32)
    }

    public fun curve_linear(arg0: u128, arg1: u128) : Curve {
        if (arg0 == 0 || arg1 == 0) {
            return dead_curve()
        };
        normalize_curve((arg0 as u256), (arg1 as u256), 0)
    }

    public(friend) fun curve_parts(arg0: &Curve) : (u256, u256, u256) {
        (arg0.a, arg0.b, arg0.c)
    }

    fun dead_curve() : Curve {
        Curve{
            a : 0,
            b : 0,
            c : 0,
        }
    }

    public(friend) fun deep_cost(arg0: u64, arg1: u128) : u256 {
        deep_cost_in_base(arg0, arg1)
    }

    fun deep_cost_in_base(arg0: u64, arg1: u128) : u256 {
        if (arg0 == 0 || arg1 == 0) {
            0
        } else {
            let v1 = 10 * 1000000000;
            ((arg0 as u256) * (arg1 as u256) * 11 + v1 - 1) / v1
        }
    }

    public fun eval_curve(arg0: Curve, arg1: u64) : u64 {
        let v0 = if (arg0.a == 0) {
            true
        } else if (arg0.b == 0) {
            true
        } else {
            arg1 == 0
        };
        if (v0) {
            return 0
        };
        let v1 = (arg1 as u256);
        let v2 = arg0.a * v1 / (arg0.b + arg0.c * v1);
        if (v2 > 18446744073709551615) {
            0
        } else {
            (v2 as u64)
        }
    }

    public fun finish(arg0: Probe) : u64 {
        assert!(arg0.best_amount > 0, 1);
        arg0.best_amount
    }

    public(friend) fun isqrt(arg0: u256) : u256 {
        isqrt_u256(arg0)
    }

    fun isqrt_u256(arg0: u256) : u256 {
        if (arg0 < 2) {
            return arg0
        };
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
        let v3 = (v2 as u16) / 2 + 1;
        let v4 = if (v3 >= 128) {
            340282366920938463463374607431768211456
        } else {
            1 << (v3 as u8)
        };
        let v5 = v4;
        loop {
            v5 = v5 + arg0 / v5 >> 1;
            if (v5 >= v4) {
                break
            };
        };
        v4
    }

    fun normalize_curve(arg0: u256, arg1: u256, arg2: u256) : Curve {
        if (arg0 == 0 || arg1 == 0) {
            return dead_curve()
        };
        let v0 = arg2 > 0;
        let v1 = arg0 | arg1 | arg2;
        while (v1 >= 43556142965880123323311949751266331066368) {
            arg0 = arg0 >> 16;
            arg1 = arg1 >> 16;
            arg2 = arg2 >> 16;
            v1 = v1 >> 16;
        };
        if (v1 >= 170141183460469231731687303715884105728) {
            arg0 = arg0 >> 8;
            arg1 = arg1 >> 8;
            arg2 = arg2 >> 8;
            v1 = v1 >> 8;
        };
        if (v1 >= 10633823966279326983230456482242756608) {
            arg0 = arg0 >> 4;
            arg1 = arg1 >> 4;
            arg2 = arg2 >> 4;
            v1 = v1 >> 4;
        };
        if (v1 >= 2658455991569831745807614120560689152) {
            arg0 = arg0 >> 2;
            arg1 = arg1 >> 2;
            arg2 = arg2 >> 2;
            v1 = v1 >> 2;
        };
        if (v1 >= 1329227995784915872903807060280344576) {
            arg0 = arg0 >> 1;
            arg1 = arg1 >> 1;
            arg2 = arg2 >> 1;
        };
        if (arg0 == 0 || arg1 == 0) {
            return dead_curve()
        };
        if (v0 && arg2 == 0) {
            arg2 = 1;
        };
        Curve{
            a : arg0,
            b : arg1,
            c : arg2,
        }
    }

    public(friend) fun normalize_parts(arg0: u256, arg1: u256, arg2: u256) : Curve {
        normalize_curve(arg0, arg1, arg2)
    }

    public fun quote_linear(arg0: u64, arg1: u128, arg2: u128) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 == 0
        };
        if (v0) {
            0
        } else {
            let v2 = (arg0 as u256) * (arg1 as u256) / (arg2 as u256);
            if (v2 > 18446744073709551615) {
                0
            } else {
                (v2 as u64)
            }
        }
    }

    public fun record(arg0: &mut Probe, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: bool) {
        if (arg5 || arg1 == 0) {
            return
        };
        let v0 = (arg2 as u256) + (arg3 as u256);
        if (v0 <= (arg1 as u256)) {
            return
        };
        let v1 = v0 - (arg1 as u256);
        let v2 = (arg0.gas_floor_base as u256) + deep_cost_in_base(arg4, arg0.deep_price_scaled);
        if (v1 > v2) {
            let v3 = v1 - v2;
            let v4 = if (v3 > 18446744073709551615) {
                (18446744073709551615 as u64)
            } else {
                (v3 as u64)
            };
            if (v4 > arg0.best_net) {
                arg0.best_net = v4;
                arg0.best_amount = arg1;
            };
        };
    }

    public fun settle<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: u128, arg4: address) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 > 0 && (v0 as u256) >= (arg1 as u256) + deep_cost_in_base(arg2, arg3), 2);
        0x2::balance::send_funds<T0>(arg0, arg4);
    }

    public fun solve_optimal(arg0: Curve, arg1: u64, arg2: u64) : u64 {
        let v0 = solve_optimal_or_zero(arg0, arg1, arg2);
        assert!(v0 > 0, 1);
        v0
    }

    public fun solve_optimal_or_zero(arg0: Curve, arg1: u64, arg2: u64) : u64 {
        let v0 = if (arg0.a <= arg0.b) {
            true
        } else if (arg0.b == 0) {
            true
        } else {
            arg1 == 0
        };
        if (v0) {
            return 0
        };
        let v1 = (arg1 as u256);
        let v2 = if (arg0.c == 0) {
            v1
        } else {
            let v3 = isqrt_u256(arg0.a * arg0.b);
            if (v3 <= arg0.b) {
                return 0
            };
            let v4 = (v3 - arg0.b) / arg0.c;
            if (v4 > v1) {
                v1
            } else {
                v4
            }
        };
        if (v2 == 0) {
            return 0
        };
        let v5 = arg0.a * v2 / (arg0.b + arg0.c * v2);
        if (v5 <= v2 || v5 - v2 < (arg2 as u256)) {
            return 0
        };
        (v2 as u64)
    }

    public fun step(arg0: u64, arg1: bool, arg2: u64, arg3: bool, arg4: bool) : (u64, bool) {
        let v0 = if (arg4) {
            true
        } else if (arg1) {
            true
        } else if (arg0 == 0) {
            true
        } else {
            arg3 && arg2 > 0
        };
        let v1 = if (arg0 == 0) {
            1
        } else {
            arg0
        };
        (v1, v0)
    }

    public fun to_u128(arg0: u64) : u128 {
        (arg0 as u128)
    }

    // decompiled from Move bytecode v7
}

