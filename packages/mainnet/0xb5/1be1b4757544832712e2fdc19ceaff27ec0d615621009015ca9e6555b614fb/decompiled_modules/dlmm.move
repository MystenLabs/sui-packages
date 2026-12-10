module 0xb51be1b4757544832712e2fdc19ceaff27ec0d615621009015ca9e6555b614fb::dlmm {
    public fun cetus_dlmm_amount(arg0: u64, arg1: u128, arg2: bool, arg3: bool) : (bool, u64) {
        if (arg1 == 0) {
            return (false, 0)
        };
        let (v0, v1) = if (arg2 != arg3) {
            ((arg0 as u256) * (arg1 as u256), 18446744073709551616)
        } else {
            ((arg0 as u256) * 18446744073709551616, (arg1 as u256))
        };
        let v2 = v0 / v1;
        let v3 = v2;
        if (arg3 && v0 % v1 != 0) {
            v3 = v2 + 1;
        };
        if (v3 >= 18446744073709551615) {
            return (false, 0)
        };
        (true, (v3 as u64))
    }

    fun cetus_dlmm_bin_full_in(arg0: u64, arg1: u128, arg2: bool, arg3: u64) : (bool, u64) {
        if (arg3 >= (1000000000 as u64)) {
            return (false, 0)
        };
        let (v0, v1) = cetus_dlmm_amount(arg0, arg1, arg2, true);
        if (!v0) {
            return (false, 0)
        };
        let v2 = 1000000000 - (arg3 as u128);
        let v3 = (v1 as u128) + ((v1 as u128) * (arg3 as u128) + v2 - 1) / v2;
        if (v3 > 18446744073709551615) {
            return (false, 0)
        };
        (true, (v3 as u64))
    }

    fun cetus_dlmm_eval_in_bin(arg0: u64, arg1: u64, arg2: u128, arg3: bool, arg4: u64, arg5: bool, arg6: u64) : (bool, bool, u64) {
        let v0 = cetus_dlmm_fee_inclusive(arg0, arg4);
        if (v0 > arg0) {
            return (false, false, 0)
        };
        let (v1, v2) = cetus_dlmm_amount(arg0 - v0, arg2, arg3, false);
        if (!v1) {
            return (false, false, 0)
        };
        if (v2 <= arg1) {
            (true, true, v2)
        } else if (!arg5 || arg6 > arg0) {
            (false, false, 0)
        } else {
            (false, true, 0)
        }
    }

    public fun cetus_dlmm_fee_inclusive(arg0: u64, arg1: u64) : u64 {
        if (arg0 == 0 || arg1 == 0) {
            return 0
        };
        ((((arg0 as u128) * (arg1 as u128) + 999999999) / 1000000000) as u64)
    }

    public fun cetus_dlmm_total_fee_rate(arg0: u64, arg1: u64, arg2: u128, arg3: u128) : (bool, u64) {
        if (arg0 > 100000000) {
            return (false, 0)
        };
        let v0 = if (arg3 == 0) {
            0
        } else {
            let v1 = (arg1 as u256) * (arg2 as u256);
            (v1 * v1 * (arg3 as u256) + 99999999999) / 100000000000
        };
        let v2 = v0 + (arg0 as u256);
        let v3 = if (v2 > (100000000 as u256)) {
            100000000
        } else {
            (v2 as u64)
        };
        (true, v3)
    }

    fun collect_sorted_alive(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: u64, arg2: u64) : (vector<u64>, vector<u64>) {
        let v0 = 0x1::vector::empty<u64>();
        let v1 = 0x1::vector::empty<u64>();
        let v2 = 0;
        while (v2 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v2)) {
                let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v2);
                let v4 = if (v3 > 0) {
                    if (arg1 == 0 || v3 <= arg1) {
                        (arg2 as u128) + (v3 as u128) <= 18446744073709551615
                    } else {
                        false
                    }
                } else {
                    false
                };
                if (!v4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v2);
                } else {
                    0x1::vector::push_back<u64>(&mut v0, v2);
                    0x1::vector::push_back<u64>(&mut v1, v3);
                };
            };
            v2 = v2 + 1;
        };
        let v5 = 1;
        while (v5 < 0x1::vector::length<u64>(&v1)) {
            let v6 = *0x1::vector::borrow<u64>(&v1, v5);
            let v7 = v5;
            while (v7 > 0 && *0x1::vector::borrow<u64>(&v1, v7 - 1) > v6) {
                *0x1::vector::borrow_mut<u64>(&mut v1, v7) = *0x1::vector::borrow<u64>(&v1, v7 - 1);
                *0x1::vector::borrow_mut<u64>(&mut v0, v7) = *0x1::vector::borrow<u64>(&v0, v7 - 1);
                v7 = v7 - 1;
            };
            *0x1::vector::borrow_mut<u64>(&mut v1, v7) = v6;
            *0x1::vector::borrow_mut<u64>(&mut v0, v7) = *0x1::vector::borrow<u64>(&v0, v5);
            v5 = v5 + 1;
        };
        (v0, v1)
    }

    public fun quote_cetus_dlmm<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: &0x2::clock::Clock) {
        if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::disable_swap(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::permissions<T0, T1>(arg1))) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let (v0, v1) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::reserves<T0, T1>(arg1);
        let (v2, v3) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        if (v3 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v4 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::base_fee_rate<T0, T1>(arg1);
        if (v4 > 100000000) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v5 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg1));
        let v6 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::v_parameters<T0, T1>(arg1);
        let v7 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::bin_step_config(v6);
        let v8 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::bin_step(v6) as u128);
        let v9 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::max_volatility_accumulator(&v7) as u64);
        let v10 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::last_update_timestamp(v6);
        let v11 = 0x2::clock::timestamp_ms(arg4) / 1000;
        if (v11 < v10) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v12 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_reference(v6) as u64);
        let v13 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::index_reference(v6));
        let v14 = v11 - v10;
        if (v14 >= (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::filter_period(&v7) as u64)) {
            v13 = v5;
            if (v14 < (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::decay_period(&v7) as u64)) {
                let v15 = ((0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_accumulator(v6) as u64) as u128) * ((0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::reduction_factor(&v7) as u64) as u128) / 10000;
                if (v15 >= 4294967295) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
                    return
                };
                v12 = (v15 as u64);
            } else {
                v12 = 0;
            };
        };
        let (v16, v17) = collect_sorted_alive(arg0, arg3, v2);
        let v18 = v17;
        let v19 = v16;
        let v20 = 0x1::vector::length<u64>(&v19);
        if (v20 == 0) {
            return
        };
        let v21 = v5 >> 4;
        let v22 = v5 & 15;
        let v23 = 0;
        let v24 = 0;
        let v25 = 0;
        let v26 = 0;
        let v27 = true;
        let v28 = false;
        loop {
            let v29 = if (v25 < v20) {
                if (v26 < 24) {
                    !v28
                } else {
                    false
                }
            } else {
                false
            };
            if (v29) {
                if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg1, v21)) {
                    let v30 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::group_bins(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::borrow_bin_group(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_group_ref<T0, T1>(arg1, v21)));
                    let v31 = 0x1::vector::length<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v30);
                    if (v31 > 0) {
                        let v32 = if (arg2) {
                            if (v27 && v22 < v31) {
                                v22
                            } else {
                                v31 - 1
                            }
                        } else if (v27) {
                            v22
                        } else {
                            0
                        };
                        let v33 = v32;
                        let v34 = v32 < v31;
                        loop {
                            let v35 = if (v34) {
                                if (v25 < v20) {
                                    !v28
                                } else {
                                    false
                                }
                            } else {
                                false
                            };
                            if (v35) {
                                let v36 = 0x1::vector::borrow<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v30, v33);
                                let v37 = if (arg2) {
                                    0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_b(v36)
                                } else {
                                    0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_a(v36)
                                };
                                let v38 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::price(v36);
                                if (v37 > 0 && v38 > 0) {
                                    let v39 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::id(v36));
                                    let v40 = if (v39 >= v13) {
                                        v39 - v13
                                    } else {
                                        v13 - v39
                                    };
                                    let v41 = (v12 as u128) + (v40 as u128) * 10000;
                                    let v42 = if (v41 > (v9 as u128)) {
                                        v9
                                    } else {
                                        (v41 as u64)
                                    };
                                    let (v43, v44) = cetus_dlmm_total_fee_rate(v4, v42, v8, (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::variable_fee_control(&v7) as u128));
                                    if (!v43 || 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::liquidity_share(v36) == 0 && v44 > 0) {
                                        v28 = true;
                                    } else {
                                        let (v45, v46) = cetus_dlmm_bin_full_in(v37, v38, arg2, v44);
                                        while (v25 < v20) {
                                            let v47 = (*0x1::vector::borrow<u64>(&v18, v25) as u128) - v23;
                                            if (v47 == 0 || v47 > 18446744073709551615) {
                                                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, *0x1::vector::borrow<u64>(&v19, v25));
                                                v25 = v25 + 1;
                                                continue
                                            };
                                            let (v48, v49, v50) = cetus_dlmm_eval_in_bin((v47 as u64), v37, v38, arg2, v44, v45, v46);
                                            if (v48) {
                                                let v51 = v24 + (v50 as u128);
                                                let v52 = if (v51 == 0) {
                                                    true
                                                } else if (v51 > (v3 as u128)) {
                                                    true
                                                } else {
                                                    v51 > 18446744073709551615
                                                };
                                                if (v52) {
                                                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, *0x1::vector::borrow<u64>(&v19, v25));
                                                } else {
                                                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, *0x1::vector::borrow<u64>(&v19, v25), (v51 as u64));
                                                };
                                                v25 = v25 + 1;
                                                continue
                                            };
                                            if (!v49) {
                                                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, *0x1::vector::borrow<u64>(&v19, v25));
                                                v25 = v25 + 1;
                                            } else {
                                                break
                                            };
                                        };
                                        if (v25 < v20) {
                                            if (!v45) {
                                                v28 = true;
                                            } else {
                                                v23 = v23 + (v46 as u128);
                                                let v53 = v24 + (v37 as u128);
                                                v24 = v53;
                                                if (v53 > (v3 as u128)) {
                                                    v28 = true;
                                                };
                                            };
                                        };
                                    };
                                };
                                if (arg2) {
                                    if (v33 == 0) {
                                        v34 = false;
                                        continue
                                    };
                                    v33 = v33 - 1;
                                    continue
                                };
                                let v54 = v33 + 1;
                                v33 = v54;
                                if (v54 >= v31) {
                                    v34 = false;
                                };
                            } else {
                                break
                            };
                        };
                    };
                };
                v27 = false;
                v26 = v26 + 1;
                if (arg2) {
                    if (v21 == 0) {
                        v28 = true;
                        continue
                    };
                    v21 = v21 - 1;
                    continue
                };
                v21 = v21 + 1;
            } else {
                break
            };
        };
        while (v25 < v20) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, *0x1::vector::borrow<u64>(&v19, v25));
            v25 = v25 + 1;
        };
    }

    public fun quote_ferra_dlmm<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::GlobalConfig, arg2: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::LBPair<T0, T1>, arg3: bool, arg4: u64, arg5: &0x2::clock::Clock) {
        if (0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::global_paused(arg1)) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0 || arg4 > 0 && v1 > arg4) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let (v2, v3, _) = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::get_swap_out<T0, T1>(arg2, v1, arg3, arg5);
                    if (v2 > 0 || v3 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, v3);
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    // decompiled from Move bytecode v6
}

