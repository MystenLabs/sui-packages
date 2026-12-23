module 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver {
    struct Segment has copy, drop, store {
        x: u256,
        y: u256,
        capacity: u256,
    }

    struct HopCurve has copy, drop, store {
        segments: vector<Segment>,
    }

    struct RouteSolver has drop {
        hops: vector<HopCurve>,
    }

    struct Solution has copy, drop, store {
        amount_in: u64,
        amount_out: u64,
        segments_used: u64,
        budget_limited: bool,
    }

    public fun compose(arg0: &vector<Segment>) : (u256, u256, u256, u64) {
        let v0 = 0x1::vector::length<Segment>(arg0);
        assert!(v0 >= 2, 503);
        let v1 = 0x1::vector::borrow<Segment>(arg0, 0);
        let v2 = v1.x;
        let v3 = v1.y;
        let v4 = v1.capacity;
        let v5 = 1;
        while (v5 < v0 && v4 != 0) {
            let v6 = 0x1::vector::borrow<Segment>(arg0, v5);
            let v7 = v6.capacity;
            if (v7 == 0) {
                return (0, 0, 0, v5)
            };
            if (v3 > v7) {
                let v8 = v7 - (v7 >> 16);
                if (v8 == 0 || v3 <= v8) {
                    return (0, 0, 0, v5)
                };
                let v9 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v2, v8, v3 - v8);
                if (v9 < v4) {
                    v4 = v9;
                };
            };
            if (v6.x > 115792089237316195423570985008687907853269984665640564039457584007913129639935 - v3) {
                let v10 = (v6.x >> 1) + (v3 >> 1) + (v6.x & v3 & 1);
                v2 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v2, v6.x >> 1, v10);
                let v11 = v3 >> 1;
                v3 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v11, v6.y, v10);
            } else {
                let v12 = v6.x + v3;
                if (v12 == 0) {
                    return (0, 0, 0, v5)
                };
                v2 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v2, v6.x, v12);
                v3 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v3, v6.y, v12);
            };
            v5 = v5 + 1;
        };
        (v2, v3, v4, 0)
    }

    public fun curve_len(arg0: &HopCurve) : u64 {
        0x1::vector::length<Segment>(&arg0.segments)
    }

    public fun hop_count(arg0: &RouteSolver) : u64 {
        0x1::vector::length<HopCurve>(&arg0.hops)
    }

    public fun new_curve() : HopCurve {
        HopCurve{segments: 0x1::vector::empty<Segment>()}
    }

    public fun new_route() : RouteSolver {
        RouteSolver{hops: 0x1::vector::empty<HopCurve>()}
    }

    public fun push_clmm_segment(arg0: &mut HopCurve, arg1: u128, arg2: u128, arg3: u128, arg4: u64, arg5: bool) {
        let (v0, v1, v2) = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::clmm_segment_xyc(arg1, arg2, arg3, arg4, arg5);
        push_segment(arg0, v0, v1, v2);
    }

    public fun push_clmm_single_tick(arg0: &mut RouteSolver, arg1: u128, arg2: u128, arg3: u128, arg4: u64, arg5: bool) {
        let v0 = new_curve();
        let v1 = &mut v0;
        push_clmm_segment(v1, arg1, arg2, arg3, arg4, arg5);
        push_hop(arg0, v0);
    }

    public fun push_cpmm_curve(arg0: &mut RouteSolver, arg1: u256, arg2: u256, arg3: u64, arg4: u256) {
        let v0 = new_curve();
        let v1 = if (arg1 > 0) {
            if (arg2 > 0) {
                (arg3 as u256) < 1000000
            } else {
                false
            }
        } else {
            false
        };
        if (v1) {
            let v2 = if (arg4 == 0) {
                115792089237316195423570985008687907853269984665640564039457584007913129639935
            } else {
                arg4
            };
            let v3 = &mut v0;
            push_segment(v3, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(arg1, 1000000, 1000000 - (arg3 as u256)), arg2, v2);
        };
        push_hop(arg0, v0);
    }

    public fun push_hop(arg0: &mut RouteSolver, arg1: HopCurve) {
        0x1::vector::push_back<HopCurve>(&mut arg0.hops, arg1);
    }

    public fun push_linear_curve(arg0: &mut RouteSolver, arg1: u64, arg2: u64) {
        let v0 = new_curve();
        let v1 = &mut v0;
        push_linear_segment(v1, arg1, arg2);
        push_hop(arg0, v0);
    }

    public fun push_linear_segment(arg0: &mut HopCurve, arg1: u64, arg2: u64) {
        if (arg1 > 0 && arg2 > 0) {
            let v0 = (arg1 as u256);
            let v1 = Segment{
                x        : v0 << 64,
                y        : (arg2 as u256) << 64,
                capacity : v0,
            };
            0x1::vector::push_back<Segment>(&mut arg0.segments, v1);
        };
    }

    public fun push_segment(arg0: &mut HopCurve, arg1: u256, arg2: u256, arg3: u256) {
        let v0 = if (arg1 > 0) {
            if (arg2 > 0) {
                arg3 > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v0) {
            let v1 = Segment{
                x        : arg1,
                y        : arg2,
                capacity : arg3,
            };
            0x1::vector::push_back<Segment>(&mut arg0.segments, v1);
        };
    }

    public fun solution_amount_in(arg0: &Solution) : u64 {
        arg0.amount_in
    }

    public fun solution_amount_out(arg0: &Solution) : u64 {
        arg0.amount_out
    }

    public fun solution_budget_limited(arg0: &Solution) : bool {
        arg0.budget_limited
    }

    public fun solution_segments_used(arg0: &Solution) : u64 {
        arg0.segments_used
    }

    public fun solve(arg0: &RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64) : u64 {
        let v0 = solve_details(arg0, arg1, arg4);
        assert!(v0.amount_in > 0 && v0.amount_in >= arg3, 502);
        assert!(v0.amount_out > v0.amount_in, 502);
        assert!(v0.amount_out - v0.amount_in >= arg2, 502);
        v0.amount_in
    }

    public fun solve_details(arg0: &RouteSolver, arg1: u64, arg2: u64) : Solution {
        let v0 = 0x1::vector::length<HopCurve>(&arg0.hops);
        assert!(v0 >= 2, 503);
        let v1 = 0x1::vector::empty<Segment>();
        let v2 = 0x1::vector::empty<u64>();
        let v3 = 0;
        while (v3 < v0) {
            let v4 = 0x1::vector::borrow<HopCurve>(&arg0.hops, v3);
            if (0x1::vector::is_empty<Segment>(&v4.segments)) {
                return Solution{
                    amount_in      : 0,
                    amount_out     : 0,
                    segments_used  : 0,
                    budget_limited : false,
                }
            };
            0x1::vector::push_back<Segment>(&mut v1, *0x1::vector::borrow<Segment>(&v4.segments, 0));
            0x1::vector::push_back<u64>(&mut v2, 0);
            v3 = v3 + 1;
        };
        let v5 = if (arg2 == 0) {
            18446744073709551615
        } else {
            (arg2 as u256)
        };
        let v6 = 0;
        let v7 = 0;
        let v8 = 0;
        let v9 = false;
        let v10 = 0;
        while (v10 <= arg1) {
            let (v11, v12, v13, v14) = compose(&v1);
            let v15 = if (v12 > v11) {
                let v16 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::sqrt_product(v11, v12);
                if (v16 > v11) {
                    v16 - v11
                } else {
                    0
                }
            } else {
                0
            };
            let v17 = if (v5 > v6) {
                v5 - v6
            } else {
                0
            };
            let v18 = if (v15 < v13) {
                v15
            } else {
                v13
            };
            let v19 = v18;
            let v20 = v18 > v17;
            if (v20) {
                v19 = v17;
            };
            v8 = v8 + 1;
            if (v19 > 0) {
                let v21 = v19;
                let v22 = 0;
                while (v22 < v0) {
                    let v23 = 0x1::vector::borrow_mut<Segment>(&mut v1, v22);
                    let v24 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::quote(v23.x, v23.y, v21);
                    v23.x = v23.x + v19;
                    if (v24 >= v23.y) {
                        v23.y = 0;
                    } else {
                        v23.y = v23.y - v24;
                    };
                    if (v23.capacity != 115792089237316195423570985008687907853269984665640564039457584007913129639935) {
                        let v25 = if (v19 >= v23.capacity) {
                            0
                        } else {
                            v23.capacity - v19
                        };
                        v23.capacity = v25;
                    };
                    v21 = v24;
                    v22 = v22 + 1;
                };
                v6 = v6 + v19;
                v7 = v7 + v21;
            };
            if (v20 || v15 <= v13) {
                break
            };
            if (v10 == arg1) {
                v9 = true;
                break
            };
            let v26 = *0x1::vector::borrow<u64>(&v2, v14) + 1;
            let v27 = 0x1::vector::borrow<HopCurve>(&arg0.hops, v14);
            if (v26 >= 0x1::vector::length<Segment>(&v27.segments)) {
                break
            };
            *0x1::vector::borrow_mut<u64>(&mut v2, v14) = v26;
            *0x1::vector::borrow_mut<Segment>(&mut v1, v14) = *0x1::vector::borrow<Segment>(&v27.segments, v26);
            let v28 = false;
            let v29 = 0;
            while (v29 < v0) {
                if (v29 != v14 && 0x1::vector::borrow<Segment>(&v1, v29).capacity == 0) {
                    let v30 = *0x1::vector::borrow<u64>(&v2, v29) + 1;
                    let v31 = 0x1::vector::borrow<HopCurve>(&arg0.hops, v29);
                    if (v30 >= 0x1::vector::length<Segment>(&v31.segments)) {
                        v28 = true;
                        break
                    };
                    *0x1::vector::borrow_mut<u64>(&mut v2, v29) = v30;
                    *0x1::vector::borrow_mut<Segment>(&mut v1, v29) = *0x1::vector::borrow<Segment>(&v31.segments, v30);
                };
                v29 = v29 + 1;
            };
            if (v28) {
                break
            };
            v10 = v10 + 1;
        };
        let v32 = if (v6 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v6 as u64)
        };
        let v33 = if (v7 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v7 as u64)
        };
        Solution{
            amount_in      : v32,
            amount_out     : v33,
            segments_used  : v8,
            budget_limited : v9,
        }
    }

    // decompiled from Move bytecode v6
}

