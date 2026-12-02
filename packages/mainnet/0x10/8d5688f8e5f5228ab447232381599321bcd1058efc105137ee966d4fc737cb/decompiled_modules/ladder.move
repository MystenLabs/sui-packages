module 0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::ladder {
    struct Grid has drop {
        candidates: vector<Candidate>,
    }

    struct Candidate has drop {
        input: u64,
        output: u64,
        cost: u128,
    }

    fun add_deep_cost(arg0: &mut Candidate, arg1: u64, arg2: u64) {
        arg0.cost = 0x1::u128::min(arg0.cost + ((arg1 as u128) * (arg2 as u128) + 1000000000 - 1) / 1000000000, 18446744073709551616);
    }

    public fun bluefin<T0, T1>(arg0: &mut Grid, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: bool, arg3: u128) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v1 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v0);
            if (v1.output > 0) {
                let v2 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::calculate_swap_results<T0, T1>(arg1, arg2, true, v1.output, arg3);
                v1.output = usable(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_is_exceed(&v2), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_swap_result_amount_calculated(&v2));
            };
            v0 = v0 + 1;
        };
    }

    public fun book_deep_fee<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        check_deep_price(arg3);
        quote_book<T0, T1>(arg0, arg1, arg2, true, arg3, arg4);
    }

    public fun book_input_fee<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        quote_book<T0, T1>(arg0, arg1, arg2, false, 0, arg3);
    }

    public fun book_managed<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) {
        check_deep_price(arg3);
        check_deep_price(arg5);
        quote_book_funded<T0, T1>(arg0, arg1, arg2, arg6, arg3, arg4, arg5, arg7);
    }

    public fun book_managed_fee_free<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        0x922efd813059dd8fea6b3f2a2bde300362cf0efd619c3610d33b3e98a912c8a6::route::check_fee_free_deep_assets<T0, T1>();
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v4 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v3);
            let v5 = if (arg2) {
                v4.output / v1 * v1
            } else {
                v4.output
            };
            v4.output = 0;
            if (v5 > 0 && (!arg2 || v5 >= v2)) {
                let (v6, v7) = if (arg2) {
                    (v5, 0)
                } else {
                    (0, v5)
                };
                let (v8, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v6, v7, arg3);
                if (v10 == 0) {
                    if (arg2 && v8 == 0) {
                        v4.output = v9;
                    };
                    let v11 = if (!arg2) {
                        if (v8 >= v2) {
                            v8 % v1 == 0
                        } else {
                            false
                        }
                    } else {
                        false
                    };
                    if (v11) {
                        v4.output = v8;
                    };
                };
            };
            v3 = v3 + 1;
        };
    }

    public fun book_sponsored<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        quote_book_funded<T0, T1>(arg0, arg1, arg2, arg3, 0, 0, 0, arg4);
    }

    public fun cetus<T0, T1>(arg0: &mut Grid, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v1 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v0);
            if (v1.output > 0) {
                let v2 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculate_swap_result<T0, T1>(arg1, arg2, true, v1.output);
                v1.output = usable(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_is_exceed(&v2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::calculated_swap_result_amount_out(&v2));
            };
            v0 = v0 + 1;
        };
    }

    fun check_deep_price(arg0: u64) {
        assert!(arg0 > 0, 114);
    }

    public fun new(arg0: u64, arg1: vector<u16>) : Grid {
        let v0 = if (0x1::vector::is_empty<u16>(&arg1)) {
            vector[600, 1500, 3000, 5000, 7500, 10000]
        } else {
            arg1
        };
        let v1 = v0;
        let v2 = 0x1::vector::length<u16>(&v1);
        assert!(v2 <= 8, 111);
        let v3 = 0x1::vector::empty<Candidate>();
        let v4 = 0;
        while (v4 < v2) {
            let v5 = *0x1::vector::borrow<u16>(&v1, v4);
            assert!(v5 > 0 && (v5 as u128) <= 10000, 111);
            let v6 = (((arg0 as u128) * (v5 as u128) / 10000) as u64);
            if (v6 > 0) {
                let v7 = Candidate{
                    input  : v6,
                    output : v6,
                    cost   : 0,
                };
                0x1::vector::push_back<Candidate>(&mut v3, v7);
            };
            v4 = v4 + 1;
        };
        assert!(!0x1::vector::is_empty<Candidate>(&v3), 112);
        Grid{candidates: v3}
    }

    public fun pick(arg0: &Grid, arg1: u64) : (u64, u64) {
        let v0 = 0;
        let v1 = 0;
        let v2 = 0;
        while (v2 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v3 = 0x1::vector::borrow<Candidate>(&arg0.candidates, v2);
            let v4 = (v3.input as u128) + v3.cost;
            if ((v3.output as u128) > v4 + (v1 as u128)) {
                v0 = v3.input;
                v1 = (((v3.output as u128) - v4) as u64);
            };
            v2 = v2 + 1;
        };
        assert!(v0 > 0 && v1 >= arg1, 113);
        (v0, v1)
    }

    fun quote_book<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v4 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v3);
            if (v4.output > 0) {
                let v5 = if (arg2 && arg3) {
                    v4.output / v1 * v1
                } else {
                    v4.output
                };
                v4.output = 0;
                if (v5 > 0 && (!arg2 || v5 >= v2)) {
                    let (v6, v7) = if (arg2) {
                        (v5, 0)
                    } else {
                        (0, v5)
                    };
                    let (v8, v9, v10) = if (arg3) {
                        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v6, v7, arg5)
                    } else {
                        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out_input_fee<T0, T1>(arg1, v6, v7, arg5)
                    };
                    let v11 = if (arg2) {
                        v9
                    } else {
                        v8
                    };
                    let v12 = if (arg2) {
                        v5 - v8
                    } else {
                        v8
                    };
                    if (v12 >= v2 && v11 > 0) {
                        v4.output = v11;
                        add_deep_cost(v4, v10, arg4);
                    };
                };
            };
            v3 = v3 + 1;
        };
    }

    fun quote_book_funded<T0, T1>(arg0: &mut Grid, arg1: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) {
        let (_, v1, v2) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v3 = 0;
        while (v3 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v4 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v3);
            if (v4.output > 0) {
                let v5 = if (arg2) {
                    v4.output / v1 * v1
                } else {
                    v4.output
                };
                v4.output = 0;
                if (v5 > 0 && (!arg2 || v5 >= v2)) {
                    let (v6, v7) = if (arg2) {
                        (v5, 0)
                    } else {
                        (0, v5)
                    };
                    let (v8, v9, v10) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quantity_out<T0, T1>(arg1, v6, v7, arg7);
                    let v11 = if (arg6 == 0) {
                        v10
                    } else {
                        tier_fee(v10, arg5, arg6)
                    };
                    let v12 = if (v11 <= arg3) {
                        let v13 = if (arg2) {
                            v5 - v8
                        } else {
                            v8
                        };
                        v13 >= v2
                    } else {
                        false
                    };
                    if (v12) {
                        let v14 = if (arg2) {
                            v9
                        } else {
                            v8
                        };
                        v4.output = v14;
                        add_deep_cost(v4, v11, arg4);
                    };
                };
            };
            v3 = v3 + 1;
        };
    }

    fun tier_fee(arg0: u64, arg1: u64, arg2: u64) : u64 {
        ((((arg0 as u128) * (0x1::u64::min(arg1, arg2) as u128) + (arg2 as u128) - 1) / (arg2 as u128)) as u64)
    }

    public fun turbos<T0, T1, T2>(arg0: &mut Grid, arg1: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg2: bool, arg3: u128) {
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg1);
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_current_index<T0, T1, T2>(arg1);
        let v2 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg1);
        let v3 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg1);
        let v4 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_tick_spacing<T0, T1, T2>(arg1);
        let v5 = 0;
        while (v5 < 0x1::vector::length<Candidate>(&arg0.candidates)) {
            let v6 = 0x1::vector::borrow_mut<Candidate>(&mut arg0.candidates, v5);
            if (v6.output > 0) {
                v6.output = turbos_quote<T0, T1, T2>(arg1, arg2, arg3, v0, v1, v2, v3, v4, v6.output);
            };
            v5 = v5 + 1;
        };
    }

    fun turbos_output(arg0: u128, arg1: u128) : u64 {
        if (arg0 == 0 && arg1 <= 18446744073709551615) {
            (arg1 as u64)
        } else {
            0
        }
    }

    fun turbos_quote<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: u128, arg3: u128, arg4: 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::I32, arg5: u128, arg6: u32, arg7: u32, arg8: u64) : u64 {
        if (arg1 && arg3 <= arg2 || arg3 >= arg2) {
            return 0
        };
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::get_min_tick(arg7);
        let v1 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::get_max_tick(arg7);
        let v2 = (arg8 as u128);
        let v3 = 0;
        let v4 = 0;
        loop {
            let v5 = if (v2 > 0) {
                if (v4 < 8) {
                    arg3 != arg2
                } else {
                    false
                }
            } else {
                false
            };
            if (v5) {
                let (v6, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::next_initialized_tick_within_one_word<T0, T1, T2>(arg0, arg4, arg1);
                let v8 = if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::lt(v6, v0)) {
                    v0
                } else if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::gt(v6, v1)) {
                    v1
                } else {
                    v6
                };
                let v9 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_tick::sqrt_price_from_tick_index(v8);
                let v10 = if (arg1) {
                    0x1::u128::max(v9, arg2)
                } else {
                    0x1::u128::min(v9, arg2)
                };
                if (arg1 && v10 > arg3 || v10 < arg3) {
                    return 0
                };
                let (v11, v12, v13, v14) = if (arg5 == 0) {
                    (0, v10, 0, 0)
                } else {
                    let (v15, v16, v17, v18) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::math_swap::compute_swap(arg3, v10, arg5, v2, true, arg6);
                    (v18, v15, v16, v17)
                };
                if (v13 + v11 > v2) {
                    return 0
                };
                let v19 = v2 - v13;
                v2 = v19 - v11;
                v3 = v3 + v14;
                arg3 = v12;
                if (v12 == v9) {
                    if (v7 && v6 == v8) {
                        let v20 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick_liquidity_net(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_tick<T0, T1, T2>(arg0, v8));
                        let v21 = if (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::is_neg(v20) != arg1) {
                            arg5 - 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::abs_u128(v20)
                        } else {
                            arg5 + 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i128::abs_u128(v20)
                        };
                        arg5 = v21;
                    };
                    let v22 = if (arg1) {
                        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::sub(v8, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::i32::from(1))
                    } else {
                        v8
                    };
                    arg4 = v22;
                };
                v4 = v4 + 1;
            } else {
                break
            };
        };
        turbos_output(v2, v3)
    }

    fun usable(arg0: bool, arg1: u64) : u64 {
        if (arg0) {
            0
        } else {
            arg1
        }
    }

    // decompiled from Move bytecode v7
}

