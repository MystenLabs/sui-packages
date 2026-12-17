module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::liquidity_math {
    public fun add_delta(arg0: u128, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128) : u128 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::add(0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::positive(arg0), arg1);
        assert!(!0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::is_negative(v0), 13835058166951313409);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::value(v0)
    }

    fun cap(arg0: u256) : u128 {
        (0x1::u256::min(arg0, 340282366920938463463374607431768211455) as u128)
    }

    public fun get_liquidity_for_amount0(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg2: u64) : u128 {
        let (v0, v1) = sorted(arg0, arg1);
        cap((arg2 as u256) * v0 * v1 / (v1 - v0 << 64))
    }

    public fun get_liquidity_for_amount1(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg2: u64) : u128 {
        let (v0, v1) = sorted(arg0, arg1);
        cap(((arg2 as u256) << 64) / (v1 - v0))
    }

    public fun get_liquidity_for_amounts(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg3: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::I32, arg4: u64, arg5: u64) : u128 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg2);
        let v1 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::tick_math::get_sqrt_price_at_tick(arg3);
        if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg1, arg2)) {
            get_liquidity_for_amount0(v0, v1, arg4)
        } else if (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i32::lt(arg1, arg3)) {
            let v3 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(arg0);
            if (v3 == 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(v0)) {
                get_liquidity_for_amount0(arg0, v1, arg4)
            } else if (v3 == 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(v1)) {
                get_liquidity_for_amount1(v0, arg0, arg5)
            } else {
                0x1::u128::min(get_liquidity_for_amount0(arg0, v1, arg4), get_liquidity_for_amount1(v0, arg0, arg5))
            }
        } else {
            get_liquidity_for_amount1(v0, v1, arg5)
        }
    }

    fun sorted(arg0: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64, arg1: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::SqrtPriceX64) : (u256, u256) {
        let v0 = (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(arg0) as u256);
        let v1 = (0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64::value(arg1) as u256);
        assert!(v0 != v1, 13835339964050702339);
        if (v0 < v1) {
            (v0, v1)
        } else {
            (v1, v0)
        }
    }

    // decompiled from Move bytecode v7
}

