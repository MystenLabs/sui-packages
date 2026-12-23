module 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math {
    public fun clmm_segment_xyc(arg0: u128, arg1: u128, arg2: u128, arg3: u64, arg4: bool) : (u256, u256, u256) {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000
        };
        if (v0) {
            return (0, 0, 0)
        };
        let v1 = (arg0 as u256);
        let v2 = (arg1 as u256);
        let v3 = (arg2 as u256);
        let v4 = 1000000 - (arg3 as u256);
        let v5 = (v1 << 64) / v2;
        let v6 = v1 * v2 >> 64;
        if (v5 == 0 || v6 == 0) {
            return (0, 0, 0)
        };
        if (arg4) {
            if (v2 <= v3) {
                return (0, 0, 0)
            };
            let v10 = mul_div(v1 << 64, v2 - v3, v2) / v3;
            if (v10 == 0) {
                return (0, 0, 0)
            };
            (mul_div(v5, 1000000, v4), v6, mul_div(v10, 1000000, v4))
        } else {
            if (v3 <= v2) {
                return (0, 0, 0)
            };
            let v11 = v1 * (v3 - v2) >> 64;
            if (v11 == 0) {
                return (0, 0, 0)
            };
            (mul_div(v6, 1000000, v4), v5, mul_div(v11, 1000000, v4))
        }
    }

    fun div_384_by_256(arg0: u256, arg1: u256, arg2: u256, arg3: u256) : (u256, u256) {
        let v0 = arg0 / arg2;
        let v1 = v0;
        let v2 = arg0 % arg2;
        if (v0 > 340282366920938463463374607431768211455) {
            let v3 = 340282366920938463463374607431768211455;
            v1 = v3;
            v2 = arg0 - v3 * arg2;
        };
        while (v2 < 340282366920938463463374607431768211456) {
            let v4 = v1 * arg3;
            let v5 = v2 << 128 | arg1;
            if (v4 <= v5) {
                return (v1, v5 - v4)
            };
            v1 = v1 - 1;
            v2 = v2 + arg2;
        };
        (v1, 115792089237316195423570985008687907853269984665640564039457584007913129639935 - v1 * arg3 + 1 + (v2 - 340282366920938463463374607431768211456 << 128) + arg1)
    }

    public fun msb(arg0: u256) : u16 {
        assert!(arg0 != 0, 512);
        let v0 = 0;
        let v1 = v0;
        if (arg0 >> 128 != 0) {
            arg0 = arg0 >> 128;
            v1 = v0 + 128;
        };
        if (arg0 >> 64 != 0) {
            arg0 = arg0 >> 64;
            v1 = v1 + 64;
        };
        if (arg0 >> 32 != 0) {
            arg0 = arg0 >> 32;
            v1 = v1 + 32;
        };
        if (arg0 >> 16 != 0) {
            arg0 = arg0 >> 16;
            v1 = v1 + 16;
        };
        if (arg0 >> 8 != 0) {
            arg0 = arg0 >> 8;
            v1 = v1 + 8;
        };
        if (arg0 >> 4 != 0) {
            arg0 = arg0 >> 4;
            v1 = v1 + 4;
        };
        if (arg0 >> 2 != 0) {
            arg0 = arg0 >> 2;
            v1 = v1 + 2;
        };
        if (arg0 >> 1 != 0) {
            v1 = v1 + 1;
        };
        v1
    }

    public fun mul_512(arg0: u256, arg1: u256) : (u256, u256) {
        let v0 = arg0 & 340282366920938463463374607431768211455;
        let v1 = arg0 >> 128;
        let v2 = arg1 & 340282366920938463463374607431768211455;
        let v3 = arg1 >> 128;
        let v4 = v0 * v2;
        let v5 = v0 * v3;
        let v6 = v1 * v2;
        let v7 = (v4 >> 128) + (v5 & 340282366920938463463374607431768211455) + (v6 & 340282366920938463463374607431768211455);
        (v1 * v3 + (v5 >> 128) + (v6 >> 128) + (v7 >> 128), v4 & 340282366920938463463374607431768211455 | (v7 & 340282366920938463463374607431768211455) << 128)
    }

    public fun mul_div(arg0: u256, arg1: u256, arg2: u256) : u256 {
        assert!(arg2 != 0, 510);
        if (arg0 == 0 || arg1 == 0) {
            return 0
        };
        let (v0, v1) = mul_512(arg0, arg1);
        if (v0 == 0) {
            return v1 / arg2
        };
        assert!(v0 < arg2, 511);
        let v2 = ((255 - msb(arg2)) as u8);
        let v3 = arg2 << v2;
        let (v4, v5) = if (v2 == 0) {
            (v0, v1)
        } else {
            (v0 << v2 | v1 >> ((256 - (v2 as u16)) as u8), v1 << v2)
        };
        let v6 = v3 >> 128;
        let v7 = v3 & 340282366920938463463374607431768211455;
        let (v8, v9) = div_384_by_256(v4, v5 >> 128, v6, v7);
        let (v10, _) = div_384_by_256(v9, v5 & 340282366920938463463374607431768211455, v6, v7);
        v8 << 128 | v10
    }

    public fun mul_div_up(arg0: u256, arg1: u256, arg2: u256) : u256 {
        let v0 = mul_div(arg0, arg1, arg2);
        let (v1, v2) = mul_512(arg0, arg1);
        let (v3, v4) = mul_512(v0, arg2);
        if (v1 > v3 || v1 == v3 && v2 > v4) {
            v0 + 1
        } else {
            v0
        }
    }

    public fun quote(arg0: u256, arg1: u256, arg2: u256) : u256 {
        if (arg2 == 0 || arg1 == 0) {
            return 0
        };
        if (arg0 > 115792089237316195423570985008687907853269984665640564039457584007913129639935 - arg2) {
            return mul_div(arg1, arg2 >> 1, (arg0 >> 1) + (arg2 >> 1) + (arg0 & arg2 & 1))
        };
        mul_div(arg1, arg2, arg0 + arg2)
    }

    public fun safe_add_liquidity(arg0: u128, arg1: bool, arg2: u128) : (bool, u128) {
        if (arg1) {
            if (arg0 < arg2) {
                (false, 0)
            } else {
                (true, arg0 - arg2)
            }
        } else {
            let v2 = (arg0 as u256) + (arg2 as u256);
            if (v2 > 340282366920938463463374607431768211455) {
                (false, 0)
            } else {
                (true, (v2 as u128))
            }
        }
    }

    public fun sqrt_product(arg0: u256, arg1: u256) : u256 {
        if (arg0 == 0 || arg1 == 0) {
            return 0
        };
        let v0 = (msb(arg0) + msb(arg1) + 3) / 2;
        let v1 = if (v0 >= 256) {
            115792089237316195423570985008687907853269984665640564039457584007913129639935
        } else {
            1 << (v0 as u8)
        };
        let v2 = v1;
        loop {
            let v3 = mul_div(arg0, arg1, v2);
            if (v3 >= v2) {
                break
            };
            let v4 = (v2 >> 1) + (v3 >> 1);
            let v5 = v2 & v3 & 1;
            v2 = v4 + v5;
        };
        v2
    }

    // decompiled from Move bytecode v6
}

