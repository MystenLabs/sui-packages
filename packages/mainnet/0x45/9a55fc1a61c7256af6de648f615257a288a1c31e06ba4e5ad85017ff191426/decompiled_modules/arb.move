module 0x459a55fc1a61c7256af6de648f615257a288a1c31e06ba4e5ad85017ff191426::arb {
    public fun align_lot(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = if (arg1 > 1) {
            arg0 / arg1 * arg1
        } else {
            arg0
        };
        assert!(v0 >= arg2 && v0 > 0, 104);
        v0
    }

    fun clmm_virtual_reserves(arg0: u128, arg1: u128, arg2: bool) : (u256, u256) {
        assert!(arg0 > 0 && arg1 > 0, 100);
        let v0 = (arg0 as u256);
        let v1 = (arg1 as u256);
        let v2 = (v1 << 64) / v0;
        let v3 = v1 * v0 >> 64;
        assert!(v2 > 0 && v3 > 0, 100);
        if (arg2) {
            (v2, v3)
        } else {
            (v3, v2)
        }
    }

    fun compose_hop(arg0: u256, arg1: u256, arg2: u256, arg3: u128, arg4: u128, arg5: u64, arg6: bool) : (u256, u256, u256) {
        assert!(arg5 < 1000000, 105);
        let (v0, v1, v2) = normalize_abc(arg0, arg1, arg2, 108);
        let (v3, v4) = clmm_virtual_reserves(arg3, arg4, arg6);
        let v5 = v0 * (1000000 - (arg5 as u256));
        (v5 * v4, v1 * 1000000 * v3, v2 * 1000000 * v3 + v5)
    }

    public fun isqrt_u256(arg0: u256) : u256 {
        if (arg0 == 0) {
            return 0
        };
        let v0 = 1;
        let v1 = arg0;
        while (v1 >= 65536) {
            v1 = v1 >> 16;
            v0 = v0 << 8;
        };
        while (v1 >= 4) {
            v1 = v1 >> 2;
            v0 = v0 << 1;
        };
        let v2 = v0 << 1;
        let v3 = arg0 / v2 + v2 >> 1;
        while (v3 < v2) {
            let v4 = arg0 / v3 + v3;
            v3 = v4 >> 1;
        };
        v2
    }

    fun normalize_abc(arg0: u256, arg1: u256, arg2: u256, arg3: u8) : (u256, u256, u256) {
        let v0 = 1 << arg3;
        let v1 = if (arg0 > arg1) {
            arg0
        } else {
            arg1
        };
        let v2 = v1;
        if (arg2 > v1) {
            v2 = arg2;
        };
        while (v2 > v0) {
            let v3 = 1;
            if (v2 > v0 << 32) {
                v3 = 32;
            } else if (v2 > v0 << 16) {
                v3 = 16;
            } else if (v2 > v0 << 8) {
                v3 = 8;
            } else if (v2 > v0 << 4) {
                v3 = 4;
            };
            if (arg2 > 0 && arg2 >> v3 == 0) {
                if (v3 > 1) {
                    v3 = 1;
                    if (arg2 >> 1 == 0) {
                        break
                    };
                } else {
                    break
                };
            };
            arg0 = arg0 >> v3;
            arg1 = arg1 >> v3;
            arg2 = arg2 >> v3;
            v2 = v2 >> v3;
        };
        (arg0, arg1, arg2)
    }

    public fun opt_dx_2hop(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u64, arg9: u64, arg10: u64, arg11: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg0, arg1, arg2, arg3);
        let (v3, v4, v5) = compose_hop(v0, v1, v2, arg4, arg5, arg6, arg7);
        solve_opt_dx(v3, v4, v5, arg8, arg9, arg10, arg11)
    }

    public fun opt_dx_2hop_u128(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u64, arg9: u64, arg10: u64, arg11: u64) : u128 {
        (opt_dx_2hop(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11) as u128)
    }

    public fun opt_dx_3hop(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u128, arg9: u128, arg10: u64, arg11: bool, arg12: u64, arg13: u64, arg14: u64, arg15: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg0, arg1, arg2, arg3);
        let (v3, v4, v5) = compose_hop(v0, v1, v2, arg4, arg5, arg6, arg7);
        let (v6, v7, v8) = compose_hop(v3, v4, v5, arg8, arg9, arg10, arg11);
        solve_opt_dx(v6, v7, v8, arg12, arg13, arg14, arg15)
    }

    public fun opt_dx_3hop_u128(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u128, arg9: u128, arg10: u64, arg11: bool, arg12: u64, arg13: u64, arg14: u64, arg15: u64) : u128 {
        (opt_dx_3hop(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15) as u128)
    }

    public fun opt_dx_4hop(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u128, arg9: u128, arg10: u64, arg11: bool, arg12: u128, arg13: u128, arg14: u64, arg15: bool, arg16: u64, arg17: u64, arg18: u64, arg19: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg0, arg1, arg2, arg3);
        let (v3, v4, v5) = compose_hop(v0, v1, v2, arg4, arg5, arg6, arg7);
        let (v6, v7, v8) = compose_hop(v3, v4, v5, arg8, arg9, arg10, arg11);
        let (v9, v10, v11) = compose_hop(v6, v7, v8, arg12, arg13, arg14, arg15);
        solve_opt_dx(v9, v10, v11, arg16, arg17, arg18, arg19)
    }

    public fun opt_dx_4hop_u128(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: u128, arg9: u128, arg10: u64, arg11: bool, arg12: u128, arg13: u128, arg14: u64, arg15: bool, arg16: u64, arg17: u64, arg18: u64, arg19: u64) : u128 {
        (opt_dx_4hop(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19) as u128)
    }

    public fun repay_and_settle_into<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::coin::Coin<T0>) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 103);
        assert!(v0 - arg1 >= arg2, 102);
        0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(arg3), arg0);
        0x2::balance::split<T0>(&mut arg0, arg1)
    }

    public fun repay_and_settle_to_sender<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 103);
        assert!(v0 - arg1 >= arg2, 102);
        0x2::transfer::public_transfer<0x2::coin::Coin<T0>>(0x2::coin::from_balance<T0>(arg0, arg3), 0x2::tx_context::sender(arg3));
        0x2::balance::split<T0>(&mut arg0, arg1)
    }

    public fun repay_and_take_profit<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::coin::Coin<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 103);
        assert!(v0 - arg1 >= arg2, 102);
        (0x2::balance::split<T0>(&mut arg0, arg1), 0x2::coin::from_balance<T0>(arg0, arg3))
    }

    public fun repay_split2_and_settle_into<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::coin::Coin<T0>) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        let v1 = (arg1 as u128) + (arg2 as u128);
        assert!((v0 as u128) >= v1, 103);
        assert!((((v0 as u128) - v1) as u64) >= arg3, 102);
        0x2::balance::join<T0>(0x2::coin::balance_mut<T0>(arg4), arg0);
        (0x2::balance::split<T0>(&mut arg0, arg1), 0x2::balance::split<T0>(&mut arg0, arg2))
    }

    public fun repay_split2_and_take_profit<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: &mut 0x2::tx_context::TxContext) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>, 0x2::coin::Coin<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        let v1 = (arg1 as u128) + (arg2 as u128);
        assert!((v0 as u128) >= v1, 103);
        assert!((((v0 as u128) - v1) as u64) >= arg3, 102);
        (0x2::balance::split<T0>(&mut arg0, arg1), 0x2::balance::split<T0>(&mut arg0, arg2), 0x2::coin::from_balance<T0>(arg0, arg4))
    }

    fun solve_opt_dx(arg0: u256, arg1: u256, arg2: u256, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : u64 {
        let (v0, v1, v2) = normalize_abc(arg0, arg1, arg2, 124);
        assert!(v0 > v1 && v2 > 0, 101);
        let v3 = isqrt_u256(v0 * v1);
        assert!(v3 > v1, 101);
        let v4 = if (arg6 == 0 || arg6 > 10000) {
            10000
        } else {
            (arg6 as u256)
        };
        let v5 = (v3 - v1) / v2 * v4 / 10000;
        let v6 = v5;
        if (v5 > (arg3 as u256)) {
            v6 = (arg3 as u256);
        };
        assert!(v6 >= (arg4 as u256) && v6 > 0, 104);
        let v7 = v0 * v6 / (v1 + v2 * v6);
        assert!(v7 > v6 && v7 - v6 >= (arg5 as u256), 102);
        (v6 as u64)
    }

    // decompiled from Move bytecode v7
}

