module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::swap_math {
    public fun compute_swap_step(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg2: u128, arg3: u64, arg4: bool, arg5: u64) : (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, u64, u64, u64) {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::gt(arg0, arg1);
        let (v1, v2, v3, v4) = if (arg4) {
            let v5 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::full_math_u64::mul_div_floor(arg3, 1000000 - arg5, 1000000);
            let v6 = if (v0) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount0_delta_u256(arg1, arg0, arg2, true)
            } else {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount1_delta_u256(arg0, arg1, arg2, true)
            };
            let (v7, v8, v4) = if ((v5 as u256) >= v6) {
                let v9 = (v6 as u64);
                let v10 = if (arg5 == 1000000) {
                    0
                } else {
                    0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::full_math_u64::mul_div_ceil(v9, arg5, 1000000 - arg5)
                };
                (v9, v10, arg1)
            } else {
                (v5, arg3 - v5, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_next_sqrt_price_from_input(arg0, arg2, v5, v0))
            };
            let v11 = if (v0) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount1_delta(arg0, v4, arg2, false)
            } else {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount0_delta(v4, arg0, arg2, false)
            };
            (v7, v11, v8, v4)
        } else {
            let v12 = if (v0) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount1_delta_u256(arg0, arg1, arg2, false)
            } else {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount0_delta_u256(arg1, arg0, arg2, false)
            };
            let (v13, v4) = if ((arg3 as u256) >= v12) {
                ((v12 as u64), arg1)
            } else {
                (arg3, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_next_sqrt_price_from_output(arg0, arg2, arg3, v0))
            };
            let v14 = if (v0) {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount0_delta(v4, arg0, arg2, true)
            } else {
                0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::get_amount1_delta(arg0, v4, arg2, true)
            };
            (v14, v13, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::full_math_u64::mul_div_ceil(v14, arg5, 1000000 - arg5), v4)
        };
        (v4, v1, v2, v3)
    }

    public fun get_sqrt_price_target(arg0: bool, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64 {
        if (arg0) {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::max(arg1, arg2)
        } else {
            0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::min(arg1, arg2)
        }
    }

    // decompiled from Move bytecode v7
}

