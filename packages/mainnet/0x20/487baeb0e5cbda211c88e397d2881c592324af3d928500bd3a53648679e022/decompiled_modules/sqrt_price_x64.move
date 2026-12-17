module 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::sqrt_price_x64 {
    struct SqrtPriceX64 has copy, drop, store {
        value: u128,
    }

    public fun value(arg0: SqrtPriceX64) : u128 {
        arg0.value
    }

    public fun eq(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : bool {
        arg0.value == arg1.value
    }

    public fun from_raw_value(arg0: u128) : SqrtPriceX64 {
        SqrtPriceX64{value: arg0}
    }

    public fun get_amount0_delta(arg0: SqrtPriceX64, arg1: SqrtPriceX64, arg2: u128, arg3: bool) : u64 {
        to_u64(get_amount0_delta_u256(arg0, arg1, arg2, arg3))
    }

    public fun get_amount0_delta_signed(arg0: SqrtPriceX64, arg1: SqrtPriceX64, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i64::I64 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::sign(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i64::from(get_amount0_delta(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::value(arg2), v0), v0)
    }

    public fun get_amount0_delta_u256(arg0: SqrtPriceX64, arg1: SqrtPriceX64, arg2: u128, arg3: bool) : u256 {
        let (v0, v1) = sort(arg0, arg1);
        assert!(v0 > 0, 13835621499157282824);
        let v2 = (arg2 as u256) * (v1 - v0) * 18446744073709551616;
        let v3 = v0 * v1;
        if (arg3 && v2 % v3 != 0) {
            v2 / v3 + 1
        } else {
            v2 / v3
        }
    }

    public fun get_amount1_delta(arg0: SqrtPriceX64, arg1: SqrtPriceX64, arg2: u128, arg3: bool) : u64 {
        to_u64(get_amount1_delta_u256(arg0, arg1, arg2, arg3))
    }

    public fun get_amount1_delta_signed(arg0: SqrtPriceX64, arg1: SqrtPriceX64, arg2: 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::I128) : 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i64::I64 {
        let v0 = 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::sign(arg2);
        0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i64::from(get_amount1_delta(arg0, arg1, 0x20487baeb0e5cbda211c88e397d2881c592324af3d928500bd3a53648679e022::i128::value(arg2), v0), v0)
    }

    public fun get_amount1_delta_u256(arg0: SqrtPriceX64, arg1: SqrtPriceX64, arg2: u128, arg3: bool) : u256 {
        let (v0, v1) = sort(arg0, arg1);
        let v2 = (arg2 as u256) * (v1 - v0);
        if (arg3 && v2 % 18446744073709551616 != 0) {
            v2 / 18446744073709551616 + 1
        } else {
            v2 / 18446744073709551616
        }
    }

    public fun get_next_sqrt_price_from_input(arg0: SqrtPriceX64, arg1: u128, arg2: u64, arg3: bool) : SqrtPriceX64 {
        if (arg3) {
            next_sqrt_price_from_amount0(arg0, arg1, arg2, true)
        } else {
            next_sqrt_price_from_amount1(arg0, arg1, arg2, true)
        }
    }

    public fun get_next_sqrt_price_from_output(arg0: SqrtPriceX64, arg1: u128, arg2: u64, arg3: bool) : SqrtPriceX64 {
        if (arg3) {
            next_sqrt_price_from_amount1(arg0, arg1, arg2, false)
        } else {
            next_sqrt_price_from_amount0(arg0, arg1, arg2, false)
        }
    }

    public fun gt(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : bool {
        arg0.value > arg1.value
    }

    public fun lt(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : bool {
        arg0.value < arg1.value
    }

    public fun lte(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : bool {
        arg0.value <= arg1.value
    }

    public fun max(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : SqrtPriceX64 {
        if (arg0.value > arg1.value) {
            arg0
        } else {
            arg1
        }
    }

    public fun max_sqrt_price_x64() : SqrtPriceX64 {
        SqrtPriceX64{value: 79226673515401279992447579055}
    }

    public fun min(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : SqrtPriceX64 {
        if (arg0.value < arg1.value) {
            arg0
        } else {
            arg1
        }
    }

    public fun min_sqrt_price_x64() : SqrtPriceX64 {
        SqrtPriceX64{value: 4295048016}
    }

    fun next_sqrt_price_from_amount0(arg0: SqrtPriceX64, arg1: u128, arg2: u64, arg3: bool) : SqrtPriceX64 {
        if (arg2 == 0) {
            return arg0
        };
        assert!(arg1 > 0, 13835340260403642374);
        let v0 = (arg0.value as u256);
        assert!(v0 > 0, 13835621743970418696);
        let v1 = (arg1 as u256) * 18446744073709551616;
        let v2 = (arg2 as u256) * v0;
        let v3 = if (arg3) {
            v0 - (arg2 as u256) * v0 * v0 / (v1 + v2)
        } else {
            assert!(v1 > v2, 13835903287666737162);
            let v4 = v1 - v2;
            let v5 = (arg2 as u256) * v0 * v0;
            let v6 = if (v5 % v4 != 0) {
                v5 / v4 + 1
            } else {
                v5 / v4
            };
            v0 + v6
        };
        assert!(v3 >= (4295048016 as u256), 13835903326321442826);
        assert!(v3 <= (79226673515401279992447579055 as u256), 13835903330616410122);
        SqrtPriceX64{value: (v3 as u128)}
    }

    fun next_sqrt_price_from_amount1(arg0: SqrtPriceX64, arg1: u128, arg2: u64, arg3: bool) : SqrtPriceX64 {
        if (arg2 == 0) {
            return arg0
        };
        assert!(arg1 > 0, 13835340436497301510);
        let v0 = (arg0.value as u256);
        let v1 = (arg2 as u256) * 18446744073709551616;
        if (arg3) {
            let v3 = v0 + v1 / (arg1 as u256);
            assert!(v3 >= (4295048016 as u256), 13835903420810723338);
            assert!(v3 <= (79226673515401279992447579055 as u256), 13835903425105690634);
            SqrtPriceX64{value: (v3 as u128)}
        } else {
            let v4 = (arg1 as u256);
            let v5 = if (v1 % v4 != 0) {
                v1 / v4 + 1
            } else {
                v1 / v4
            };
            assert!(v0 >= v5 + (4295048016 as u256), 13835903450875494410);
            let v6 = v0 - v5;
            assert!(v6 <= (79226673515401279992447579055 as u256), 13835903459465429002);
            SqrtPriceX64{value: (v6 as u128)}
        }
    }

    fun sort(arg0: SqrtPriceX64, arg1: SqrtPriceX64) : (u256, u256) {
        if (arg0.value > arg1.value) {
            ((arg1.value as u256), (arg0.value as u256))
        } else {
            ((arg0.value as u256), (arg1.value as u256))
        }
    }

    fun to_u64(arg0: u256) : u64 {
        assert!(arg0 <= 18446744073709551615, 13835058403174711300);
        (arg0 as u64)
    }

    // decompiled from Move bytecode v7
}

