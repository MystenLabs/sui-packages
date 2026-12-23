module 0xbc8fb048cf3f4a82fef99e992a90bc5c9d56caba588917ddc43ac4f0e3bad96f::amm {
    public fun curve_aftermath<T0, T1, T2>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg2: u64, arg3: u64) {
        let v0 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T1>(arg1) == 0) {
            true
        } else if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T2>(arg1) == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000000000000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v1 = (((arg2 as u256) * (1000000000000000000 - (arg3 as u256)) / 1000000000000000000) as u64);
        if (v1 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, arg2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, v1));
    }

    public fun curve_bluemove<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &mut 0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::Dex_Info, arg2: bool, arg3: u64) {
        let (v0, v1) = 0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::token_reserves<T0, T1>(0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::get_pool<T0, T1>(arg1));
        let (v2, v3) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_cpmm_curve(arg0, (v2 as u256), (v3 as u256), arg3 * 100, 0);
    }

    public fun curve_bucket_psm<T0>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg2: bool, arg3: u64) {
        let v0 = 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::balance_amount<T0>(arg1);
        let v1 = if (arg2) {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_in_fee_rate<T0>(arg1, 0x1::option::none<address>())
        } else {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_out_fee_rate<T0>(arg1, 0x1::option::none<address>())
        };
        let v2 = (0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(v1) as u256);
        if (v2 >= 1000000000 || !arg2 && v0 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let (v3, v4) = psm_unit_ratio(arg2, 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::decimal<T0>(arg1));
        if (v3 == 0 || v4 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
            return
        };
        let v5 = if (arg2) {
            if (arg3 > 0) {
                (arg3 as u256)
            } else {
                1000000000000000
            }
        } else {
            let v6 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div((v0 as u256), v3, v4);
            if (arg3 > 0 && (arg3 as u256) < v6) {
                (arg3 as u256)
            } else {
                v6
            }
        };
        let v7 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div(v5, v4, v3), 1000000000 - v2, 1000000000);
        let v8 = if (v5 > 0) {
            if (v7 > 0) {
                if (v5 <= 18446744073709551615) {
                    v7 <= 18446744073709551615
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        if (v8) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_curve(arg0, (v5 as u64), (v7 as u64));
        } else {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve());
        };
    }

    public fun curve_cetus_dlmm<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: bool, arg3: u64) {
        let v0 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::new_curve();
        if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::disable_swap(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::permissions<T0, T1>(arg1))) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v1 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::base_fee_rate<T0, T1>(arg1) as u256);
        if (v1 >= 1000000000) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
            return
        };
        let v2 = if (arg3 == 0) {
            1
        } else if (arg3 > 16) {
            16
        } else {
            arg3
        };
        let v3 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg1));
        let v4 = 0;
        while (v4 < v2) {
            let v5 = v3 / 1000;
            let v6 = v3 % 1000;
            if (!0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg1, v5)) {
                break
            };
            let v7 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::group_bins(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::borrow_bin_group(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_group_ref<T0, T1>(arg1, v5)));
            if (v6 >= 0x1::vector::length<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v7)) {
                break
            };
            let v8 = 0x1::vector::borrow<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v7, v6);
            let v9 = if (arg2) {
                0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_b(v8)
            } else {
                0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_a(v8)
            };
            let v10 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::price(v8) as u256);
            if (v9 > 0 && v10 > 0) {
                let v11 = if (arg2) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up((v9 as u256), 18446744073709551616, v10)
                } else {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up((v9 as u256), v10, 18446744073709551616)
                };
                let v12 = 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::math::mul_div_up(v11, 1000000000, 1000000000 - v1);
                if (v12 > 0 && v12 <= 18446744073709551615) {
                    0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_linear_segment(&mut v0, (v12 as u64), v9);
                };
            };
            v4 = v4 + 1;
            if (arg2) {
                if (v3 == 0) {
                    break
                };
                v3 = v3 - 1;
                continue
            };
            v3 = v3 + 1;
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_hop(arg0, v0);
    }

    public fun curve_flowx_v2<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::Container, arg2: bool) {
        let v0 = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::borrow_pair<T0, T1>(arg1);
        let (v1, v2) = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::get_reserves<T0, T1>(v0);
        let (v3, v4) = if (arg2) {
            (v1, v2)
        } else {
            (v2, v1)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_cpmm_curve(arg0, (v3 as u256), (v4 as u256), 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::fee_rate<T0, T1>(v0) * 100, 0);
    }

    public fun curve_kriya_v2<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: bool, arg3: u64) {
        let (v0, v1, _) = 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::get_reserves<T0, T1>(arg1);
        let (v3, v4) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_cpmm_curve(arg0, (v3 as u256), (v4 as u256), arg3, 0);
    }

    public fun curve_suidex<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::RouteSolver, arg1: &0xbfac5e1c6bf6ef29b12f7723857695fd2f4da9a11a7d88162c15e9124c243a4a::pair::Pair<T0, T1>, arg2: bool) {
        let (v0, v1, _) = 0xbfac5e1c6bf6ef29b12f7723857695fd2f4da9a11a7d88162c15e9124c243a4a::pair::get_reserves<T0, T1>(arg1);
        let (v3, v4) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::solver::push_cpmm_curve(arg0, v3, v4, 3000, 0);
    }

    public fun gate_aftermath<T0, T1, T2>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::Pool<T0>, arg2: u64, arg3: u64) {
        let v0 = if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T1>(arg1) == 0) {
            true
        } else if (0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::pool::balance_of<T0, T2>(arg1) == 0) {
            true
        } else if (arg2 == 0) {
            true
        } else {
            (arg3 as u256) >= 1000000000000000000
        };
        if (v0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v1 = (((arg2 as u256) * (1000000000000000000 - (arg3 as u256)) / 1000000000000000000) as u64);
        if (v1 == 0) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, arg2, 0xefe170ec0be4d762196bedecd7a065816576198a6527c99282a2551aaa7da38c::math::calc_swap_exact_in_direct<T0, T1, T2>(arg1, v1), 0);
    }

    public fun gate_bluemove<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &mut 0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::Dex_Info, arg2: bool, arg3: u64) {
        let (v0, v1) = 0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::token_reserves<T0, T1>(0xb24b6789e088b876afabca733bed2299fbc9e2d6369be4d1acfa17d8145454d9::swap::get_pool<T0, T1>(arg1));
        let (v2, v3) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, v2, v3, arg3 * 100);
    }

    public fun gate_bucket_psm<T0>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::Pool<T0>, arg2: bool) {
        let v0 = if (arg2) {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_in_fee_rate<T0>(arg1, 0x1::option::none<address>())
        } else {
            0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::swap_out_fee_rate<T0>(arg1, 0x1::option::none<address>())
        };
        let v1 = (0x665188033384920a5bb5dcfb2ef21f54b4568d08b431718b97e02e5c184b92cc::float::to_scaled_val(v0) as u256);
        if (!arg2 && 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::balance_amount<T0>(arg1) == 0 || v1 >= 1000000000) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let (v2, v3) = psm_unit_ratio(arg2, 0xc2ae6693383e4a81285136effc8190c7baaf0e75aafa36d1c69cd2170cfc3803::pool::decimal<T0>(arg1));
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, v2, v3, ((v1 / 1000) as u64));
    }

    public fun gate_cetus_dlmm<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: bool) {
        if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::disable_swap(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::permissions<T0, T1>(arg1))) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg1));
        let v1 = v0 / 1000;
        let v2 = v0 % 1000;
        if (!0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg1, v1)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v3 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::group_bins(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::borrow_bin_group(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_group_ref<T0, T1>(arg1, v1)));
        if (v2 >= 0x1::vector::length<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v3)) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        let v4 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::price(0x1::vector::borrow<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v3, v2)) as u256);
        let v5 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::base_fee_rate<T0, T1>(arg1) / 1000;
        if (v4 == 0 || (v5 as u256) >= 1000000) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::mark_dead(arg0);
            return
        };
        if (arg2) {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, 18446744073709551616, v4, v5);
        } else {
            0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, v4, 18446744073709551616, v5);
        };
    }

    public fun gate_flowx_v2<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::Container, arg2: bool) {
        let v0 = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::factory::borrow_pair<T0, T1>(arg1);
        let (v1, v2) = 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::get_reserves<T0, T1>(v0);
        let (v3, v4) = if (arg2) {
            (v1, v2)
        } else {
            (v2, v1)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, v3, v4, 0xba153169476e8c3114962261d1edc70de5ad9781b83cc617ecc8c1923191cae0::pair::fee_rate<T0, T1>(v0) * 100);
    }

    public fun gate_kriya_v2<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::Pool<T0, T1>, arg2: bool, arg3: u64) {
        let (v0, v1, _) = 0xa0eba10b173538c8fecca1dff298e488402cc9ff374f8a12ca7758eebe830b66::spot_dex::get_reserves<T0, T1>(arg1);
        let (v3, v4) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_u64_ratio(arg0, v3, v4, arg3);
    }

    public fun gate_suidex<T0, T1>(arg0: &mut 0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::Gate, arg1: &0xbfac5e1c6bf6ef29b12f7723857695fd2f4da9a11a7d88162c15e9124c243a4a::pair::Pair<T0, T1>, arg2: bool) {
        let (v0, v1, _) = 0xbfac5e1c6bf6ef29b12f7723857695fd2f4da9a11a7d88162c15e9124c243a4a::pair::get_reserves<T0, T1>(arg1);
        let (v3, v4) = if (arg2) {
            (v0, v1)
        } else {
            (v1, v0)
        };
        0xb8597e24eee8edb5cdbe547bc93acc3c902ebd5e88c48e8c31ec4615980cbb1a::gate::add_ratio(arg0, v3, v4, 3000);
    }

    fun pow10_u256(arg0: u8) : u256 {
        if (arg0 > 18) {
            return 0
        };
        let v0 = 1;
        let v1 = 0;
        while (v1 < arg0) {
            v0 = v0 * 10;
            v1 = v1 + 1;
        };
        v0
    }

    public fun psm_unit_ratio(arg0: bool, arg1: u8) : (u256, u256) {
        if (arg0) {
            if (arg1 >= 6) {
                (pow10_u256(arg1 - 6), 1)
            } else {
                (1, pow10_u256(6 - arg1))
            }
        } else if (arg1 >= 6) {
            (1, pow10_u256(arg1 - 6))
        } else {
            (pow10_u256(6 - arg1), 1)
        }
    }

    // decompiled from Move bytecode v6
}

