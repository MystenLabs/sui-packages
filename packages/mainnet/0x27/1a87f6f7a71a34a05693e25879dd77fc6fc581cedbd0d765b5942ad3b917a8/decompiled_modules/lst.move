module 0x271a87f6f7a71a34a05693e25879dd77fc6fc581cedbd0d765b5942ad3b917a8::lst {
    public fun aftermath_lst_compute_out(arg0: u64, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else if (arg3 > 0 && arg0 < arg3) {
            true
        } else {
            arg4 > 0 && arg0 > arg4
        };
        if (v0) {
            return 0
        };
        if (arg1) {
            if ((arg5 as u256) >= 1000000000000000000) {
                return 0
            };
            let (v2, v3) = floor_mul_div_u64(arg2, arg5, 1000000000000000000);
            if (!v2 || v3 >= arg2) {
                return 0
            };
            arg2 - v3
        } else {
            let v4 = if (arg2 > arg6) {
                true
            } else if (arg8 > arg9) {
                true
            } else {
                (arg9 as u256) > 1000000000000000000
            };
            if (v4) {
                return 0
            };
            let v5 = arg6 - arg2;
            let v6 = if (v5 >= arg7 || arg7 == 0) {
                arg8
            } else {
                let (v7, v8) = floor_mul_div_u64(arg9 - arg8, v5, (arg7 as u256));
                if (!v7 || v8 > arg9) {
                    return 0
                };
                arg9 - v8
            };
            let (v9, v10) = floor_mul_div_u64(arg2, v6, 1000000000000000000);
            if (!v9) {
                return 0
            };
            let (v11, v12) = floor_mul_div_u64(v10, arg10, 1000000000000000000);
            let (v13, v14) = floor_mul_div_u64(v10, arg11, 1000000000000000000);
            let (v15, v16) = floor_mul_div_u64(v10, arg12, 1000000000000000000);
            let v17 = if (!v11) {
                true
            } else if (!v13) {
                true
            } else {
                !v15
            };
            if (v17) {
                return 0
            };
            let v18 = (v12 as u256) + (v14 as u256) + (v16 as u256);
            if (v18 >= (arg2 as u256)) {
                return 0
            };
            arg2 - (v18 as u64)
        }
    }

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

    public fun haedal_compute_out(arg0: u64, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64) : u64 {
        let v0 = if (arg0 == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            arg6 > 0 && arg0 > arg6
        };
        if (v0) {
            return 0
        };
        if (arg1) {
            if (arg0 < 1000000000) {
                return 0
            };
            arg2
        } else {
            let v2 = if (arg0 > arg4) {
                true
            } else if (arg2 < 1000000000) {
                true
            } else {
                arg2 > arg3
            };
            if (v2) {
                return 0
            };
            if ((arg5 as u256) >= 10000000) {
                return 0
            };
            let (v3, v4) = floor_mul_div_u64(arg2, arg5, 10000000);
            if (!v3 || v4 >= arg2) {
                return 0
            };
            arg2 - v4
        }
    }

    public fun quote_aftermath_lst(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::StakedSuiVault, arg2: &0xb572349baf4526c92c4e5242306e07a1658fa329ae93d1b9db0fc38b8a592bb::safe::Safe<0x2::coin::TreasuryCap<0xf325ce1300e8dac124071d3152c5c5ee6174914f8bc2161e88329cf579246efc::afsui::AFSUI>>, arg3: bool, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64, arg10: u64, arg11: u64, arg12: u64, arg13: u64) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                let v2 = if (v1 == 0) {
                    true
                } else if (arg4 > 0 && v1 < arg4) {
                    true
                } else {
                    arg5 > 0 && v1 > arg5
                };
                if (v2) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v3 = if (arg3) {
                        0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::sui_to_afsui(arg1, arg2, v1)
                    } else {
                        0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::afsui_to_sui(arg1, arg2, v1)
                    };
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, aftermath_lst_compute_out(v1, arg3, v3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13));
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_haedal(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking, arg2: bool, arg3: u64) {
        let v0 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_supply(arg1);
        let v1 = 0;
        while (v1 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v1)) {
                let v2 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v1);
                if (v2 == 0 || arg3 > 0 && v2 > arg3) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v1);
                } else if (arg2 && v2 < 1000000000) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v1);
                } else if (!arg2 && v2 > v0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v1);
                } else {
                    let v3 = if (arg2) {
                        0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_by_sui(arg1, v2)
                    } else {
                        0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_sui_by_stsui(arg1, v2)
                    };
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v1, haedal_compute_out(v2, arg2, v3, 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_total_sui(arg1), v0, 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::config::get_service_fee(0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_config(arg1)), arg3));
                };
            };
            v1 = v1 + 1;
        };
    }

    public fun quote_spring<T0>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>, arg2: bool, arg3: u64) {
        let v0 = 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::fee_config<T0>(arg1);
        let v1 = 0;
        while (v1 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v1)) {
                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v1, bps_lst_compute_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v1), arg2, 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_sui_supply<T0>(arg1), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_lst_supply<T0>(arg1), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::fees::sui_mint_fee_bps(v0), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::fees::redeem_fee_bps(v0), 0, arg3));
            };
            v1 = v1 + 1;
        };
    }

    public fun quote_volo(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::StakePool, arg2: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::Metadata<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>, arg3: bool, arg4: u64) {
        let v0 = 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::fee_config(arg1);
        let v1 = 0;
        while (v1 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v1)) {
                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v1, bps_lst_compute_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v1), arg3, 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::total_sui_supply(arg1), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::total_lst_supply(arg2), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::fee_config::stake_fee_bps(v0), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::fee_config::unstake_fee_bps(v0), 100000000, arg4));
            };
            v1 = v1 + 1;
        };
    }

    // decompiled from Move bytecode v6
}

