module 0xed7ecf22f59a63d42e10fba25bfd3288651bc7e0aa273723643aa2a52ea24dc2::amm {
    public fun quote_aftermath<T0, T1, T2>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg2: u64, arg3: u64, arg4: u64) {
        if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T1>(arg1) == 0 || 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T2>(arg1) == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                let v2 = if (v1 == 0) {
                    true
                } else if (arg3 > 0 && v1 < arg3) {
                    true
                } else {
                    arg4 > 0 && v1 > arg4
                };
                if (v2) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v3 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::aftermath_apply_fee_haircut(v1, 0, arg2);
                    if (v3 == 0) {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                    } else {
                        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, v3));
                    };
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_bluemove<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &mut 0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::Dex_Info, arg2: bool, arg3: u64) {
        let (v0, v1) = 0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::token_reserves<T0, T1>(0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::get_pool<T0, T1>(arg1));
        let (v2, v3) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        if (v2 == 0 || v3 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v4 = 0;
        while (v4 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v4)) {
                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v4, 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::bluemove_compute_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v4), v2, v3, arg3));
            };
            v4 = v4 + 1;
        };
    }

    public fun quote_bucket_psm<T0>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg2: bool, arg3: u64, arg4: u64) {
        let v0 = if (arg2) {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_in_fee_rate<T0>(arg1, 0x1::option::none<address>())
        } else {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_out_fee_rate<T0>(arg1, 0x1::option::none<address>())
        };
        let v1 = 0;
        while (v1 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v1)) {
                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v1, 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::bucket_psm_compute_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v1), arg2, 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::decimal<T0>(arg1), 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::balance_amount<T0>(arg1), (0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(v0) as u256), arg3, arg4));
            };
            v1 = v1 + 1;
        };
    }

    public fun quote_flowx_v2<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::Container, arg2: bool) {
        let v0 = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::borrow_pair<T0, T1>(arg1);
        let (v1, v2) = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::get_reserves<T0, T1>(v0);
        let (v3, v4) = if (arg2) {
            (v1, v2)
        } else {
            (v2, v1)
        };
        0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::quote_constant_product(arg0, v3, v4, 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::fee_rate<T0, T1>(v0));
    }

    public fun quote_kriya_v2<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: bool, arg3: bool, arg4: u64, arg5: u64, arg6: u64, arg7: u64) {
        let (v0, v1, _) = 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::get_reserves<T0, T1>(arg1);
        let (v3, v4, v5, v6) = if (arg2) {
            (v0, v1, arg6, arg7)
        } else {
            (v1, v0, arg7, arg6)
        };
        if (v3 == 0 || v4 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v7 = 0;
        while (v7 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v7)) {
                let v8 = if (arg3) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::kriya_v2_stable_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v7), v3, v4, arg4, arg5, v5, v6)
                } else {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::kriya_v2_uncorrelated_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v7), v3, v4, arg4, arg5)
                };
                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v7, v8);
            };
            v7 = v7 + 1;
        };
    }

    public fun quote_stsui<T0>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::LiquidStakingInfo<T0>, arg2: bool) {
        let v0 = 0;
        while (v0 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v0)) {
                let v1 = 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v0);
                if (v1 == 0) {
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_dead(arg0, v0);
                } else {
                    let v2 = if (arg2) {
                        0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::sui_to_lst_mint_price<T0>(arg1, v1)
                    } else {
                        0xc35ee7fee75782806890cf8ed8536b52b4ba0ace0fb46b944f1155cc5945baa3::liquid_staking::lst_to_sui_redemption_price<T0>(arg1, v1)
                    };
                    0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v0, v2);
                };
            };
            v0 = v0 + 1;
        };
    }

    public fun quote_suidex<T0, T1>(arg0: &mut 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::Grid, arg1: &0xbfac5e1c6bf6ef29b12f7723857695fd2f4da9a11a7d88162c15e9124c243a4a::pair::Pair<T0, T1>, arg2: bool) {
        let (v0, v1, _) = 0xbfac5e1c6bf6ef29b12f7723857695fd2f4da9a11a7d88162c15e9124c243a4a::pair::get_reserves<T0, T1>(arg1);
        let (v3, v4) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        if (v3 == 0 || v4 == 0) {
            0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::mark_all_dead(arg0);
            return
        };
        let v5 = 0;
        while (v5 < 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::grid_len(arg0)) {
            if (0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::is_alive(arg0, v5)) {
                0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::set_amount_at(arg0, v5, 0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::suidex_compute_out(0xb97c91808bb8df50ff5b48e81491908d18fb793e75817aebec26243819ac6e7b::solver::amount_at(arg0, v5), v3, v4));
            };
            v5 = v5 + 1;
        };
    }

    // decompiled from Move bytecode v6
}

