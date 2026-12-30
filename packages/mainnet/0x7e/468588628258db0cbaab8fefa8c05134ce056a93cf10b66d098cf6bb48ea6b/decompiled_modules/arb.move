module 0x7e468588628258db0cbaab8fefa8c05134ce056a93cf10b66d098cf6bb48ea6b::arb {
    public fun align_lot(arg0: u64, arg1: u64, arg2: u64) : u64 {
        let v0 = if (arg1 > 1) {
            arg0 / arg1 * arg1
        } else {
            arg0
        };
        assert!(v0 >= arg2 && v0 > 0, 104);
        v0
    }

    public fun assert_sqrt_price_ge(arg0: u128, arg1: u128) {
        assert!(arg0 >= arg1, 303);
    }

    public fun assert_sqrt_price_le(arg0: u128, arg1: u128) {
        assert!(arg0 <= arg1, 303);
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

    fun eval_db_l2_out(arg0: u256, arg1: &vector<u64>, arg2: &vector<u64>, arg3: bool, arg4: u64, arg5: u64) : u256 {
        let v0 = 0x1::vector::length<u64>(arg1);
        let v1 = 0x1::vector::length<u64>(arg2);
        let v2 = if (v0 < v1) {
            v0
        } else {
            v1
        };
        if (v2 == 0 || arg0 == 0) {
            return 0
        };
        let v3 = if (arg5 > 1) {
            (arg5 as u256)
        } else {
            1
        };
        let v4 = arg0;
        let v5 = 0;
        let v6 = 0;
        if (arg3) {
            v4 = arg0 / v3 * v3;
            while (v6 < v2 && v4 >= v3) {
                let v7 = (*0x1::vector::borrow<u64>(arg1, v6) as u256);
                let v8 = (*0x1::vector::borrow<u64>(arg2, v6) as u256);
                if (v7 > 0 && v8 > 0) {
                    let v9 = if (v4 < v8) {
                        v4
                    } else {
                        v8
                    };
                    let v10 = v9 / v3 * v3;
                    if (v10 > 0) {
                        v5 = v5 + v10 * v7 / 1000000000 * (1000000 - (arg4 as u256)) / 1000000;
                        v4 = v4 - v10;
                    };
                };
                v6 = v6 + 1;
            };
        } else {
            while (v6 < v2 && v4 > 0) {
                let v11 = (*0x1::vector::borrow<u64>(arg1, v6) as u256);
                let v12 = (*0x1::vector::borrow<u64>(arg2, v6) as u256);
                if (v11 > 0 && v12 > 0) {
                    let v13 = v4 * 1000000000 / v11;
                    let v14 = if (v13 < v12) {
                        v13
                    } else {
                        v12
                    };
                    let v15 = v14 / v3 * v3;
                    if (v15 > 0) {
                        let v16 = (v15 * v11 + 1000000000 - 1) / 1000000000;
                        if (v16 <= v4) {
                            v5 = v5 + v15 * (1000000 - (arg4 as u256)) / 1000000;
                            v4 = v4 - v16;
                        } else {
                            break
                        };
                    } else {
                        break
                    };
                };
                v6 = v6 + 1;
            };
        };
        v5
    }

    public fun fresh(arg0: &0x2::clock::Clock, arg1: u64) {
        let v0 = 0x2::clock::timestamp_ms(arg0);
        assert!(v0 <= arg1, 301);
        assert!(arg1 - v0 <= 15000, 302);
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
            let v4 = arg0 >> v3;
            arg0 = v4;
            let v5 = arg1 >> v3;
            arg1 = v5;
            if (arg2 > 0) {
                let v6 = arg2 >> v3;
                let v7 = if (v6 == 0) {
                    1
                } else {
                    v6
                };
                arg2 = v7;
            };
            let v8 = if (v4 > v5) {
                v4
            } else {
                v5
            };
            v2 = v8;
            if (arg2 > v8) {
                v2 = arg2;
            };
        };
        assert!(v2 <= v0, 101);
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

    public fun opt_dx_clmm2_to_db(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u128, arg5: u128, arg6: u64, arg7: bool, arg8: vector<u64>, arg9: vector<u64>, arg10: bool, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg0, arg1, arg2, arg3);
        let (v3, v4, v5) = compose_hop(v0, v1, v2, arg4, arg5, arg6, arg7);
        solve_clmm_to_db(v3, v4, v5, &arg8, &arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16)
    }

    public fun opt_dx_clmm_to_db(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: vector<u64>, arg5: vector<u64>, arg6: bool, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg0, arg1, arg2, arg3);
        solve_clmm_to_db(v0, v1, v2, &arg4, &arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12)
    }

    public fun opt_dx_clmm_to_db_u128(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: vector<u64>, arg5: vector<u64>, arg6: bool, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : u128 {
        (opt_dx_clmm_to_db(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12) as u128)
    }

    public fun opt_dx_db_to_clmm(arg0: vector<u64>, arg1: vector<u64>, arg2: bool, arg3: u64, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: bool, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg5, arg6, arg7, arg8);
        solve_db_to_clmm(&arg0, &arg1, arg2, arg3, arg4, v0, v1, v2, arg9, arg10, arg11, arg12)
    }

    public fun opt_dx_db_to_clmm2(arg0: vector<u64>, arg1: vector<u64>, arg2: bool, arg3: u64, arg4: u64, arg5: u128, arg6: u128, arg7: u64, arg8: bool, arg9: u128, arg10: u128, arg11: u64, arg12: bool, arg13: u64, arg14: u64, arg15: u64, arg16: u64) : u64 {
        let (v0, v1, v2) = compose_hop(1, 1, 0, arg5, arg6, arg7, arg8);
        let (v3, v4, v5) = compose_hop(v0, v1, v2, arg9, arg10, arg11, arg12);
        solve_db_to_clmm(&arg0, &arg1, arg2, arg3, arg4, v3, v4, v5, arg13, arg14, arg15, arg16)
    }

    public fun pick_best_quote(arg0: vector<u64>, arg1: vector<u64>, arg2: u64) : u64 {
        let v0 = 0x1::vector::length<u64>(&arg0);
        assert!(v0 > 0 && v0 == 0x1::vector::length<u64>(&arg1), 304);
        let v1 = 0;
        let v2 = 0;
        let v3 = v2;
        let v4 = 0;
        while (v4 < v0) {
            let v5 = *0x1::vector::borrow<u64>(&arg0, v4);
            let v6 = *0x1::vector::borrow<u64>(&arg1, v4);
            if (v5 > 0 && v6 > v5) {
                let v7 = v6 - v5;
                if (v7 > v2) {
                    v3 = v7;
                    v1 = v5;
                };
            };
            v4 = v4 + 1;
        };
        assert!(v1 > 0 && v3 >= arg2, 102);
        v1
    }

    public fun pick_best_quote_u128(arg0: vector<u64>, arg1: vector<u64>, arg2: u64) : u128 {
        (pick_best_quote(arg0, arg1, arg2) as u128)
    }

    public fun repay_and_send_funds<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: address) : 0x2::balance::Balance<T0> {
        let v0 = 0x2::balance::value<T0>(&arg0);
        assert!(v0 >= arg1, 103);
        assert!(v0 - arg1 >= arg2, 102);
        0x2::balance::send_funds<T0>(arg0, arg3);
        0x2::balance::split<T0>(&mut arg0, arg1)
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

    public fun repay_split2_and_send_funds<T0>(arg0: 0x2::balance::Balance<T0>, arg1: u64, arg2: u64, arg3: u64, arg4: address) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T0>) {
        let v0 = 0x2::balance::value<T0>(&arg0);
        let v1 = (arg1 as u128) + (arg2 as u128);
        assert!((v0 as u128) >= v1, 103);
        assert!((((v0 as u128) - v1) as u64) >= arg3, 102);
        0x2::balance::send_funds<T0>(arg0, arg4);
        (0x2::balance::split<T0>(&mut arg0, arg1), 0x2::balance::split<T0>(&mut arg0, arg2))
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

    fun solve_clmm_to_db(arg0: u256, arg1: u256, arg2: u256, arg3: &vector<u64>, arg4: &vector<u64>, arg5: bool, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64) : u64 {
        assert!(arg6 < 1000000, 105);
        let v0 = 0x1::vector::length<u64>(arg3);
        let v1 = 0x1::vector::length<u64>(arg4);
        let v2 = if (v0 < v1) {
            v0
        } else {
            v1
        };
        assert!(v2 > 0 && arg2 > 0, 101);
        let (v3, v4, v5) = normalize_abc(arg0, arg1, arg2, 108);
        let v6 = if (arg11 == 0 || arg11 > 10000) {
            10000
        } else {
            (arg11 as u256)
        };
        let v7 = 0;
        let v8 = 0;
        let v9 = v8;
        let v10 = 0;
        let v11 = 0;
        while (v11 < v2) {
            let v12 = (*0x1::vector::borrow<u64>(arg3, v11) as u256);
            let v13 = (*0x1::vector::borrow<u64>(arg4, v11) as u256);
            if (v12 == 0 || v13 == 0) {
                v11 = v11 + 1;
                continue
            };
            let v14 = if (arg5) {
                v3 * v12 / 1000000000 * (1000000 - (arg6 as u256)) / 1000000
            } else {
                v3 * (1000000 - (arg6 as u256)) * 1000 / v12
            };
            if (v14 <= v4) {
                break
            };
            let (v15, v16, v17) = normalize_abc(v14, v4, v5, 124);
            if (v15 <= v16 || v17 == 0) {
                break
            };
            let v18 = isqrt_u256(v15 * v16);
            if (v18 <= v16) {
                break
            };
            let v19 = (v18 - v16) / v17 * v6 / 10000;
            let v20 = if (arg5) {
                v13
            } else {
                v13 * v12 / 1000000000
            };
            let v21 = v10 + v20;
            v10 = v21;
            let v22 = (arg8 as u256);
            let v23 = v22;
            if (v3 > v5 * v21) {
                let v24 = v3 - v5 * v21;
                if (v24 > 0) {
                    let v25 = v4 * v21 / v24;
                    if (v25 < v22) {
                        v23 = v25;
                    };
                };
            };
            let v26 = if (v19 < v23) {
                v19
            } else {
                v23
            };
            let v27 = v26;
            if (v26 > (arg8 as u256)) {
                v27 = (arg8 as u256);
            };
            if (v27 > 0) {
                let v28 = eval_db_l2_out(v3 * v27 / (v4 + v5 * v27), arg3, arg4, arg5, arg6, arg7);
                if (v28 > v27) {
                    let v29 = v28 - v27;
                    if (v29 > v8) {
                        v9 = v29;
                        v7 = v27;
                    };
                };
            };
            if (v19 < v23) {
                break
            };
            v11 = v11 + 1;
        };
        assert!(v7 >= (arg9 as u256) && v7 > 0, 101);
        assert!(v9 >= (arg10 as u256), 102);
        (v7 as u64)
    }

    fun solve_db_to_clmm(arg0: &vector<u64>, arg1: &vector<u64>, arg2: bool, arg3: u64, arg4: u64, arg5: u256, arg6: u256, arg7: u256, arg8: u64, arg9: u64, arg10: u64, arg11: u64) : u64 {
        assert!(arg3 < 1000000, 105);
        let v0 = 0x1::vector::length<u64>(arg0);
        let v1 = 0x1::vector::length<u64>(arg1);
        let v2 = if (v0 < v1) {
            v0
        } else {
            v1
        };
        assert!(v2 > 0 && arg7 > 0, 101);
        let (v3, v4, v5) = normalize_abc(arg5, arg6, arg7, 108);
        let v6 = 1000000 - (arg3 as u256);
        let v7 = if (arg4 > 1) {
            (arg4 as u256)
        } else {
            1
        };
        let v8 = if (arg11 == 0 || arg11 > 10000) {
            10000
        } else {
            (arg11 as u256)
        };
        let v9 = 0;
        let v10 = 0;
        let v11 = v10;
        let v12 = 0;
        let v13 = 0;
        let v14 = 0;
        while (v14 < v2) {
            let v15 = (*0x1::vector::borrow<u64>(arg0, v14) as u256);
            let v16 = (*0x1::vector::borrow<u64>(arg1, v14) as u256);
            if (v15 == 0 || v16 == 0) {
                v14 = v14 + 1;
                continue
            };
            let v17 = if (arg2) {
                v3 * v15 / 1000000000 * v6 / 1000000
            } else {
                v3 * v6 * 1000 / v15
            };
            if (v17 <= v4) {
                break
            };
            let (v18, v19, v20) = normalize_abc(v17, v4, v5, 124);
            if (v18 <= v19 || v20 == 0) {
                break
            };
            let v21 = isqrt_u256(v18 * v19);
            if (v21 <= v19) {
                break
            };
            let v22 = (v21 - v19) / v20 * v8 / 10000;
            let v23 = if (arg2) {
                v16 / v7 * v7
            } else {
                v16 / v7 * v7 * v15 / 1000000000
            };
            let v24 = if (arg2) {
                v23 * v15 / 1000000000 * v6 / 1000000
            } else {
                v16 / v7 * v7 * v6 / 1000000
            };
            let v25 = if (v22 <= v13) {
                v12
            } else if (v22 < v13 + v24 && v24 > 0) {
                let v26 = if (arg2) {
                    (v22 - v13) * 1000000000 * 1000000 / v15 * v6 / v7 * v7
                } else {
                    ((v22 - v13) * 1000000 / v6 / v7 * v7 * v15 + 1000000000 - 1) / 1000000000
                };
                v12 + v26
            } else {
                v12 + v23
            };
            let v27 = v25;
            if (v25 > (arg8 as u256)) {
                let v28 = (arg8 as u256);
                v27 = v28;
                if (arg2) {
                    v27 = v28 / v7 * v7;
                };
            };
            if (v27 > 0) {
                let v29 = eval_db_l2_out(v27, arg0, arg1, arg2, arg3, arg4);
                if (v29 > 0) {
                    let v30 = v3 * v29 / (v4 + v5 * v29);
                    if (v30 > v27) {
                        let v31 = v30 - v27;
                        if (v31 > v10) {
                            v11 = v31;
                            v9 = v27;
                        };
                    };
                };
            };
            let v32 = v12 + v23;
            v12 = v32;
            let v33 = v13 + v24;
            v13 = v33;
            if (v22 < v33 || v32 >= (arg8 as u256)) {
                break
            };
            v14 = v14 + 1;
        };
        assert!(v9 >= (arg9 as u256) && v9 > 0, 101);
        assert!(v11 >= (arg10 as u256), 102);
        (v9 as u64)
    }

    fun solve_opt_dx(arg0: u256, arg1: u256, arg2: u256, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : u64 {
        let (v0, v1, v2) = normalize_abc(arg0, arg1, arg2, 124);
        assert!(v0 > v1 && v2 > 0, 101);
        let v3 = isqrt_u256(v0 * v1);
        assert!(v3 > v1, 101);
        let v4 = (v3 - v1) / v2;
        let v5 = if (arg6 == 0 || arg6 > 10000) {
            10000
        } else {
            (arg6 as u256)
        };
        let v6 = v4 * v5 / 10000;
        let v7 = v6;
        if (v6 > (arg3 as u256)) {
            v7 = (arg3 as u256);
        };
        let v8 = if (v7 < (arg4 as u256)) {
            if (arg4 > 0) {
                arg4 <= arg3
            } else {
                false
            }
        } else {
            false
        };
        if (v8) {
            v7 = (arg4 as u256);
        };
        assert!(v7 >= (arg4 as u256) && v7 > 0, 104);
        let v9 = v0 * v7 / (v1 + v2 * v7);
        let v10 = v9 > v7 && v9 - v7 >= (arg5 as u256);
        if (!v10) {
            let v11 = v4;
            if (v4 > (arg3 as u256)) {
                v11 = (arg3 as u256);
            };
            let v12 = if (v11 < (arg4 as u256)) {
                if (arg4 > 0) {
                    arg4 <= arg3
                } else {
                    false
                }
            } else {
                false
            };
            if (v12) {
                v11 = (arg4 as u256);
            };
            let v13 = v0 * v11 / (v1 + v2 * v11);
            let v14 = if (v11 >= (arg4 as u256)) {
                if (v11 > 0) {
                    if (v13 > v11) {
                        v13 - v11 >= (arg5 as u256)
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            assert!(v14, 102);
            return (v11 as u64)
        };
        (v7 as u64)
    }

    // decompiled from Move bytecode v7
}

