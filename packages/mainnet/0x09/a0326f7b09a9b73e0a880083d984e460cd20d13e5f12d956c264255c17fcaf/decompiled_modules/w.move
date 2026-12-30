module 0x9a0326f7b09a9b73e0a880083d984e460cd20d13e5f12d956c264255c17fcaf::w {
    struct Fee has copy, drop {
        base: u64,
        volatility_reference: u64,
        index_reference: u64,
        max_volatility: u64,
        control: u128,
        bin_step: u128,
    }

    public fun a<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: &0x2::balance::Balance<T0>, arg2: &0x2::clock::Clock, arg3: u64) {
        walk<T0, T1>(arg0, 0x2::balance::value<T0>(arg1), true, arg2, arg3);
    }

    public fun b<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: &0x2::balance::Balance<T1>, arg2: &0x2::clock::Clock, arg3: u64) {
        walk<T0, T1>(arg0, 0x2::balance::value<T1>(arg1), false, arg2, arg3);
    }

    fun fee_of<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock) : Fee {
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::v_parameters<T0, T1>(arg0);
        let v1 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::bin_step_config(v0);
        let v2 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_reference(v0) as u64);
        let v3 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::index_reference(v0));
        let v4 = 0x2::clock::timestamp_ms(arg2) / 1000 - 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::last_update_timestamp(v0);
        if (v4 >= (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::filter_period(&v1) as u64)) {
            v3 = arg1;
            let v5 = if (v4 < (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::decay_period(&v1) as u64)) {
                (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_accumulator(v0) as u64) * (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::reduction_factor(&v1) as u64) / 10000
            } else {
                0
            };
            v2 = v5;
        };
        Fee{
            base                 : 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::base_fee_rate<T0, T1>(arg0),
            volatility_reference : v2,
            index_reference      : v3,
            max_volatility       : (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::max_volatility_accumulator(&v1) as u64),
            control              : (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::variable_fee_control(&v1) as u128),
            bin_step             : (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::bin_step(&v1) as u128),
        }
    }

    public fun first_a<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock, arg3: u64) {
        walk<T0, T1>(arg0, arg1, true, arg2, arg3);
    }

    public fun first_b<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u64, arg2: &0x2::clock::Clock, arg3: u64) {
        walk<T0, T1>(arg0, arg1, false, arg2, arg3);
    }

    fun rate_in(arg0: &Fee, arg1: u64) : u64 {
        if (arg0.control == 0) {
            return (0x1::u128::min((arg0.base as u128), 100000000) as u64)
        };
        let v0 = (0x1::u64::min(arg0.volatility_reference + 0x1::u64::diff(arg1, arg0.index_reference) * 10000, arg0.max_volatility) as u128) * arg0.bin_step;
        (0x1::u128::min((arg0.base as u128) + (arg0.control * v0 * v0 + 100000000000 - 1) / 100000000000, 100000000) as u64)
    }

    fun walk<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u64, arg2: bool, arg3: &0x2::clock::Clock, arg4: u64) {
        if (arg1 == 0) {
            return
        } else {
            let v0 = arg1;
            let v1 = 0;
            let v2 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg0));
            let v3 = fee_of<T0, T1>(arg0, v2, arg3);
            let v4 = v2 / 16;
            let v5 = v2 % 16;
            let v6 = 0;
            loop {
                if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg0, v4)) {
                    v6 = 0;
                    let v7 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::group_bins(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::borrow_bin_group(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_group_ref<T0, T1>(arg0, v4)));
                    loop {
                        let v8 = 0x1::vector::borrow<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(v7, v5);
                        let v9 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_a(v8);
                        let v10 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_b(v8);
                        let v11 = if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::liquidity_share(v8) > 0) {
                            true
                        } else if (v9 > 0) {
                            true
                        } else {
                            v10 > 0
                        };
                        if (v11) {
                            let v12 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::price(v8);
                            let v13 = if (arg2) {
                                v10
                            } else {
                                v9
                            };
                            let v14 = rate_in(&v3, v4 * 16 + v5);
                            if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::dlmm_math::calculate_amount_out(v0 - 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::dlmm_math::calculate_fee_inclusive(v0, v14), v12, arg2) <= v13) {
                                return
                            };
                            let v15 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::dlmm_math::calculate_amount_in(v13, v12, arg2);
                            v0 = v0 - v15 - 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::dlmm_math::calculate_fee_exclusive(v15, v14);
                            if (v0 == 0) {
                                return
                            };
                            v1 = v1 + 1;
                            assert!(v1 < arg4, 104);
                        };
                        if (arg2) {
                            if (v5 == 0) {
                                break
                            };
                            v5 = v5 - 1;
                            continue
                        };
                        if (v5 == 16 - 1) {
                            break
                        };
                        v5 = v5 + 1;
                    };
                } else {
                    let v16 = v6 + 1;
                    v6 = v16;
                    assert!(v16 <= 32, 104);
                };
                if (arg2) {
                    if (v4 > 0) {
                        v4 = v4 - 1;
                        v5 = 16 - 1;
                        continue
                    } else {
                        break
                    };
                };
                v4 = v4 + 1;
                v5 = 0;
            };
            abort 104
        };
    }

    // decompiled from Move bytecode v7
}

