module 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::vq_c {
    public fun c<T0, T1>(arg0: &mut 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::Ht, arg1: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg2: bool, arg3: &0x2::clock::Clock) {
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bitmap_mode(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::bin_manager<T0, T1>(arg1));
        let v1 = v0 == 0 || v0 == 3;
        let v2 = 0;
        while (v2 < 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::cn(arg0)) {
            let v3 = 0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::ra(arg0, v2);
            if (v3 > 0) {
                let v4 = if (v1) {
                    q<T0, T1>(arg1, arg2, v3, arg3)
                } else {
                    0
                };
                0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::sr(arg0, v2, v4);
            };
            v2 = v2 + 1;
        };
        0xcd3fa9d8ac34c996cb5879606ea9e06281b6009832a4a3ec88c5e40c4fbb0691::hz::np(arg0, 0x2::object::id<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>>(arg1), arg2);
    }

    fun lp(arg0: u128, arg1: u128) : u128 {
        arg0 - (arg0 * arg1 + 1000000000 - 1) / 1000000000
    }

    fun q<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: bool, arg2: u64, arg3: &0x2::clock::Clock) : u64 {
        if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::disable_swap(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::permissions<T0, T1>(arg0))) {
            return 0
        };
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::v_parameters<T0, T1>(arg0);
        let v1 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::bin_step_config(v0);
        let v2 = 0x2::clock::timestamp_ms(arg3) / 1000;
        let v3 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::last_update_timestamp(v0);
        if (v2 < v3) {
            return 0
        };
        let v4 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg0));
        let v5 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::index_reference(v0));
        let v6 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_reference(v0) as u64);
        let v7 = v2 - v3;
        if (v7 >= (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::filter_period(&v1) as u64)) {
            v5 = v4;
            if (v7 < (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::decay_period(&v1) as u64)) {
                let v8 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_accumulator(v0) as u128) * (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::reduction_factor(&v1) as u128) / 10000;
                if (v8 >= 4294967295) {
                    return 0
                };
                v6 = (v8 as u64);
            } else {
                v6 = 0;
            };
        };
        let v9 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::max_volatility_accumulator(&v1) as u64);
        let v10 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::variable_fee_control(&v1) as u256);
        let v11 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::protocol_fee_rate(v0) as u128);
        if (v11 > 1000000000) {
            return 0
        };
        let v12 = arg2;
        let v13 = 0;
        let v14 = v4;
        let v15 = 0;
        let v16 = 0;
        while (v12 > 0) {
            let v17 = false;
            while (!v17) {
                let v18 = v14 >> 4;
                if (!0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg0, v18)) {
                    v15 = v15 + 1;
                    if (v15 > 32) {
                        return 0
                    };
                    if (arg1) {
                        if (v18 == 0) {
                            return 0
                        };
                        v14 = v18 * 16 - 1;
                        continue
                    };
                    let v19 = (v18 + 1) * 16;
                    v14 = v19;
                    if (v19 > 887272) {
                        return 0
                    } else {
                        continue
                    };
                };
                if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_bin<T0, T1>(arg0, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_id_from_score(v14))) {
                    v17 = true;
                    continue
                };
                if (arg1) {
                    if (v14 == 0) {
                        return 0
                    };
                    v14 = v14 - 1;
                    continue
                };
                if (v14 >= 887272) {
                    return 0
                };
                v14 = v14 + 1;
            };
            v16 = v16 + 1;
            if (v16 > 64) {
                return 0
            };
            let v20 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_bin<T0, T1>(arg0, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_id_from_score(v14));
            let v21 = if (v5 >= v14) {
                v5 - v14
            } else {
                v14 - v5
            };
            let v22 = v6 + v21 * 10000;
            let v23 = if (v22 > v9) {
                v9
            } else {
                v22
            };
            let v24 = if (v10 == 0) {
                0
            } else {
                let v25 = (v23 as u256) * (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::bin_step(&v1) as u256);
                let v26 = v25 * v25;
                if (v26 > 340282366920938463463374607431768211455) {
                    return 0
                };
                let v27 = v10 * v26;
                if (v27 > 340282366920938463463374607431768211455) {
                    return 0
                };
                (v27 + 99999999999) / 100000000000
            };
            let v28 = ((0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::base_fee_rate<T0, T1>(arg0) as u128) as u256) + v24;
            let v29 = if (v28 > (100000000 as u256)) {
                100000000
            } else {
                (v28 as u128)
            };
            let v30 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::liquidity_share(v20);
            let v31 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_a(v20);
            let v32 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_b(v20);
            let v33 = if (v30 != 0) {
                true
            } else if (v31 != 0) {
                true
            } else {
                v32 != 0
            };
            if (v33) {
                let v34 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::price(v20) as u256);
                if (v34 == 0) {
                    return 0
                };
                let v35 = if (arg1) {
                    v32
                } else {
                    v31
                };
                let v36 = ((v12 as u128) * v29 + 1000000000 - 1) / 1000000000;
                let v37 = if (arg1) {
                    ((v12 as u256) - (v36 as u256)) * v34 / 18446744073709551616
                } else {
                    ((v12 as u256) - (v36 as u256)) * 18446744073709551616 / v34
                };
                if (v37 >= 18446744073709551615) {
                    return 0
                };
                if (v37 <= (v35 as u256)) {
                    if (v30 == 0 && lp(v36, v11) > 0) {
                        return 0
                    };
                    v13 = v13 + (v37 as u128);
                    v12 = 0;
                } else if (v35 > 0) {
                    let v38 = if (arg1) {
                        ((v35 as u256) * 18446744073709551616 + v34 - 1) / v34
                    } else {
                        ((v35 as u256) * v34 + 18446744073709551616 - 1) / 18446744073709551616
                    };
                    if (v38 >= 18446744073709551615) {
                        return 0
                    };
                    let v39 = ((v38 as u128) * v29 + 1000000000 - v29 - 1) / (1000000000 - v29);
                    let v40 = (v38 as u128) + v39;
                    if (v40 > (v12 as u128)) {
                        return 0
                    };
                    if (v30 == 0 && lp(v39, v11) > 0) {
                        return 0
                    };
                    v12 = v12 - (v40 as u64);
                    v13 = v13 + (v35 as u128);
                };
            };
            if (v12 > 0) {
                if (arg1) {
                    if (v14 == 0) {
                        return 0
                    };
                    v14 = v14 - 1;
                    continue
                };
                if (v14 >= 887272) {
                    return 0
                };
                v14 = v14 + 1;
            };
        };
        if (v13 == 0 || v13 > (18446744073709551615 as u128)) {
            return 0
        };
        let (v41, v42) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::reserves<T0, T1>(arg0);
        let v43 = if (arg1) {
            v42
        } else {
            v41
        };
        if (v13 > (v43 as u128)) {
            return 0
        };
        (v13 as u64)
    }

    // decompiled from Move bytecode v7
}

