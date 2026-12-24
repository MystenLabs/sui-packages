module 0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure {
    public fun bps_lst_compute_out(arg0: u64, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg6 > 0 && arg0 < arg6) {
            true
        } else {
            arg7 > 0 && arg0 > arg7
        };
        if (v0) {
            return 0
        };
        if (arg1) {
            if ((arg4 as u256) >= 10000) {
                return 0
            };
            let (v2, v3) = ceil_mul_div_u64(arg0, arg4, 10000);
            if (!v2 || v3 >= arg0) {
                return 0
            };
            let v4 = arg0 - v3;
            let v5 = if (arg2 == 0 || arg3 == 0) {
                v4
            } else {
                let (v6, v7) = floor_mul_div_u64(v4, arg3, (arg2 as u256));
                if (!v6) {
                    return 0
                };
                v7
            };
            if (v5 == 0) {
                return 0
            };
            if ((arg3 as u256) + (v5 as u256) > 18446744073709551615) {
                return 0
            };
            if ((arg2 as u256) + (v4 as u256) > 18446744073709551615) {
                return 0
            };
            v5
        } else {
            let v8 = if (arg3 == 0) {
                true
            } else if (arg2 == 0) {
                true
            } else if (arg0 > arg3) {
                true
            } else {
                (arg5 as u256) >= 10000
            };
            if (v8) {
                return 0
            };
            let (v9, v10) = floor_mul_div_u64(arg0, arg2, (arg3 as u256));
            if (!v9 || v10 == 0) {
                return 0
            };
            let (v11, v12) = ceil_mul_div_u64(v10, arg5, 10000);
            if (!v11 || v12 >= v10) {
                return 0
            };
            v10 - v12
        }
    }

    fun ceil_mul_div_u64(arg0: u64, arg1: u64, arg2: u256) : (bool, u64) {
        if (arg2 == 0) {
            return (false, 0)
        };
        let v0 = (arg0 as u256) * (arg1 as u256);
        let v1 = v0 / arg2;
        let v2 = v1;
        if (v0 % arg2 != 0) {
            v2 = v1 + 1;
        };
        if (v2 > 18446744073709551615) {
            return (false, 0)
        };
        (true, (v2 as u64))
    }

    public fun curve_aftermath_lst_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64) {
        if (arg1 == 0 || (arg2 as u256) >= 1000000) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v0 = if (arg3 > 0) {
            arg3
        } else {
            1000000000000000
        };
        let v1 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((v0 as u256), (arg1 as u256), 1000000000), 1000000 - (arg2 as u256), 1000000);
        if (v1 == 0 || v1 > 18446744073709551615) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, v0, (v1 as u64));
    }

    public fun curve_bolt_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: bool, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u64, arg9: u64, arg10: bool, arg11: u64) {
        let v0 = if (arg1) {
            true
        } else if (!arg2) {
            true
        } else if (arg7 == 0) {
            true
        } else {
            (arg8 as u256) >= 10000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v1 = (arg8 as u256) * 100 + (arg9 as u256);
        if (v1 >= 1000000) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let (v2, v3) = if (arg10) {
            (arg4, arg6)
        } else {
            (arg3, arg5)
        };
        if (v2 == 0 || v2 < v3) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v4 = (v2 as u256) * 985 / 1000;
        if (v4 < (v3 as u256) || v4 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v5 = 1000000 - v1;
        let v6 = (arg7 as u256);
        let v7 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v4, v6 * 1000000, 1000000000000000000 * v5);
        let v8 = if (arg11 > 0 && (arg11 as u256) < v7) {
            (arg11 as u256)
        } else {
            v7
        };
        let v9 = v8;
        if (v8 > 18446744073709551615) {
            v9 = 18446744073709551615;
        };
        if (v9 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v10 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v9, 1000000000000000000 * v5, v6 * 1000000);
        let v11 = if (v10 == 0) {
            true
        } else if (v10 < (v3 as u256)) {
            true
        } else {
            v10 > 18446744073709551615
        };
        if (v11) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, (v9 as u64), (v10 as u64));
    }

    public fun curve_bps_lst_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: bool, arg6: u64, arg7: u64) {
        let v0 = if (arg5) {
            if (arg7 > 0) {
                arg7
            } else {
                1000000000000000
            }
        } else if (arg2 == 0) {
            0
        } else if (arg7 > 0 && arg7 < arg2) {
            arg7
        } else {
            arg2
        };
        if (v0 == 0 || arg6 > 0 && v0 < arg6) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v1 = bps_lst_compute_out(v0, arg5, arg1, arg2, arg3, arg4, arg6, v0);
        if (v1 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, v0, v1);
    }

    public fun curve_cpmm_reserves(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_cpmm_curve(arg0, (arg1 as u256), (arg2 as u256), arg3, 0);
    }

    public fun curve_dipcoin_snapshot(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 10000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_cpmm_curve(arg0, (arg1 as u256), (arg2 as u256), arg3 * 100, 0);
    }

    public fun curve_haedal_lst_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: bool, arg6: u64) {
        if (arg3 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        if (arg5) {
            let v0 = if (arg6 > 0) {
                arg6
            } else {
                1000000000000000
            };
            if (v0 < 1000000000) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
                return
            };
            let v1 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((v0 as u256), (arg3 as u256), 1000000000);
            if (v1 == 0 || v1 > 18446744073709551615) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
                return
            };
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, v0, (v1 as u64));
        } else {
            let v2 = if (arg2 == 0) {
                true
            } else if (arg1 < 1000000000) {
                true
            } else {
                (arg4 as u256) >= 10000000
            };
            if (v2) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
                return
            };
            let v3 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((arg1 as u256), 1000000000, (arg3 as u256));
            let v4 = if ((arg2 as u256) < v3) {
                (arg2 as u256)
            } else {
                v3
            };
            let v5 = v4;
            if (arg6 > 0 && (arg6 as u256) < v4) {
                v5 = (arg6 as u256);
            };
            if (v5 == 0 || v5 > 18446744073709551615) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
                return
            };
            let v6 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v5, (arg3 as u256), 1000000000);
            if (v6 < (1000000000 as u256)) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
                return
            };
            let v7 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v6, (arg4 as u256), 10000000);
            if (v7 >= v6 || v6 - v7 > 18446744073709551615) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
                return
            };
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, (v5 as u64), ((v6 - v7) as u64));
        };
    }

    public fun curve_kriya_v2_stable_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        if (arg7 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v0 = kriya_v2_stable_out(arg7, arg1, arg2, arg3, arg4, arg5, arg6);
        if (v0 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, arg7, v0);
    }

    public fun curve_quoted_vault(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg1 < arg2) {
            true
        } else if (arg3 == 0) {
            true
        } else {
            arg4 == 0
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v1 = (arg3 as u256);
        let v2 = (arg4 as u256);
        let v3 = (arg1 as u256);
        let v4 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v3, v1, v2);
        let v5 = if (v4 < v1) {
            v4
        } else {
            v1
        };
        let v6 = v5;
        if (arg5 > 0 && (arg5 as u256) < v5) {
            v6 = (arg5 as u256);
        };
        if (v6 > 18446744073709551615) {
            v6 = 18446744073709551615;
        };
        if (v6 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v7 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v6, v2, v1);
        let v8 = v7;
        if (v7 > v3) {
            v8 = v3;
        };
        if (v8 == 0 || v8 > 18446744073709551615) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, (v6 as u64), (v8 as u64));
    }

    public fun curve_steamm_cp_banked_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: bool) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else if (arg4 >= arg5) {
            true
        } else if (arg6 == 0) {
            true
        } else {
            arg7 == 0
        };
        if (v1) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let (v2, v3) = if (arg8) {
            ((arg1 as u256), (arg2 as u256) + (arg3 as u256))
        } else {
            ((arg2 as u256) + (arg3 as u256), (arg1 as u256))
        };
        let v4 = if (arg8 && arg3 > 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((arg1 as u256), (arg2 as u256), (arg3 as u256)), 1000000000, (arg6 as u256))
        } else {
            115792089237316195423570985008687907853269984665640564039457584007913129639935
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_segment(&mut v0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v2, 1000000000, (arg6 as u256)), 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v3, ((arg5 - arg4) as u256), (arg5 as u256)), (arg7 as u256), 1000000000), v4);
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun curve_steamm_cp_direct_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: bool) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        let v1 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else {
            arg4 >= arg5
        };
        if (v1) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let (v2, v3) = if (arg6) {
            ((arg1 as u256), (arg2 as u256) + (arg3 as u256))
        } else {
            ((arg2 as u256) + (arg3 as u256), (arg1 as u256))
        };
        let v4 = if (arg6 && arg3 > 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((arg1 as u256), (arg2 as u256), (arg3 as u256))
        } else {
            115792089237316195423570985008687907853269984665640564039457584007913129639935
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_segment(&mut v0, v2, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v3, ((arg5 - arg4) as u256), (arg5 as u256)), v4);
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    fun floor_mul_div_u64(arg0: u64, arg1: u64, arg2: u256) : (bool, u64) {
        if (arg2 == 0) {
            return (false, 0)
        };
        let v0 = (arg0 as u256) * (arg1 as u256) / arg2;
        if (v0 > 18446744073709551615) {
            return (false, 0)
        };
        (true, (v0 as u64))
    }

    public fun gate_aftermath_lst_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64) {
        if (arg1 == 0 || (arg2 as u256) >= 1000000) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, 1000000000, arg1, arg2);
    }

    public fun gate_bolt_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: bool, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u128, arg8: u64, arg9: bool) {
        let v0 = if (arg1) {
            true
        } else if (!arg2) {
            true
        } else if (arg7 == 0) {
            true
        } else {
            (arg8 as u256) >= 10000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        if (arg9) {
            if (arg4 == 0 || arg4 < arg6) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
                return
            };
        } else if (arg3 == 0 || arg3 < arg5) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, (arg7 as u256), 1000000000000000000, arg8 * 100);
    }

    public fun gate_bps_lst_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: bool) {
        if (arg5) {
            if ((arg3 as u256) >= 10000) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
                return
            };
            if (arg1 == 0 || arg2 == 0) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, 1, 1, arg3 * 100);
            } else {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg1, arg2, arg3 * 100);
            };
        } else {
            let v0 = if (arg1 == 0) {
                true
            } else if (arg2 == 0) {
                true
            } else {
                (arg4 as u256) >= 10000
            };
            if (v0) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
                return
            };
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg2, arg1, arg4 * 100);
        };
    }

    public fun gate_clmm_sqrt_price(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u128, arg2: u128, arg3: u64, arg4: bool) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_clmm(arg0, arg1, arg3, arg4);
    }

    public fun gate_cpmm_reserves(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg1, arg2, arg3);
    }

    public fun gate_dipcoin_snapshot(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 10000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg1, arg2, arg3 * 100);
    }

    public fun gate_ferra_dlmm_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: bool, arg2: u128, arg3: u64, arg4: bool) {
        let v0 = if (arg1) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        if (arg4) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, 18446744073709551616, (arg2 as u256), arg3 / 1000);
        } else {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, (arg2 as u256), 18446744073709551616, arg3 / 1000);
        };
    }

    public fun gate_haedal_lst_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: bool) {
        if (arg3 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        if (arg5) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, 1000000000, arg3, 0);
        } else {
            let v0 = if (arg2 == 0) {
                true
            } else if (arg1 < 1000000000) {
                true
            } else {
                (arg4 as u256) >= 10000000
            };
            if (v0) {
                0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
                return
            };
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, 1000000000, arg3, arg4 / 10);
        };
    }

    public fun gate_kriya_v2_stable_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else if (arg6 == 0) {
            true
        } else if ((arg3 as u256) >= 1000000) {
            true
        } else {
            (arg4 as u256) >= 1000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v1 = (1000000 - (arg4 as u256)) * (1000000 - (arg3 as u256)) / 1000000;
        if (v1 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v2 = (arg1 as u256) * 1000000000000000000 / (arg5 as u256);
        let v3 = (arg2 as u256) * 1000000000000000000 / (arg6 as u256);
        let v4 = 0;
        while ((v2 > 1000000000000000000 || v3 > 1000000000000000000) && v4 < 64) {
            v2 = v2 >> 4;
            v3 = v3 >> 4;
            v4 = v4 + 4;
        };
        if (v2 == 0 || v3 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v5 = v2 * v2;
        let v6 = v3 * v3;
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, v2 * (v5 + 3 * v6) * (arg5 as u256), v3 * (3 * v5 + v6) * (arg6 as u256), ((1000000 - v1) as u64));
    }

    public fun gate_quoted_vault(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg1 < arg2) {
            true
        } else if (arg3 == 0) {
            true
        } else {
            arg4 == 0
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg3, arg4, 0);
    }

    public fun gate_steamm_cp_banked_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: bool) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else if (arg4 >= arg5) {
            true
        } else if (arg6 == 0) {
            true
        } else {
            arg7 == 0
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let (v1, v2) = if (arg8) {
            ((arg1 as u256), (arg2 as u256) + (arg3 as u256))
        } else {
            ((arg2 as u256) + (arg3 as u256), (arg1 as u256))
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, v1 * 1000000000 * 1000000000, v2 * (arg6 as u256) * (arg7 as u256), (((arg4 as u256) * 1000000 / (arg5 as u256)) as u64));
    }

    public fun gate_steamm_cp_direct_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: bool) {
        let v0 = if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else {
            arg4 >= arg5
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let (v1, v2) = if (arg6) {
            ((arg1 as u256), (arg2 as u256) + (arg3 as u256))
        } else {
            ((arg2 as u256) + (arg3 as u256), (arg1 as u256))
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, v1, v2, (((arg4 as u256) * 1000000 / (arg5 as u256)) as u64));
    }

    public fun haedal_min_sui() : u64 {
        1000000000
    }

    public fun kriya_v2_stable_out(arg0: u64, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg1 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg5 == 0) {
            true
        } else {
            arg6 == 0
        };
        if (v0) {
            return 0
        };
        if ((arg4 as u256) >= 1000000 || (arg3 as u256) >= 1000000) {
            return 0
        };
        let v1 = arg0 - (((arg0 as u256) * (arg4 as u256) / 1000000) as u64);
        let v2 = v1 - (((v1 as u256) * (arg3 as u256) / 1000000) as u64);
        if (v2 == 0) {
            return 0
        };
        let v3 = (arg1 as u256) * 1000000000000000000 / (arg5 as u256);
        let v4 = (arg2 as u256) * 1000000000000000000 / (arg6 as u256);
        let v5 = (v2 as u256) * 1000000000000000000 / (arg5 as u256);
        let v6 = 0;
        loop {
            let v7 = if (v3 > 1000000000000000000) {
                true
            } else if (v4 > 1000000000000000000) {
                true
            } else {
                v5 > 1000000000000000000
            };
            if (v7 && v6 < 64) {
                v3 = v3 >> 4;
                v4 = v4 >> 4;
                v5 = v5 >> 4;
                v6 = v6 + 4;
            } else {
                break
            };
        };
        let v8 = if (v3 == 0) {
            true
        } else if (v4 == 0) {
            true
        } else {
            v5 == 0
        };
        if (v8) {
            return 0
        };
        let v9 = v3 * v4 * v4 * v4 + v3 * v3 * v3 * v4;
        let v10 = v3 + v5;
        let v11 = v10 * v10 * v10;
        let v12 = v4;
        let v13 = 0;
        while (v13 < 128) {
            let v14 = v12 * v12;
            let v15 = v10 * v14 * v12 + v11 * v12;
            let v16 = 3 * v10 * v14 + v11;
            if (v16 == 0) {
                break
            };
            let v17 = if (v15 < v9) {
                let v18 = (v9 - v15) / v16 + 1;
                v12 = v12 + v18;
                v18
            } else {
                let v19 = (v15 - v9) / v16;
                let v20 = if (v12 >= v19) {
                    v12 - v19
                } else {
                    0
                };
                v12 = v20;
                v19
            };
            if (v17 <= 1) {
                break
            };
            v13 = v13 + 1;
        };
        if (v4 <= v12) {
            return 0
        };
        let v21 = (v4 - v12 << v6) * (arg6 as u256) / 1000000000000000000;
        if (v21 >= (arg2 as u256) || v21 > 18446744073709551615) {
            0
        } else {
            (v21 as u64)
        }
    }

    public fun push_ferra_dlmm_bin_pure(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::HopCurve, arg1: u64, arg2: u64, arg3: u128, arg4: u64, arg5: bool) {
        let v0 = if (arg5) {
            arg2
        } else {
            arg1
        };
        let v1 = if (v0 == 0) {
            true
        } else if (arg3 == 0) {
            true
        } else {
            (arg4 as u256) >= 1000000000
        };
        if (v1) {
            return
        };
        let v2 = if (arg5) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up((v0 as u256), 18446744073709551616, (arg3 as u256))
        } else {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up((v0 as u256), (arg3 as u256), 18446744073709551616)
        };
        let v3 = (arg4 as u256);
        let v4 = v2 + 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up(v2, v3, 1000000000 - v3);
        if (v4 > 0 && v4 <= 18446744073709551615) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_segment(arg0, (v4 as u64), v0);
        };
    }

    public fun volo_min_input() : u64 {
        100000000
    }

    // decompiled from Move bytecode v6
}

