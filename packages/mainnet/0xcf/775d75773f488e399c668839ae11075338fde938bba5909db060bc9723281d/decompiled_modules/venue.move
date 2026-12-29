module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue {
    public fun bluefin_curve<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u8, arg2: u8, arg3: &vector<u128>) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::pool(arg1, arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg0), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::get_fee_rate<T0, T1>(arg0), arg3)
    }

    public fun bolt_curve<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg1: u8, arg2: u8, arg3: u128, arg4: u128, arg5: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg6: &0x2::clock::Clock) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        let v0 = if (arg3 == 0) {
            true
        } else {
            let v1 = 0x1::bcs::to_bytes<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>>(arg0);
            !version_at(&v1, 48)
        };
        if (v0) {
            return 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(arg1, arg2)
        };
        let v2 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_info<T0>(arg0);
        let (_, v4, _, _, _, _, v9) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_info_inner(&v2);
        let (_, _, v12, _, _, v15, _, v17) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::quote_asset_info_inner(0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_asset_info<T0, T1>(arg0));
        let v18 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_balance<T0, T1>(arg0);
        let v19 = if (v9) {
            true
        } else if (!v17) {
            true
        } else {
            (100 as u256) * 1000000000000000000 / (arg3 as u256) > (v18 as u256)
        };
        if (v19) {
            return 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(arg1, arg2)
        };
        let v20 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulate_sell_swap<T0, T1>(arg0, arg5, arg6, 100);
        let (_, _, v23, v24, v25, _, _, _, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::simulation_result_inner(&v20);
        let v30 = (0x1::u128::min(v25, (0x1::option::destroy_with_default<u64>(v15, 18446744073709551615) as u128)) as u64);
        let v31 = if (v30 > v18) {
            v30 - v18
        } else {
            0
        };
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote::oracle(arg1, arg2, arg3, arg4, v23 + 0x1::u64::max(v24, v12 * 1000), v4, v18, v31)
    }

    public fun bolt_is_open(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle) : bool {
        let v0 = 0x1::bcs::to_bytes<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle>(arg0);
        version_at(&v0, 8)
    }

    public fun bolt_price<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg1: &0x2::clock::Clock) : u128 {
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::get_price<T0, T1>(arg0);
        let v1 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_response_pair_data(&v0);
        if (0x1::option::is_none<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v1)) {
            return 0
        };
        let v2 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_data_price<T0, T1>(0x1::option::borrow<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v1));
        if (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::is_expired<T0, T1>(&v2, arg1)) {
            0
        } else {
            0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::get_price<T0, T1>(&v2)
        }
    }

    public fun book_curve<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: u8, arg2: u8, arg3: u64, arg4: 0x1::option::Option<u64>, arg5: &0x2::clock::Clock) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        let (v0, v1, v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_ticks_from_mid<T0, T1>(arg0, arg3, arg5);
        let (v4, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg0);
        let (_, v8, v9) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::book(arg1, arg2, v4, arg4, v8, v9, v0, v1, v2, v3)
    }

    public fun cetus_curve<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: u8, arg2: u8, arg3: &vector<u128>) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::pool(arg1, arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg0), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::fee_rate<T0, T1>(arg0), arg3)
    }

    public(friend) fun dlmm_curve<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u8, arg2: u8, arg3: u64, arg4: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg5: &0x2::clock::Clock) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bitmap_mode(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::bin_manager<T0, T1>(arg0));
        let v1 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg0));
        let v2 = if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::version(arg4) != 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::current_version()) {
            true
        } else if (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::disable_swap(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::permissions<T0, T1>(arg0))) {
            true
        } else if (v0 != 0 && v0 != 3) {
            true
        } else {
            !0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg0, v1 >> 4)
        };
        if (v2) {
            return 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(arg1, arg2)
        };
        let v3 = 0x2::clock::timestamp_ms(arg5) / 1000;
        let v4 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::v_parameters<T0, T1>(arg0);
        let v5 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::last_update_timestamp(v4);
        let v6 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::bin_step_config(v4);
        let v7 = if (v3 > v5) {
            v3 - v5
        } else {
            0
        };
        let (v8, v9) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote::volatility(v7, (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::filter_period(&v6) as u64), (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::decay_period(&v6) as u64), (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::reduction_factor(&v6) as u64), v1, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::bin_score(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::index_reference(v4)), (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_reference(v4) as u64), (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::parameters::volatility_accumulator(v4) as u64));
        let v10 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::max_volatility_accumulator(&v6) as u64);
        let v11 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::variable_fee_control(&v6) as u64);
        let v12 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::base_fee_rate<T0, T1>(arg0);
        let v13 = (0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::bin_step(&v6) as u64);
        let v14 = group<T0, T1>(arg0, v1 >> 4);
        let (v15, v16) = side<T0, T1>(arg0, v14, v1, true, arg3);
        let v17 = v16;
        let v18 = v15;
        let (v19, v20) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote::bins(&v18, &v17, true, v1, v8, v9, v10, v12, v11, v13);
        let (v21, v22) = side<T0, T1>(arg0, v14, v1, false, arg3);
        let v23 = v22;
        let v24 = v21;
        let (v25, v26) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote::bins(&v24, &v23, false, v1, v8, v9, v10, v12, v11, v13);
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::quoted(arg1, arg2, 0, 0, v19, v20, v25, v26)
    }

    fun group<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u64) : &vector<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin> {
        0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::group_bins(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::borrow_bin_group(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::borrow_group_ref<T0, T1>(arg0, arg1)))
    }

    fun limit(arg0: u128, arg1: bool) : u128 {
        if (arg1) {
            arg0 - arg0 / 32
        } else {
            arg0 + arg0 / 32
        }
    }

    fun side<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: &vector<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>, arg2: u64, arg3: bool, arg4: u64) : (vector<u64>, vector<u128>) {
        let v0 = arg2;
        let v1 = vector[];
        let v2 = vector[];
        loop {
            let v3 = 0x1::vector::borrow<0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::Bin>(arg1, v0 & 15);
            let v4 = if (arg3) {
                0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_b(v3)
            } else {
                0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::amount_a(v3)
            };
            0x1::vector::push_back<u64>(&mut v2, v4);
            0x1::vector::push_back<u128>(&mut v1, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::bin::price(v3));
            if (0x1::vector::length<u64>(&v2) == arg4) {
                break
            };
            let v5 = if (arg3) {
                v0 - 1
            } else {
                v0 + 1
            };
            if (v5 >> 4 != arg2 >> 4) {
                if (!0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::contains_group<T0, T1>(arg0, v5 >> 4)) {
                    break
                };
                arg1 = group<T0, T1>(arg0, v5 >> 4);
            };
            v0 = v5;
        };
        (v2, v1)
    }

    public fun swap_bluefin<T0, T1>(arg0: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg5: &0x2::clock::Clock) {
        let v0 = if (arg1) {
            0x2::balance::value<T0>(arg2)
        } else {
            0x2::balance::value<T1>(arg3)
        };
        let (v1, v2, v3) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg5, arg4, arg0, arg1, true, v0, limit(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0), arg1));
        let v4 = v3;
        let (v5, v6) = if (arg1) {
            (0x2::balance::split<T0>(arg2, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v4)))
        };
        0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg4, arg0, v5, v6, v4);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public fun swap_bolt<T0, T1>(arg0: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: u64, arg5: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) {
        let (v0, v1) = if (arg1) {
            0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::swap_sell<T0, T1>(arg0, arg5, arg6, 0x2::balance::split<T0>(arg2, 0x1::u64::min(0x2::balance::value<T0>(arg2), arg4)), 0x1::option::none<u64>(), arg7)
        } else {
            0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::swap_buy<T0, T1>(arg0, arg5, arg6, 0x2::balance::split<T1>(arg3, 0x1::u64::min(0x2::balance::value<T1>(arg3), arg4)), 0x1::option::none<u64>(), arg7)
        };
        0x2::balance::join<T0>(arg2, v0);
        0x2::balance::join<T1>(arg3, v1);
    }

    public fun swap_book<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: &0x2::clock::Clock, arg5: &mut 0x2::tx_context::TxContext) {
        let (v0, v1, v2) = if (arg1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_base_for_quote<T0, T1>(arg0, 0x2::coin::from_balance<T0>(0x2::balance::withdraw_all<T0>(arg2), arg5), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg5), 0, arg4, arg5)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quote_for_base<T0, T1>(arg0, 0x2::coin::from_balance<T1>(0x2::balance::withdraw_all<T1>(arg3), arg5), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg5), 0, arg4, arg5)
        };
        0x2::balance::join<T0>(arg2, 0x2::coin::into_balance<T0>(v0));
        0x2::balance::join<T1>(arg3, 0x2::coin::into_balance<T1>(v1));
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v2);
    }

    public fun swap_book_deep<T0, T1>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &0x2::clock::Clock, arg7: &mut 0x2::tx_context::TxContext) : u64 {
        let (v0, v1) = if (arg1) {
            let (_, v3, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg0);
            let v5 = 0x2::balance::value<T0>(arg2) - 0x2::balance::value<T0>(arg2) % v3;
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T0>(arg5, 0x2::coin::from_balance<T0>(0x2::balance::split<T0>(arg2, v5), arg7), arg7);
            (v5, v5)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::deposit<T1>(arg5, 0x2::coin::from_balance<T1>(0x2::balance::withdraw_all<T1>(arg3), arg7), arg7);
            (arg4, 0x2::balance::value<T1>(arg3))
        };
        let v6 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::generate_proof_as_owner(arg5, arg7);
        let v7 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::place_market_order<T0, T1>(arg0, arg5, &v6, 0, 1, v0, !arg1, true, arg6, arg7);
        let (v8, v9) = if (arg1) {
            (v1 - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v7), 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v7))
        } else {
            (0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::executed_quantity(&v7), v1 - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::cumulative_quote_quantity(&v7))
        };
        let v10 = take<T0>(arg5, v8, arg7);
        0x2::balance::join<T0>(arg2, v10);
        0x2::balance::join<T1>(arg3, take<T1>(arg5, v9, arg7));
        0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order_info::paid_fees(&v7)
    }

    public fun swap_cetus<T0, T1>(arg0: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg5: &0x2::clock::Clock) {
        let v0 = if (arg1) {
            0x2::balance::value<T0>(arg2)
        } else {
            0x2::balance::value<T1>(arg3)
        };
        let (v1, v2, v3) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg4, arg0, arg1, true, v0, limit(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0), arg1), arg5);
        let v4 = v3;
        let (v5, v6) = if (arg1) {
            (0x2::balance::split<T0>(arg2, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v4)))
        };
        0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg4, arg0, v5, v6, v4);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public(friend) fun swap_dlmm<T0, T1>(arg0: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: u64, arg5: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg6: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg7: &0x2::clock::Clock, arg8: &0x2::tx_context::TxContext) {
        let v0 = if (arg1) {
            0x2::balance::value<T0>(arg2)
        } else {
            0x2::balance::value<T1>(arg3)
        };
        let (v1, v2, v3) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::flash_swap<T0, T1>(arg0, arg1, true, 0x1::u64::min(v0, arg4), arg5, arg6, arg7, arg8);
        let v4 = v3;
        let (v5, v6) = if (arg1) {
            (0x2::balance::split<T0>(arg2, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::pay_amount<T0, T1>(&v4)), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::pay_amount<T0, T1>(&v4)))
        };
        0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::repay_flash_swap<T0, T1>(arg0, v5, v6, v4, arg6);
        0x2::balance::join<T0>(arg2, v1);
        0x2::balance::join<T1>(arg3, v2);
    }

    public fun swap_tide<T0, T1>(arg0: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: u64, arg5: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg6: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg7: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg1) {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_bid<T0, T1>(arg0)
        } else {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_ask<T0, T1>(arg0)
        };
        if (arg1) {
            let v1 = 0x1::u64::min(0x2::balance::value<T0>(arg2), arg4);
            let (v2, v3) = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::swap_exact_base_for_quote<T0, T1>(arg5, arg6, arg7, arg0, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::new_quote_fill(*0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_hash(0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v0)), v1), 0x2::balance::split<T0>(arg2, v1), arg8, arg9);
            0x2::balance::join<T0>(arg2, v3);
            0x2::balance::join<T1>(arg3, v2);
        } else {
            let v4 = 0x1::u64::min(0x2::balance::value<T1>(arg3), arg4);
            let (v5, v6) = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::swap_exact_quote_for_base<T0, T1>(arg5, arg6, arg7, arg0, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::new_quote_fill(*0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_hash(0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v0)), v4), 0x2::balance::split<T1>(arg3, v4), arg8, arg9);
            0x2::balance::join<T0>(arg2, v5);
            0x2::balance::join<T1>(arg3, v6);
        };
    }

    public fun swap_turbos<T0, T1, T2>(arg0: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: bool, arg2: &mut 0x2::balance::Balance<T0>, arg3: &mut 0x2::balance::Balance<T1>, arg4: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg5: &0x2::clock::Clock, arg6: &mut 0x2::tx_context::TxContext) {
        let v0 = if (arg1) {
            0x2::balance::value<T0>(arg2)
        } else {
            0x2::balance::value<T1>(arg3)
        };
        let (v1, v2, v3) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg0, 0x2::tx_context::sender(arg6), arg1, (v0 as u128), true, limit(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), arg1), arg5, arg4, arg6);
        let v4 = v3;
        let (_, _, v7) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v4);
        let (v8, v9) = if (arg1) {
            (0x2::balance::split<T0>(arg2, v7), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x2::balance::split<T1>(arg3, v7))
        };
        0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg0, 0x2::coin::from_balance<T0>(v8, arg6), 0x2::coin::from_balance<T1>(v9, arg6), v4, arg4);
        0x2::balance::join<T0>(arg2, 0x2::coin::into_balance<T0>(v1));
        0x2::balance::join<T1>(arg3, 0x2::coin::into_balance<T1>(v2));
    }

    fun take<T0>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg1: u64, arg2: &mut 0x2::tx_context::TxContext) : 0x2::balance::Balance<T0> {
        if (arg1 > 0) {
            0x2::coin::into_balance<T0>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::withdraw<T0>(arg0, arg1, arg2))
        } else {
            0x2::balance::zero<T0>()
        }
    }

    public fun tide_curve<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg1: u8, arg2: u8, arg3: u64, arg4: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg5: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg6: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg7: &0x2::clock::Clock) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        let v0 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_fee_override<T0, T1>(arg0);
        let v1 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::fee_override(arg6);
        let v2 = 0x1::option::is_some<u16>(v0) && *0x1::option::borrow<u16>(v0) == 0 || 0x1::option::is_some<u16>(v1) && *0x1::option::borrow<u16>(v1) == 0;
        let v3 = if (!v2) {
            true
        } else if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::version(arg4) > 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::current_version_const()) {
            true
        } else if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::paused(arg5)) {
            true
        } else if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::paused(arg6)) {
            true
        } else if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_paused<T0, T1>(arg0)) {
            true
        } else {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_rebalance_pending<T0, T1>(arg0)
        };
        if (v3) {
            return 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(arg1, arg2)
        };
        let v4 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::signer_policy_version(arg5, 0x2::object::id<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker>(arg6));
        let v5 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_inventory_version<T0, T1>(arg0);
        let (v6, v7) = tide_side(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_bid<T0, T1>(arg0), true, arg3, v4, v5, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_quote_value<T0, T1>(arg0), arg7);
        let (v8, v9) = tide_side(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_ask<T0, T1>(arg0), false, arg3, v4, v5, 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_base_value<T0, T1>(arg0), arg7);
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::quoted(arg1, arg2, 0, 0, v6, v7, v8, v9)
    }

    fun tide_side(arg0: &0x1::option::Option<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: &0x2::clock::Clock) : (vector<u64>, vector<u64>) {
        if (0x1::option::is_none<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(arg0)) {
            return (vector[], vector[])
        };
        let v0 = 0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(arg0);
        let v1 = 0x2::clock::timestamp_ms(arg6);
        let v2 = if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_sig_expiry_ms(v0) <= v1) {
            true
        } else if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_cancelled(v0)) {
            true
        } else if (0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_signer_policy_version(v0) != arg3) {
            true
        } else {
            0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_inventory_version(v0) != arg4
        };
        if (v2) {
            return (vector[], vector[])
        };
        let v3 = 0x1::bcs::to_bytes<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v0);
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote::layers(&v3, arg1, v1, arg2, arg5)
    }

    public fun turbos_curve<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: u8, arg2: u8, arg3: &vector<u128>) : 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve {
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::pool(arg1, arg2, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg0), (0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_fee<T0, T1, T2>(arg0) as u64), arg3)
    }

    fun version_at(arg0: &vector<u8>, arg1: u64) : bool {
        0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::quote::number(arg0, 0x1::vector::length<u8>(arg0) - arg1, 8) == 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::version()
    }

    // decompiled from Move bytecode v7
}

