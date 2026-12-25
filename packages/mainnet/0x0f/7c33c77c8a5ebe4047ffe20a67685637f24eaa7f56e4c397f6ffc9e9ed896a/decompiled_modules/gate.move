module 0xf7c33c77c8a5ebe4047ffe20a67685637f24eaa7f56e4c397f6ffc9e9ed896a::gate {
    public fun assert_clmm_inv_spread_bps(arg0: u128, arg1: u128, arg2: u64) : u64 {
        assert!(arg0 > 0 && arg1 > 0, 3006);
        let v0 = (arg0 as u256) * (arg1 as u256) >> 64;
        assert!(v0 < 1329227995784915872903807060280344576, 3007);
        let v1 = v0 * v0;
        assert!(v1 > 340282366920938463463374607431768211456, 3006);
        let v2 = (v1 - 340282366920938463463374607431768211456) * 10000 / 340282366920938463463374607431768211456;
        assert!(v2 >= (arg2 as u256), 3006);
        if (v2 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v2 as u64)
        }
    }

    public fun assert_clmm_spread_bps(arg0: u128, arg1: u128, arg2: u64) : u64 {
        assert!(arg0 > 0 && arg1 > arg0, 3006);
        let v0 = (arg0 as u256);
        let v1 = (arg1 as u256);
        assert_u256_ratio_spread_bps(v0 * v0, v1 * v1, arg2)
    }

    public fun assert_deadline_and_epoch(arg0: &0x2::clock::Clock, arg1: u64, arg2: u64, arg3: &0x2::tx_context::TxContext) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 3001);
        assert!(0x2::tx_context::epoch(arg3) == arg2, 3002);
    }

    public fun assert_deadline_ms(arg0: &0x2::clock::Clock, arg1: u64) {
        assert!(0x2::clock::timestamp_ms(arg0) <= arg1, 3001);
    }

    fun assert_dir_u128(arg0: u128, arg1: u128, arg2: bool) {
        if (arg2) {
            assert!(arg0 >= arg1, 3003);
        } else {
            assert!(arg0 <= arg1, 3003);
        };
    }

    public fun assert_u256_ratio_spread_bps(arg0: u256, arg1: u256, arg2: u64) : u64 {
        assert!(arg0 > 0 && arg1 > arg0, 3006);
        let v0 = arg1 - arg0;
        let v1 = if (v0 <= 11579208923731619542357098500868790785326998466564056403945758400791312963) {
            v0 * 10000 / arg0
        } else {
            let v2 = v0 / arg0;
            if (v2 > 18446744073709551615 / 10000) {
                18446744073709551615
            } else {
                let v3 = v0 % arg0;
                let v4 = if (v3 <= 11579208923731619542357098500868790785326998466564056403945758400791312963) {
                    v3 * 10000 / arg0
                } else {
                    let v5 = if (arg0 % 10000 == 0) {
                        arg0 / 10000
                    } else {
                        arg0 / 10000 + 1
                    };
                    v3 / v5
                };
                v2 * 10000 + v4
            }
        };
        assert!(v1 >= (arg2 as u256), 3006);
        if (v1 > 18446744073709551615) {
            (18446744073709551615 as u64)
        } else {
            (v1 as u64)
        }
    }

    public fun gate_bluefin<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg1: u128, arg2: bool) : u128 {
        assert!(0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg0) > 0, 3005);
        let v0 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg0);
        assert_dir_u128(v0, arg1, arg2);
        v0
    }

    public fun gate_bolt<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::GlobalConfig, arg1: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg2: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg3: &0x2::clock::Clock, arg4: bool, arg5: u128, arg6: u128, arg7: u64) : u128 {
        assert!(!0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::is_protocol_paused(arg0), 3004);
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_pool_info<T0>(arg1);
        let (_, _, _, _, _, _, v7) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::pool_info_inner(&v0);
        assert!(!v7, 3004);
        let (_, _, _, _, _, _, _, v15) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::quote_asset_info_inner(0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_asset_info<T0, T1>(arg1));
        assert!(v15, 3004);
        let v16 = if (arg4) {
            try_bolt_price<T0, T1>(arg2, arg3)
        } else {
            try_bolt_price<T1, T0>(arg2, arg3)
        };
        assert!(v16 > 0, 3009);
        assert!(v16 >= arg5 && v16 <= arg6, 3003);
        let v17 = if (arg4) {
            let (v18, _) = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_base_liquidity_inner<T0>(arg1);
            v18
        } else {
            0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::get_quote_balance<T0, T1>(arg1)
        };
        assert!(v17 >= arg7, 3008);
        v16
    }

    public fun gate_cetus<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg1: u128, arg2: bool) : u128 {
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::is_allow_swap<T0, T1>(arg0), 3004);
        assert!(0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg0) > 0, 3005);
        let v0 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg0);
        assert_dir_u128(v0, arg1, arg2);
        v0
    }

    public fun gate_cetus_dlmm<T0, T1>(arg0: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T0, T1>, arg1: u128, arg2: bool, arg3: u64, arg4: bool) : u128 {
        assert!(!0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::disable_swap(0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::permissions<T0, T1>(arg0)), 3004);
        let v0 = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::effective_bin_price<T0, T1>(arg0, 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::active_id<T0, T1>(arg0));
        assert_dir_u128(v0, arg1, arg2);
        let (v1, v2) = 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::amounts_in_active_bin<T0, T1>(arg0);
        let v3 = if (arg4) {
            v2
        } else {
            v1
        };
        assert!(v3 >= arg3, 3008);
        v0
    }

    public fun gate_db3_mid_price<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: u64) : u64 {
        let v0 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::mid_price<T0, T1>(arg0, arg1);
        assert!(v0 >= arg2 && v0 <= arg3, 3003);
        v0
    }

    public fun gate_db3_min_out<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: u64, arg3: bool, arg4: bool, arg5: u64) : u64 {
        assert!(arg2 > 0, 3003);
        let v0 = if (arg3) {
            if (arg4) {
                let (v1, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out<T0, T1>(arg0, arg2, arg1);
                v1
            } else {
                let (v4, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_base_quantity_out_input_fee<T0, T1>(arg0, arg2, arg1);
                v4
            }
        } else if (arg4) {
            let (_, v8, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out<T0, T1>(arg0, arg2, arg1);
            v8
        } else {
            let (_, v11, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_quote_quantity_out_input_fee<T0, T1>(arg0, arg2, arg1);
            v11
        };
        assert!(v0 >= arg5, 3003);
        v0
    }

    public fun gate_db3_top_of_book<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: &0x2::clock::Clock, arg2: bool, arg3: u64) : u64 {
        if (arg2) {
            let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_ask_price<T0, T1>(arg0, arg1);
            assert!(0x1::option::is_some<u64>(&v1), 3010);
            let v2 = 0x1::option::extract<u64>(&mut v1);
            assert!(v2 <= arg3, 3003);
            v2
        } else {
            let v3 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::best_bid_price<T0, T1>(arg0, arg1);
            assert!(0x1::option::is_some<u64>(&v3), 3010);
            let v4 = 0x1::option::extract<u64>(&mut v3);
            assert!(v4 >= arg3, 3003);
            v4
        }
    }

    public fun gate_flowx_v3<T0, T1>(arg0: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::Pool<T0, T1>, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg2: u128, arg3: bool) : u128 {
        assert!(!0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::is_paused(arg1) && !0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::is_locked<T0, T1>(arg0), 3004);
        assert!(0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(arg0) > 0, 3005);
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(arg0);
        assert_dir_u128(v0, arg2, arg3);
        v0
    }

    public fun gate_fluid_ob2<T0, T1>(arg0: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg1: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T1>, arg2: &0x2::clock::Clock, arg3: bool, arg4: u64, arg5: u64) {
        let v0 = if (!0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::paused(arg0)) {
            if (!0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_paused<T0, T1>(arg1)) {
                !0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_rebalance_pending<T0, T1>(arg1)
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 3004);
        if (arg3) {
            let v1 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_bid<T0, T1>(arg1);
            assert!(0x1::option::is_some<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v1), 3010);
            let v2 = 0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v1);
            assert!(!0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_cancelled(v2), 3010);
            assert!(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_sig_expiry_ms(v2) > 0x2::clock::timestamp_ms(arg2), 3001);
            let v3 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_total_depth(v2);
            let v4 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_cumulative_filled_in(v2);
            let v5 = if (v3 > v4) {
                v3 - v4
            } else {
                0
            };
            assert!(v5 >= arg4, 3008);
            assert!(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_quote_value<T0, T1>(arg1) >= arg5, 3008);
        } else {
            let v6 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_ask<T0, T1>(arg1);
            assert!(0x1::option::is_some<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v6), 3010);
            let v7 = 0x1::option::borrow<0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::QuoteEntryV2>(v6);
            assert!(!0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_cancelled(v7), 3010);
            assert!(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_sig_expiry_ms(v7) > 0x2::clock::timestamp_ms(arg2), 3001);
            let v8 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_total_depth(v7);
            let v9 = 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::quote_cumulative_filled_in(v7);
            let v10 = if (v8 > v9) {
                v8 - v9
            } else {
                0
            };
            assert!(v10 >= arg4, 3008);
            assert!(0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::pool_base_value<T0, T1>(arg1) >= arg5, 3008);
        };
    }

    public fun gate_fullsail_v2<T0, T1>(arg0: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg1: u128, arg2: bool) : u128 {
        assert!(!0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::is_pause<T0, T1>(arg0), 3004);
        assert!(0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::liquidity<T0, T1>(arg0) > 0, 3005);
        let v0 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_sqrt_price<T0, T1>(arg0);
        assert_dir_u128(v0, arg1, arg2);
        v0
    }

    public fun gate_magma<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg1: u128, arg2: bool) : u128 {
        assert!(!0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::is_pause<T0, T1>(arg0), 3004);
        assert!(0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg0) > 0, 3005);
        let v0 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg0);
        assert_dir_u128(v0, arg1, arg2);
        v0
    }

    public fun gate_momentum<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg1: u128, arg2: bool) : u128 {
        assert!(0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg0) > 0, 3005);
        let v0 = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg0);
        assert_dir_u128(v0, arg1, arg2);
        v0
    }

    public fun gate_turbos<T0, T1, T2>(arg0: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg1: u128, arg2: bool) : u128 {
        assert!(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_unlocked<T0, T1, T2>(arg0), 3004);
        assert!(0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg0) > 0, 3005);
        let v0 = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg0);
        assert_dir_u128(v0, arg1, arg2);
        v0
    }

    fun try_bolt_price<T0, T1>(arg0: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg1: &0x2::clock::Clock) : u128 {
        let v0 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::get_price<T0, T1>(arg0);
        let v1 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_response_pair_data(&v0);
        if (0x1::option::is_none<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v1)) {
            return 0
        };
        let v2 = 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::price_data_price<T0, T1>(0x1::option::borrow<0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::PriceData>(&v1));
        if (0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::is_expired<T0, T1>(&v2, arg1)) {
            return 0
        };
        0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::internal_price::get_price<T0, T1>(&v2)
    }

    // decompiled from Move bytecode v7
}

