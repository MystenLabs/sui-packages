module 0x59eb1640d12ba1f44438089519f15a1568bb37107263d001e60f0a9d50b298c3::router {
    public fun assert_min_profit<T0>(arg0: &0x2::coin::Coin<T0>, arg1: u64) {
        assert!(0x2::coin::value<T0>(arg0) >= arg1, 1002);
    }

    public fun cleanup_remainder<T0>(arg0: 0x2::coin::Coin<T0>, arg1: address) {
        if (0x2::coin::value<T0>(&arg0) == 0) {
            0x2::coin::destroy_zero<T0>(arg0);
        } else {
            0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(arg0, arg1);
        };
    }

    fun eval_2hop(arg0: u64, arg1: u128, arg2: u128, arg3: u64, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: bool) : (bool, u64) {
        let v0 = quote_clmm_single_tick(arg1, arg2, arg3, arg0, arg4);
        if (v0 == 0) {
            return (false, 0)
        };
        let v1 = quote_clmm_single_tick(arg5, arg6, arg7, v0, arg8);
        if (v1 > arg0) {
            (true, v1 - arg0)
        } else {
            (false, arg0 - v1)
        }
    }

    fun eval_3hop(arg0: u64, arg1: u128, arg2: u128, arg3: u64, arg4: bool, arg5: u128, arg6: u128, arg7: u64, arg8: bool, arg9: u128, arg10: u128, arg11: u64, arg12: bool) : (bool, u64) {
        let v0 = quote_clmm_single_tick(arg1, arg2, arg3, arg0, arg4);
        if (v0 == 0) {
            return (false, 0)
        };
        let v1 = quote_clmm_single_tick(arg5, arg6, arg7, v0, arg8);
        if (v1 == 0) {
            return (false, 0)
        };
        let v2 = quote_clmm_single_tick(arg9, arg10, arg11, v1, arg12);
        if (v2 > arg0) {
            (true, v2 - arg0)
        } else {
            (false, arg0 - v2)
        }
    }

    public fun optimal_2hop_amount_in(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u64, arg9: u64, arg10: u64) : u64 {
        assert!(arg9 > 0, 1003);
        let v0 = if (arg8 > 0 && arg8 <= arg9) {
            arg8
        } else {
            1
        };
        let v1 = v0;
        let v2 = arg9;
        let v3 = 0;
        while (v3 < 22) {
            if (v2 <= v1 + 2) {
                break
            };
            let v4 = v2 - v1;
            let v5 = v1 + v4 / 3;
            let v6 = v2 - v4 / 3;
            let (v7, v8) = eval_2hop(v5, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
            let (v9, v10) = eval_2hop(v6, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
            if (profit_lt(v7, v8, v9, v10)) {
                v1 = v5;
            } else {
                v2 = v6;
            };
            v3 = v3 + 1;
        };
        let v11 = v1 + (v2 - v1) / 2;
        let (v12, v13) = eval_2hop(v11, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        let v14 = v13;
        let v15 = v12;
        let v16 = v11;
        let (v17, v18) = eval_2hop(v1, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        if (profit_lt(v12, v13, v17, v18)) {
            v15 = v17;
            v14 = v18;
            v16 = v1;
        };
        let (v19, v20) = eval_2hop(v2, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
        if (profit_lt(v15, v14, v19, v20)) {
            v15 = v19;
            v14 = v20;
            v16 = v2;
        };
        assert!(v15 && v14 >= arg10, 1001);
        v16
    }

    public fun optimal_3hop_amount_in(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u128, arg9: u128, arg10: u64, arg11: bool, arg12: u64, arg13: u64, arg14: u64) : u64 {
        assert!(arg13 > 0, 1003);
        let v0 = if (arg12 > 0 && arg12 <= arg13) {
            arg12
        } else {
            1
        };
        let v1 = v0;
        let v2 = arg13;
        let v3 = 0;
        while (v3 < 22) {
            if (v2 <= v1 + 2) {
                break
            };
            let v4 = v2 - v1;
            let v5 = v1 + v4 / 3;
            let v6 = v2 - v4 / 3;
            let (v7, v8) = eval_3hop(v5, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
            let (v9, v10) = eval_3hop(v6, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
            if (profit_lt(v7, v8, v9, v10)) {
                v1 = v5;
            } else {
                v2 = v6;
            };
            v3 = v3 + 1;
        };
        let v11 = v1 + (v2 - v1) / 2;
        let (v12, v13) = eval_3hop(v11, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        let v14 = v13;
        let v15 = v12;
        let v16 = v11;
        let (v17, v18) = eval_3hop(v1, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        if (profit_lt(v12, v13, v17, v18)) {
            v15 = v17;
            v14 = v18;
            v16 = v1;
        };
        let (v19, v20) = eval_3hop(v2, arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11);
        if (profit_lt(v15, v14, v19, v20)) {
            v15 = v19;
            v14 = v20;
            v16 = v2;
        };
        assert!(v15 && v14 >= arg14, 1001);
        v16
    }

    fun profit_lt(arg0: bool, arg1: u64, arg2: bool, arg3: u64) : bool {
        arg0 && arg2 && arg1 < arg3 || !arg0 && arg2 || arg0 && !arg2 && false || arg1 > arg3
    }

    public fun quote_clmm_single_tick(arg0: u128, arg1: u128, arg2: u64, arg3: u64, arg4: bool) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg3 == 0) {
            true
        } else {
            (arg2 as u256) >= 1000000
        };
        if (v0) {
            return 0
        };
        let v1 = (arg3 as u256);
        let v2 = (v1 * (arg2 as u256) + 1000000 - 1) / 1000000;
        if (v2 >= v1) {
            return 0
        };
        let v3 = (arg0 as u256);
        let v4 = (arg1 as u256);
        if (arg4) {
            assert!(arg0 <= 79228162514264337593543950335, 1003);
            let v6 = (v1 - v2) * v3;
            let v7 = v6 * v3 / ((v4 << 64) + v6);
            if (v7 == 0) {
                return 0
            };
            let v8 = v4 * v7 >> 64;
            if (v8 > 18446744073709551615) {
                0
            } else {
                (v8 as u64)
            }
        } else {
            let v9 = (v1 - v2 << 64) / v4;
            if (v9 == 0) {
                return 0
            };
            let v10 = v3 + v9;
            if (v10 > (79228162514264337593543950335 as u256) * 2) {
                return 0
            };
            let v11 = (v4 * v9 << 64) / v3 * v10;
            if (v11 > 18446744073709551615) {
                0
            } else {
                (v11 as u64)
            }
        }
    }

    public fun u64_to_u128(arg0: u64) : u128 {
        (arg0 as u128)
    }

    // decompiled from Move bytecode v6
}

