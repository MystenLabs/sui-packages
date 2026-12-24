module 0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::ext {
    public fun curve_aftermath_lst(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::StakedSuiVault, arg2: &0xb572349baf4526c92c4e5242306e07a1658fa329ae93d1b9db0fc38b8a592bb::safe::Safe<0x2::coin::TreasuryCap<0xf325ce1300e8dac124071d3152c5c5ee6174914f8bc2161e88329cf579246efc::afsui::AFSUI>>, arg3: bool, arg4: u64, arg5: u64) {
        let v0 = if (arg3) {
            0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::sui_to_afsui(arg1, arg2, 1000000000)
        } else {
            0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::afsui_to_sui(arg1, arg2, 1000000000)
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_aftermath_lst_pure(arg0, v0, arg5, arg4);
    }

    public fun curve_bolt<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg2: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg3: &0x2::clock::Clock, arg4: bool, arg5: u64, arg6: u64) {
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_info<T0>(arg1);
        let (_, v2, _, _, _, _, v7) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_info_inner(&v0);
        if (v7) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v8 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_config<T0>(arg1);
        let (v9, _, _, _, _, v14) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_config_inner(&v8);
        let (_, _, _, _, _, _, v21, v22) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::quote_asset_info_inner(0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_asset_info<T0, T1>(arg1));
        if (!v22) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let (v23, v24) = read_bolt_oracle_price<T0, T1>(arg2, arg3, arg4);
        if (!v23) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_bolt_pure(arg0, v7, v22, v2, 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_balance<T0, T1>(arg1), v14, v21, v24, v9, arg5, arg4, arg6);
    }

    public fun curve_cpmm_reserves(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_cpmm_reserves(arg0, arg1, arg2, arg3);
    }

    public fun curve_dipcoin_snapshot(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_dipcoin_snapshot(arg0, arg1, arg2, arg3);
    }

    public fun curve_ferra_dlmm<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::GlobalConfig, arg2: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::LBPair<T0, T1>, arg3: bool, arg4: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::global_paused(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::get_bin_step<T0, T1>(arg2);
        if (!0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::bin_step_exists(arg1, v1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v2 = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::get_active_id<T0, T1>(arg2);
        let v3 = v2;
        if (!0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::price_helper::is_valid_id(v2)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v4 = if (arg4 == 0) {
            1
        } else if (arg4 > 16) {
            16
        } else {
            arg4
        };
        let v5 = 0;
        while (v5 < v4) {
            let (v6, v7) = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::get_bin<T0, T1>(arg2, v3);
            let v8 = if (arg3) {
                v7
            } else {
                v6
            };
            if (v8 > 0) {
                0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::push_ferra_dlmm_bin_pure(&mut v0, v6, v7, 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::price_helper::get_price_from_id(v3, v1), (0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::base_factor(arg1, v1) as u64) * (v1 as u64), arg3);
            };
            v5 = v5 + 1;
            if (arg3) {
                if (v3 <= 7340033) {
                    break
                };
                v3 = v3 - 1;
                continue
            };
            if (v3 >= 9437183) {
                break
            };
            v3 = v3 + 1;
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun curve_haedal_lst(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking, arg2: bool, arg3: u64) {
        let v0 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_total_sui(arg1);
        let v1 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_supply(arg1);
        if (!arg2 && (v1 == 0 || v0 < 0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::haedal_min_sui())) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v2 = if (arg2) {
            0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_by_sui(arg1, 1000000000)
        } else {
            0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_sui_by_stsui(arg1, 1000000000)
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_haedal_lst_pure(arg0, v0, v1, v2, 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::config::get_service_fee(0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_config(arg1)), arg2, arg3);
    }

    public fun curve_kriya_v2_stable<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        let (v0, v1, _) = 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::get_reserves<T0, T1>(arg1);
        let (v3, v4, v5, v6) = if (arg2) {
            (v0, v1, arg5, arg6)
        } else {
            (v1, v0, arg6, arg5)
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_kriya_v2_stable_pure(arg0, v3, v4, arg3, arg4, v5, v6, arg7);
    }

    public fun curve_quoted_vault(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_quoted_vault(arg0, arg1, arg2, arg3, arg4, arg5);
    }

    public fun curve_spring_lst<T0>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>, arg2: bool, arg3: u64) {
        let v0 = 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::fee_config<T0>(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_bps_lst_pure(arg0, 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_sui_supply<T0>(arg1), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_lst_supply<T0>(arg1), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::fees::sui_mint_fee_bps(v0), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::fees::redeem_fee_bps(v0), arg2, 0, arg3);
    }

    public fun curve_steamm_cp_banked<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: bool, arg6: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>(arg1);
        let v2 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::pool_fee_config<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>(arg1);
        let (v3, v4) = if (arg5) {
            (0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, 1000000000, arg6), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, 1000000000, arg6))
        } else {
            (0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, 1000000000, arg6), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, 1000000000, arg6))
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_steamm_cp_banked_pure(arg0, v0, v1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::offset<T3, T4, T5>(arg1), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_numerator(v2), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_denominator(v2), v3, v4, arg5);
    }

    public fun curve_steamm_cp_direct<T0, T1, T2: drop>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>, arg2: bool) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>(arg1);
        let v2 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::pool_fee_config<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_steamm_cp_direct_pure(arg0, v0, v1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::offset<T0, T1, T2>(arg1), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_numerator(v2), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_denominator(v2), arg2);
    }

    public fun curve_stsui_lst<T0>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>, arg2: bool, arg3: u64) {
        let v0 = 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::fee_config<T0>(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_bps_lst_pure(arg0, 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::total_sui_supply<T0>(arg1), 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::total_lst_supply<T0>(arg1), 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::fees::sui_mint_fee_bps(v0), 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::fees::redeem_fee_bps(v0), arg2, 0, arg3);
    }

    public fun curve_volo_lst(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::StakePool, arg2: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::Metadata<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>, arg3: bool, arg4: u64) {
        let v0 = 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::fee_config(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::curve_bps_lst_pure(arg0, 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::total_sui_supply(arg1), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::total_lst_supply(arg2), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::fee_config::stake_fee_bps(v0), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::fee_config::unstake_fee_bps(v0), arg3, 0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::volo_min_input(), arg4);
    }

    public fun gate_aftermath_lst(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::StakedSuiVault, arg2: &0xb572349baf4526c92c4e5242306e07a1658fa329ae93d1b9db0fc38b8a592bb::safe::Safe<0x2::coin::TreasuryCap<0xf325ce1300e8dac124071d3152c5c5ee6174914f8bc2161e88329cf579246efc::afsui::AFSUI>>, arg3: bool, arg4: u64) {
        let v0 = if (arg3) {
            0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::sui_to_afsui(arg1, arg2, 1000000000)
        } else {
            0x7f6ce7ade63857c4fd16ef7783fed2dfc4d7fb7e40615abdb653030b76aef0c6::staked_sui_vault::afsui_to_sui(arg1, arg2, 1000000000)
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_aftermath_lst_pure(arg0, v0, arg4);
    }

    public fun gate_bolt<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg2: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg3: &0x2::clock::Clock, arg4: bool) {
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_info<T0>(arg1);
        let (_, v2, _, _, _, _, v7) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_info_inner(&v0);
        if (v7) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v8 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_config<T0>(arg1);
        let (v9, _, _, _, _, v14) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_config_inner(&v8);
        let (_, _, _, _, _, _, v21, v22) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::quote_asset_info_inner(0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_asset_info<T0, T1>(arg1));
        if (!v22) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let (v23, v24) = read_bolt_oracle_price<T0, T1>(arg2, arg3, arg4);
        if (!v23) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_bolt_pure(arg0, v7, v22, v2, 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_balance<T0, T1>(arg1), v14, v21, v24, v9, arg4);
    }

    public fun gate_clmm_sqrt_price(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u128, arg2: u128, arg3: u64, arg4: bool) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_clmm_sqrt_price(arg0, arg1, arg2, arg3, arg4);
    }

    public fun gate_cpmm_reserves(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_cpmm_reserves(arg0, arg1, arg2, arg3);
    }

    public fun gate_dipcoin_snapshot(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_dipcoin_snapshot(arg0, arg1, arg2, arg3);
    }

    public fun gate_ferra_dlmm<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::GlobalConfig, arg2: &0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::LBPair<T0, T1>, arg3: bool) {
        if (0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::global_paused(arg1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v0 = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::get_bin_step<T0, T1>(arg2);
        if (!0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::bin_step_exists(arg1, v0)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v1 = 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::lb_pair::get_active_id<T0, T1>(arg2);
        if (!0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::price_helper::is_valid_id(v1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_ferra_dlmm_pure(arg0, false, 0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::price_helper::get_price_from_id(v1, v0), (0x5a5c1d10e4782dbbdec3eb8327ede04bd078b294b97cfdba447b11b846b383ac::config::base_factor(arg1, v0) as u64) * (v0 as u64), arg3);
    }

    public fun gate_haedal_lst(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::Staking, arg2: bool) {
        let v0 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_total_sui(arg1);
        let v1 = 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_supply(arg1);
        if (!arg2 && (v1 == 0 || v0 < 0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::haedal_min_sui())) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v2 = if (arg2) {
            0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_stsui_by_sui(arg1, 1000000000)
        } else {
            0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_sui_by_stsui(arg1, 1000000000)
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_haedal_lst_pure(arg0, v0, v1, v2, 0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::config::get_service_fee(0xbde4ba4c2e274a60ce15c1cfff9e5c42e41654ac8b6d906a57efa4bd3c29f47d::staking::get_config(arg1)), arg2);
    }

    public fun gate_kriya_v2_stable<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: bool, arg3: u64, arg4: u64, arg5: u64, arg6: u64) {
        let (v0, v1, _) = 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::get_reserves<T0, T1>(arg1);
        let (v3, v4, v5, v6) = if (arg2) {
            (v0, v1, arg5, arg6)
        } else {
            (v1, v0, arg6, arg5)
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_kriya_v2_stable_pure(arg0, v3, v4, arg3, arg4, v5, v6);
    }

    public fun gate_quoted_vault(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: u64, arg2: u64, arg3: u64, arg4: u64) {
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_quoted_vault(arg0, arg1, arg2, arg3, arg4);
    }

    public fun gate_spring_lst<T0>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::LiquidStakingInfo<T0>, arg2: bool) {
        let v0 = 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::fee_config<T0>(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_bps_lst_pure(arg0, 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_sui_supply<T0>(arg1), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::liquid_staking::total_lst_supply<T0>(arg1), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::fees::sui_mint_fee_bps(v0), 0xb0575765166030556a6eafd3b1b970eba8183ff748860680245b9edd41c716e7::fees::redeem_fee_bps(v0), arg2);
    }

    public fun gate_steamm_cp_banked<T0, T1, T2, T3, T4, T5: drop>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>, arg2: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T1, T3>, arg3: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::Bank<T0, T2, T4>, arg4: &0xf95b06141ed4a174f239417323bde3f209b972f5930d8521ea38a52aff3a6ddf::lending_market::LendingMarket<T0>, arg5: bool, arg6: &0x2::clock::Clock) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>(arg1);
        let v2 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::pool_fee_config<T3, T4, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T5>(arg1);
        let (v3, v4) = if (arg5) {
            (0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T1, T3>(arg2, arg4, 1000000000, arg6), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T2, T4>(arg3, arg4, 1000000000, arg6))
        } else {
            (0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::to_btokens<T0, T2, T4>(arg3, arg4, 1000000000, arg6), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::bank::from_btokens<T0, T1, T3>(arg2, arg4, 1000000000, arg6))
        };
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_steamm_cp_banked_pure(arg0, v0, v1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::offset<T3, T4, T5>(arg1), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_numerator(v2), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_denominator(v2), v3, v4, arg5);
    }

    public fun gate_steamm_cp_direct<T0, T1, T2: drop>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::Pool<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>, arg2: bool) {
        let (v0, v1) = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::balance_amounts<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>(arg1);
        let v2 = 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::pool::pool_fee_config<T0, T1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::CpQuoter, T2>(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_steamm_cp_direct_pure(arg0, v0, v1, 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::cpmm::offset<T0, T1, T2>(arg1), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_numerator(v2), 0x4fb1cf45dffd6230305f1d269dd1816678cc8e3ba0b747a813a556921219f261::fees::fee_denominator(v2), arg2);
    }

    public fun gate_stsui_lst<T0>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>, arg2: bool) {
        let v0 = 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::fee_config<T0>(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_bps_lst_pure(arg0, 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::total_sui_supply<T0>(arg1), 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::total_lst_supply<T0>(arg1), 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::fees::sui_mint_fee_bps(v0), 0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::fees::redeem_fee_bps(v0), arg2);
    }

    public fun gate_volo_lst(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::StakePool, arg2: &0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::Metadata<0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::cert::CERT>, arg3: bool) {
        let v0 = 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::fee_config(arg1);
        0xcf0e480f3ec8f94567bccef628f042e65f79a213f66e197ea8fb0d111d4d776e::pure::gate_bps_lst_pure(arg0, 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::total_sui_supply(arg1), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::stake_pool::total_lst_supply(arg2), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::fee_config::stake_fee_bps(v0), 0x549e8b69270defbfafd4f94e17ec44cdbdd99820b33bda2278dea3b9a32d3f55::fee_config::unstake_fee_bps(v0), arg3);
    }

    fun read_bolt_oracle_price<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg1: &0x2::clock::Clock, arg2: bool) : (bool, u128) {
        if (arg2) {
            let v2 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::get_price<T1, T0>(arg0);
            let v3 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_response_pair_data(&v2);
            if (0x1::option::is_none<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v3)) {
                return (false, 0)
            };
            let v4 = 0x1::option::destroy_some<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(v3);
            let v5 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_data_price<T1, T0>(&v4);
            if (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::is_expired<T1, T0>(&v5, arg1)) {
                return (false, 0)
            };
            (true, 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::get_price<T1, T0>(&v5))
        } else {
            let v6 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::get_price<T0, T1>(arg0);
            let v7 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_response_pair_data(&v6);
            if (0x1::option::is_none<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v7)) {
                return (false, 0)
            };
            let v8 = 0x1::option::destroy_some<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(v7);
            let v9 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_data_price<T0, T1>(&v8);
            if (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::is_expired<T0, T1>(&v9, arg1)) {
                return (false, 0)
            };
            (true, 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::get_price<T0, T1>(&v9))
        }
    }

    // decompiled from Move bytecode v6
}

