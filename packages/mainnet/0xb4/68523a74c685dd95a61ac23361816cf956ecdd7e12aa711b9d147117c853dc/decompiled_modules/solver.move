module 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::solver {
    struct Segment has copy, drop {
        a: u256,
        b: u256,
        c: u256,
        cap_in: u64,
    }

    struct HopCurve has copy, drop {
        segs: vector<Segment>,
    }

    struct Plan has drop {
        start: vector<u64>,
        now: vector<u64>,
        deep_cost: vector<u64>,
        best_in: u64,
        best_net: u64,
        active: bool,
    }

    fun advance_sqrt_price(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: u64) : u128 {
        let v0 = if (arg4 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg0 == 0) {
            true
        } else {
            arg2 >= 1000000
        };
        if (v0) {
            return arg0
        };
        let v1 = (arg4 as u256) * ((1000000 - arg2) as u256) / (1000000 as u256);
        if (v1 == 0) {
            return arg0
        };
        let v2 = (arg0 as u256);
        let v3 = (arg1 as u256);
        if (arg3) {
            let v5 = v3 * v2;
            let v6 = if (v5 < 6277101735386680763835789423207666416102355444464034512896) {
                (v5 << 64) / ((v3 << 64) + v1 * v2)
            } else {
                v5 / (v3 + (v1 * v2 >> 64))
            };
            if (v6 == 0) {
                1
            } else if (v6 > 340282366920938463463374607431768211455) {
                (340282366920938463463374607431768211455 as u128)
            } else {
                (v6 as u128)
            }
        } else {
            let v7 = v2 + (v1 << 64) / v3;
            if (v7 > 340282366920938463463374607431768211455) {
                (340282366920938463463374607431768211455 as u128)
            } else {
                (v7 as u128)
            }
        }
    }

    public fun break_even_price_q96(arg0: &HopCurve, arg1: u64) : u128 {
        if (arg1 >= 1000000) {
            return 0
        };
        let v0 = 0x1::vector::length<Segment>(&arg0.segs);
        let v1 = 0;
        while (v1 < v0 && 0x1::vector::borrow<Segment>(&arg0.segs, v1).cap_in == 0) {
            v1 = v1 + 1;
        };
        if (v1 >= v0) {
            return 0
        };
        let v2 = 0x1::vector::borrow<Segment>(&arg0.segs, v1);
        if (v2.a == 0 || v2.b == 0) {
            return 0
        };
        let v3 = (v2.b << 96) * (1000000 as u256) / v2.a * ((1000000 - arg1) as u256);
        if (v3 > 340282366920938463463374607431768211455) {
            (340282366920938463463374607431768211455 as u128)
        } else {
            (v3 as u128)
        }
    }

    public fun build_clmm_hinted(arg0: u128, arg1: u128, arg2: u64, arg3: bool, arg4: vector<u64>, arg5: vector<u128>) : HopCurve {
        let v0 = 0x1::vector::length<u64>(&arg4);
        let v1 = 0x1::vector::length<u128>(&arg5);
        assert!(v1 <= v0 && v0 <= v1 + 1, 21);
        let v2 = 0x1::vector::empty<Segment>();
        let v3 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else {
            arg2 >= 1000000
        };
        if (v3) {
            return HopCurve{segs: v2}
        };
        if (v0 == 0) {
            let v4 = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_clmm(arg0, arg1, arg2, arg3);
            let (v5, v6, v7) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&v4);
            if (v5 > 0 && v6 > 0) {
                let v8 = Segment{
                    a      : v5,
                    b      : v6,
                    c      : v7,
                    cap_in : 18446744073709551615,
                };
                0x1::vector::push_back<Segment>(&mut v2, v8);
            };
            return HopCurve{segs: v2}
        };
        let v9 = arg0;
        let v10 = arg1;
        let v11 = 0;
        while (v11 < v0) {
            if (v10 == 0 || v9 == 0) {
                break
            };
            let v12 = *0x1::vector::borrow<u64>(&arg4, v11);
            if (v12 > 0) {
                let v13 = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_clmm(v9, v10, arg2, arg3);
                let (v14, v15, v16) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&v13);
                if (v14 == 0 || v15 == 0) {
                    break
                };
                let v17 = Segment{
                    a      : v14,
                    b      : v15,
                    c      : v16,
                    cap_in : v12,
                };
                0x1::vector::push_back<Segment>(&mut v2, v17);
                v9 = advance_sqrt_price(v9, v10, arg2, arg3, v12);
            };
            if (v11 < v1) {
                v10 = *0x1::vector::borrow<u128>(&arg5, v11);
            };
            v11 = v11 + 1;
        };
        let v18 = if (v1 == v0) {
            if (v10 > 0) {
                v9 > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v18) {
            let v19 = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_clmm(v9, v10, arg2, arg3);
            let (v20, v21, v22) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&v19);
            if (v20 > 0 && v21 > 0) {
                let v23 = Segment{
                    a      : v20,
                    b      : v21,
                    c      : v22,
                    cap_in : 18446744073709551615,
                };
                0x1::vector::push_back<Segment>(&mut v2, v23);
            };
        };
        HopCurve{segs: v2}
    }

    public fun choose_best_abort(arg0: &mut Plan, arg1: &mut Plan) {
        assert!(arg0.active || arg1.active, 20);
        if (arg0.active && arg1.active) {
            if (arg0.best_net >= arg1.best_net) {
                arg1.active = false;
                arg1.best_in = 0;
                arg1.best_net = 0;
            } else {
                arg0.active = false;
                arg0.best_in = 0;
                arg0.best_net = 0;
            };
        } else if (arg0.active) {
            arg1.active = false;
            arg1.best_in = 0;
            arg1.best_net = 0;
        } else {
            arg0.active = false;
            arg0.best_in = 0;
            arg0.best_net = 0;
        };
    }

    fun eval_curve_u256(arg0: 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::Curve, arg1: u256) : u256 {
        let (v0, v1, v2) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&arg0);
        let v3 = if (v0 == 0) {
            true
        } else if (v1 == 0) {
            true
        } else {
            arg1 == 0
        };
        if (v3) {
            0
        } else {
            v0 * arg1 / (v1 + v2 * arg1)
        }
    }

    public fun hop_eval(arg0: &HopCurve, arg1: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = 0;
        let v1 = 0;
        while (v0 < 0x1::vector::length<Segment>(&arg0.segs) && arg1 > 0) {
            let v2 = 0x1::vector::borrow<Segment>(&arg0.segs, v0);
            if (v2.a == 0 || v2.b == 0) {
                break
            };
            let v3 = if (arg1 > v2.cap_in) {
                v2.cap_in
            } else {
                arg1
            };
            if (v3 > 0) {
                let v4 = (v3 as u256);
                v1 = v1 + v2.a * v4 / (v2.b + v2.c * v4);
                arg1 = arg1 - v3;
            };
            v0 = v0 + 1;
        };
        if (v1 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v1 as u64)
        }
    }

    public fun hop_from_segments(arg0: vector<Segment>) : HopCurve {
        HopCurve{segs: arg0}
    }

    public fun hop_segments_len(arg0: &HopCurve) : u64 {
        0x1::vector::length<Segment>(&arg0.segs)
    }

    public fun hop_single(arg0: 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::Curve, arg1: u64) : HopCurve {
        let (v0, v1, v2) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&arg0);
        let v3 = 0x1::vector::empty<Segment>();
        let v4 = if (v0 > 0) {
            if (v1 > 0) {
                arg1 > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v4) {
            let v5 = Segment{
                a      : v0,
                b      : v1,
                c      : v2,
                cap_in : arg1,
            };
            0x1::vector::push_back<Segment>(&mut v3, v5);
        };
        HopCurve{segs: v3}
    }

    fun local_opt_dx(arg0: 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::Curve, arg1: u64) : u64 {
        let (v0, v1, v2) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&arg0);
        let v3 = if (v0 <= v1) {
            true
        } else if (v1 == 0) {
            true
        } else {
            arg1 == 0
        };
        if (v3) {
            return 0
        };
        if (v2 == 0) {
            return arg1
        };
        let v4 = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::isqrt(v0 * v1);
        if (v4 <= v1) {
            return 0
        };
        let v5 = (v4 - v1) / v2;
        if (v5 >= (arg1 as u256)) {
            arg1
        } else {
            (v5 as u64)
        }
    }

    fun msb_pos(arg0: u256) : u8 {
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
        v2
    }

    public fun new_segment(arg0: u256, arg1: u256, arg2: u256, arg3: u64) : Segment {
        let v0 = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::normalize_parts(arg0, arg1, arg2);
        let (v1, v2, v3) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&v0);
        Segment{
            a      : v1,
            b      : v2,
            c      : v3,
            cap_in : arg3,
        }
    }

    public fun pick_abort(arg0: &mut Plan, arg1: u64, arg2: u128) : u64 {
        select_soft(arg0, arg1, arg2);
        assert!(arg0.active && arg0.best_in > 0, 20);
        arg0.best_in
    }

    public fun plan_active(arg0: &Plan) : bool {
        arg0.active
    }

    public fun plan_best_in(arg0: &Plan) : u64 {
        arg0.best_in
    }

    public fun plan_best_net(arg0: &Plan) : u64 {
        arg0.best_net
    }

    public fun plan_cur(arg0: &Plan, arg1: u64) : u64 {
        assert!(arg1 < 0x1::vector::length<u64>(&arg0.start), 22);
        *0x1::vector::borrow<u64>(&arg0.now, arg1)
    }

    public fun plan_len(arg0: &Plan) : u64 {
        0x1::vector::length<u64>(&arg0.start)
    }

    public fun plan_new(arg0: vector<u64>) : Plan {
        let v0 = vector[];
        let v1 = 0;
        while (v1 < 0x1::vector::length<u64>(&arg0)) {
            0x1::vector::push_back<u64>(&mut v0, 0);
            v1 = v1 + 1;
        };
        Plan{
            start     : arg0,
            now       : arg0,
            deep_cost : v0,
            best_in   : 0,
            best_net  : 0,
            active    : false,
        }
    }

    public fun plan_probe_in(arg0: &Plan, arg1: u64) : u64 {
        assert!(arg1 < 0x1::vector::length<u64>(&arg0.start), 22);
        let v0 = *0x1::vector::borrow<u64>(&arg0.now, arg1);
        if (v0 == 0) {
            1
        } else {
            v0
        }
    }

    public fun plan_step(arg0: &mut Plan, arg1: u64, arg2: u64, arg3: u64, arg4: bool) {
        assert!(arg1 < 0x1::vector::length<u64>(&arg0.start), 22);
        let v0 = if (*0x1::vector::borrow<u64>(&arg0.now, arg1) == 0) {
            true
        } else if (arg4) {
            true
        } else {
            arg2 == 0
        };
        if (v0) {
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, arg1) = 0;
            return
        };
        if (arg3 > 18446744073709551615 - *0x1::vector::borrow<u64>(&arg0.deep_cost, arg1)) {
            *0x1::vector::borrow_mut<u64>(&mut arg0.now, arg1) = 0;
            return
        };
        *0x1::vector::borrow_mut<u64>(&mut arg0.now, arg1) = arg2;
        *0x1::vector::borrow_mut<u64>(&mut arg0.deep_cost, arg1) = *0x1::vector::borrow<u64>(&arg0.deep_cost, arg1) + arg3;
    }

    public fun screen_restart(arg0: &mut Plan, arg1: u64) {
        let v0 = 0;
        let v1 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.start)) {
            let v2 = *0x1::vector::borrow<u64>(&arg0.start, v0);
            let v3 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            let v4 = if (v2 > 0) {
                if (v3 > v2) {
                    arg1 == 0 || v3 - v2 >= arg1
                } else {
                    false
                }
            } else {
                false
            };
            if (v4) {
                v1 = v1 + 1;
            } else {
                *0x1::vector::borrow_mut<u64>(&mut arg0.now, v0) = 0;
            };
            v0 = v0 + 1;
        };
        assert!(v1 > 0, 20);
    }

    public fun select_soft(arg0: &mut Plan, arg1: u64, arg2: u128) {
        arg0.best_in = 0;
        arg0.best_net = 0;
        arg0.active = false;
        let v0 = 0;
        while (v0 < 0x1::vector::length<u64>(&arg0.start)) {
            let v1 = *0x1::vector::borrow<u64>(&arg0.start, v0);
            let v2 = *0x1::vector::borrow<u64>(&arg0.now, v0);
            if (v1 > 0 && v2 > v1) {
                let v3 = ((v2 - v1) as u256);
                let v4 = (arg1 as u256) + 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::deep_cost(*0x1::vector::borrow<u64>(&arg0.deep_cost, v0), arg2);
                if (v3 > v4) {
                    let v5 = v3 - v4;
                    let v6 = if (v5 > 18446744073709551615) {
                        18446744073709551615
                    } else {
                        (v5 as u64)
                    };
                    if (v6 > arg0.best_net) {
                        arg0.best_net = v6;
                        arg0.best_in = v1;
                        arg0.active = true;
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    fun shift_segment(arg0: &Segment, arg1: u64) : 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::Curve {
        if (arg0.a == 0 || arg0.b == 0) {
            return 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::normalize_parts(0, 0, 0)
        };
        if (arg1 == 0 || arg0.c == 0) {
            return 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::normalize_parts(arg0.a, arg0.b, arg0.c)
        };
        let v0 = arg0.b + arg0.c * (arg1 as u256);
        if (v0 < 340282366920938463463374607431768211456) {
            0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::normalize_parts(arg0.a * arg0.b, v0 * v0, v0 * arg0.c)
        } else {
            let v2 = msb_pos(v0) - 127;
            let v3 = arg0.a * arg0.b / (v0 >> v2);
            if (v3 == 0) {
                0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::normalize_parts(0, 0, 0)
            } else {
                0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::normalize_parts(v3, v0 << v2, arg0.c << v2)
            }
        }
    }

    public fun solve_piecewise_2hop(arg0: &HopCurve, arg1: &HopCurve, arg2: u64, arg3: u64) : u64 {
        let v0 = if (arg2 == 0) {
            true
        } else if (0x1::vector::is_empty<Segment>(&arg0.segs)) {
            true
        } else {
            0x1::vector::is_empty<Segment>(&arg1.segs)
        };
        if (v0) {
            return 0
        };
        let v1 = 0;
        let v2 = 0;
        let v3 = 0;
        let v4 = 0;
        let v5 = 0;
        let v6 = 0;
        let v7 = 0;
        let v8 = 0;
        let v9 = v8;
        loop {
            let v10 = if (v1 < 0x1::vector::length<Segment>(&arg0.segs)) {
                if (v2 < 0x1::vector::length<Segment>(&arg1.segs)) {
                    v5 < arg2
                } else {
                    false
                }
            } else {
                false
            };
            if (v10) {
                let v11 = 0x1::vector::borrow<Segment>(&arg0.segs, v1);
                let v12 = 0x1::vector::borrow<Segment>(&arg1.segs, v2);
                let v13 = if (v11.a == 0) {
                    true
                } else if (v11.b == 0) {
                    true
                } else if (v12.a == 0) {
                    true
                } else {
                    v12.b == 0
                };
                if (v13) {
                    break
                };
                if (v3 >= v11.cap_in) {
                    v1 = v1 + 1;
                    v3 = 0;
                    continue
                };
                if (v4 >= v12.cap_in) {
                    v2 = v2 + 1;
                    v4 = 0;
                    continue
                };
                let v14 = arg2 - v5;
                let v15 = v11.cap_in - v3;
                let v16 = if (v15 < v14) {
                    v15
                } else {
                    v14
                };
                let v17 = shift_segment(v11, v3);
                let v18 = shift_segment(v12, v4);
                let v19 = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::compose(v17, v18);
                let (v20, v21, _) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&v19);
                if (v20 == 0 || v21 == 0) {
                    break
                };
                let v23 = ((v12.cap_in - v4) as u256);
                let (v24, v25) = if (eval_curve_u256(v17, (v16 as u256)) <= v23) {
                    (false, v16)
                } else {
                    let (v26, v27, v28) = 0xb468523a74c685dd95a61ac23361816cf956ecdd7e12aa711b9d147117c853dc::arb::curve_parts(&v17);
                    let v29 = v23 * v28;
                    let (v30, v31) = if (v26 <= v29) {
                        (v16, false)
                    } else {
                        let v32 = v23 * v27 / (v26 - v29);
                        let v33 = if (v32 >= (v16 as u256)) {
                            v16
                        } else {
                            (v32 as u64)
                        };
                        (v33, true)
                    };
                    (v31, v30)
                };
                if (v25 == 0) {
                    if (v24) {
                        v2 = v2 + 1;
                        v4 = 0;
                        continue
                    };
                    v1 = v1 + 1;
                    v3 = 0;
                    continue
                };
                let v34 = local_opt_dx(v19, v25);
                if (v34 > 0) {
                    let v35 = v6 + eval_curve_u256(v18, eval_curve_u256(v17, (v34 as u256)));
                    let v36 = v5 + v34;
                    if (v35 > (v36 as u256)) {
                        let v37 = v35 - (v36 as u256);
                        if (v37 > v8) {
                            v9 = v37;
                            v7 = v36;
                        };
                    };
                };
                if (v34 < v25) {
                    break
                };
                let v38 = eval_curve_u256(v17, (v25 as u256));
                v5 = v5 + v25;
                v6 = v6 + eval_curve_u256(v18, v38);
                if (v24) {
                    v2 = v2 + 1;
                    v4 = 0;
                    let v39 = v3 + v25;
                    v3 = v39;
                    if (v39 >= v11.cap_in) {
                        v1 = v1 + 1;
                        v3 = 0;
                        continue
                    } else {
                        continue
                    };
                };
                v1 = v1 + 1;
                v3 = 0;
                if (v38 >= v23) {
                    v2 = v2 + 1;
                    v4 = 0;
                    continue
                };
                v4 = v4 + (v38 as u64);
            } else {
                break
            };
        };
        if (v7 > 0 && v9 >= (arg3 as u256)) {
            v7
        } else {
            0
        }
    }

    public fun solve_piecewise_2hop_abort(arg0: &HopCurve, arg1: &HopCurve, arg2: u64, arg3: u64) : u64 {
        let v0 = solve_piecewise_2hop(arg0, arg1, arg2, arg3);
        assert!(v0 > 0, 20);
        v0
    }

    // decompiled from Move bytecode v7
}

