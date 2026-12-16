module 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::clmm_math {
    fun assert_sqrt_price_in_range(arg0: u128) {
        if (arg0 > 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price()) {
            abort 96347352375645
        };
        if (arg0 < 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::min_sqrt_price()) {
            abort 97456203672334
        };
    }

    public fun compute_swap_step(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: u64, arg5: bool, arg6: bool) : (u64, u64, u128, u64) {
        assert!(arg4 < fee_rate_denominator(), 946024032672340264);
        if (arg5) {
            assert!(arg0 >= arg1, 934623412160325623);
        } else {
            assert!(arg0 <= arg1, 934623412160325623);
        };
        if (arg2 == 0 || arg0 == arg1) {
            return (0, 0, arg1, 0)
        };
        if (arg3 == 0) {
            return (0, 0, arg0, 0)
        };
        let (v0, v1, v2, v3) = if (arg6) {
            let v4 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u64::mul_div_floor(arg3, fee_rate_denominator() - arg4, fee_rate_denominator());
            let v5 = v4;
            if (arg4 > 0 && v4 == arg3) {
                v5 = v4 - 1;
            };
            let v6 = get_delta_up_from_input(arg0, arg1, arg2, arg5);
            let (v7, v8, v9) = if (v6 > (v5 as u256)) {
                (v5, arg3 - v5, get_next_sqrt_price_from_input(arg0, arg2, v5, arg5))
            } else {
                ((v6 as u64), 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u64::mul_div_ceil((v6 as u64), arg4, fee_rate_denominator() - arg4), arg1)
            };
            (v9, v7, to_u64(get_delta_down_from_output(arg0, v9, arg2, arg5)), v8)
        } else {
            let v10 = get_delta_down_from_output(arg0, arg1, arg2, arg5);
            let (v11, v12) = if (v10 > (arg3 as u256)) {
                (arg3, get_next_sqrt_price_from_output(arg0, arg2, arg3, arg5))
            } else {
                ((v10 as u64), arg1)
            };
            let v13 = to_u64(get_delta_up_from_input(arg0, v12, arg2, arg5));
            let v14 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u64::mul_div_ceil(v13, arg4, fee_rate_denominator() - arg4);
            let v15 = v14;
            let v16 = if (arg4 > 0) {
                if (v14 == 0) {
                    v13 > 0
                } else {
                    false
                }
            } else {
                false
            };
            if (v16) {
                v15 = 1;
            };
            (v12, v13, v11, v15)
        };
        (v1, v2, v0, v3)
    }

    public fun fee_rate_denominator() : u64 {
        0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::config::fee_rate_denom()
    }

    public fun get_amount_by_liquidity(arg0: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg3: u128, arg4: u128, arg5: bool) : (u64, u64) {
        if (arg4 == 0) {
            return (0, 0)
        };
        if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg2, arg0)) {
            (get_delta_a(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1), arg4, arg5), 0)
        } else if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg2, arg1)) {
            (get_delta_a(arg3, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1), arg4, arg5), get_delta_b(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0), arg3, arg4, arg5))
        } else {
            (0, get_delta_b(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0), 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1), arg4, arg5))
        }
    }

    public fun get_delta_a(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : u64 {
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        if (v0 == 0 || arg2 == 0) {
            return 0
        };
        let (v1, v2) = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::checked_shlw(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg2, v0));
        if (v2) {
            abort 987654321987654321
        };
        (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::div_round(v1, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, arg1), arg3) as u64)
    }

    public fun get_delta_b(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : u64 {
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        if (v0 == 0 || arg2 == 0) {
            return 0
        };
        let v1 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg2, v0);
        if (arg3 && v1 & (18446744073709551615 as u256) > 0) {
            return to_u64((v1 >> 64) + 1)
        };
        to_u64(v1 >> 64)
    }

    fun get_delta_down_from_output(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : u256 {
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        if (v0 == 0 || arg2 == 0) {
            return 0
        };
        if (arg3) {
            0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg2, v0) >> 64
        } else {
            let (v2, v3) = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::checked_shlw(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg2, v0));
            if (v3) {
                abort 987654321987654321
            };
            0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::div_round(v2, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, arg1), false)
        }
    }

    fun get_delta_up_from_input(arg0: u128, arg1: u128, arg2: u128, arg3: bool) : u256 {
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        if (v0 == 0 || arg2 == 0) {
            return 0
        };
        if (arg3) {
            let (v2, v3) = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::checked_shlw(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg2, v0));
            if (v3) {
                abort 987654321987654321
            };
            0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::div_round(v2, 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, arg1), true)
        } else {
            let v4 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg2, v0);
            if (v4 & (18446744073709551615 as u256) > 0) {
                (v4 >> 64) + 1
            } else {
                v4 >> 64
            }
        }
    }

    public fun get_liquidity_by_amount(arg0: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg1: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg2: 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::I32, arg3: u128, arg4: u64, arg5: bool) : (u128, u64, u64) {
        assert!(arg4 > 0, 923623405234236341);
        assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg0, arg1), 946024032672340265);
        if (arg5) {
            let v3 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1);
            if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg2, arg0)) {
                let v4 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0);
                let v5 = get_liquidity_from_a(v4, v3, arg4, false);
                (v5, get_delta_a(v4, v3, v5, true), 0)
            } else {
                assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::lt(arg2, arg1), 923652357234723423);
                assert!(arg3 < 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1), 923652357234723423);
                let v6 = get_liquidity_from_a(arg3, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1), arg4, false);
                (v6, get_delta_a(arg3, v3, v6, true), get_delta_b(arg3, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0), v6, true))
            }
        } else {
            let v7 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0);
            if (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::gte(arg2, arg1)) {
                let v8 = 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1);
                let v9 = get_liquidity_from_b(v7, v8, arg4, false);
                (v9, 0, get_delta_b(v7, v8, v9, true))
            } else {
                assert!(0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::i32::gte(arg2, arg0), 923652357234723423);
                assert!(arg3 > 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0), 923652357234723423);
                let v10 = get_liquidity_from_b(0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg0), arg3, arg4, false);
                (v10, get_delta_a(arg3, 0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::get_sqrt_price_at_tick(arg1), v10, true), get_delta_b(v7, arg3, v10, true))
            }
        }
    }

    public fun get_liquidity_from_a(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : u128 {
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        assert!(v0 > 0, 946024032672340263);
        let v1 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, arg1);
        assert!(v1 < 6277101735386680763835789423207666416102355444464034512896, 987654321987654321);
        (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::div_round(v1 * (arg2 as u256), (v0 as u256) << 64, arg3) as u128)
    }

    public fun get_liquidity_from_b(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : u128 {
        let v0 = if (arg0 > arg1) {
            arg0 - arg1
        } else {
            arg1 - arg0
        };
        assert!(v0 > 0, 946024032672340263);
        (0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::div_round((arg2 as u256) << 64, (v0 as u256), arg3) as u128)
    }

    public fun get_next_sqrt_price_a_up(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : u128 {
        if (arg2 == 0) {
            assert_sqrt_price_in_range(arg0);
            return arg0
        };
        let v0 = (arg1 as u256) << 64;
        let v1 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, arg1);
        let v2 = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::full_math_u128::full_mul(arg0, (arg2 as u128));
        let v3 = if (arg3) {
            v0 + v2
        } else {
            assert!(v0 > v2, 96347352375645);
            v0 - v2
        };
        let (v4, v5) = 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::checked_shlw(v1);
        let v6 = if (!v5) {
            0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u256::div_round(v4, v3, true)
        } else {
            shl64_div_ceil(v1, v3)
        };
        if (v6 > (0xd8c23a5d433cca32f39e384428d57d4cf399e81096c4db055e76a9dcf0dadd1d::tick_math::max_sqrt_price() as u256)) {
            abort 96347352375645
        };
        let v7 = (v6 as u128);
        assert_sqrt_price_in_range(v7);
        v7
    }

    public fun get_next_sqrt_price_b_down(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : u128 {
        let v0 = if (arg3) {
            arg0 + 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::checked_div_round((arg2 as u128) << 64, arg1, !arg3)
        } else {
            arg0 - 0x5964a3304e4392e1812f802c1624c9579f4d96184eba2c2ae062dc38ccce1c40::math_u128::checked_div_round((arg2 as u128) << 64, arg1, !arg3)
        };
        assert_sqrt_price_in_range(v0);
        v0
    }

    public fun get_next_sqrt_price_from_input(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : u128 {
        if (arg3) {
            get_next_sqrt_price_a_up(arg0, arg1, arg2, true)
        } else {
            get_next_sqrt_price_b_down(arg0, arg1, arg2, true)
        }
    }

    public fun get_next_sqrt_price_from_output(arg0: u128, arg1: u128, arg2: u64, arg3: bool) : u128 {
        if (arg3) {
            get_next_sqrt_price_b_down(arg0, arg1, arg2, false)
        } else {
            get_next_sqrt_price_a_up(arg0, arg1, arg2, false)
        }
    }

    fun shl64_div_ceil(arg0: u256, arg1: u256) : u256 {
        let v0 = arg0 / arg1;
        let v1 = arg0 % arg1;
        let v2 = 0;
        while (v2 < 2) {
            assert!(v0 < 1461501637330902918203684832716283019655932542976, 96347352375645);
            let v3 = v1 << 32;
            let v4 = v0 << 32;
            v0 = v4 + v3 / arg1;
            v1 = v3 % arg1;
            v2 = v2 + 1;
        };
        if (v1 > 0) {
            v0 + 1
        } else {
            v0
        }
    }

    fun to_u64(arg0: u256) : u64 {
        assert!(arg0 <= (18446744073709551615 as u256), 987654321987654321);
        (arg0 as u64)
    }

    // decompiled from Move bytecode v7
}

