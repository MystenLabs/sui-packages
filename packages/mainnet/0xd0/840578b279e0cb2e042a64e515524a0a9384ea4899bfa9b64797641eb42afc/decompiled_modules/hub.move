module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::hub {
    fun check(arg0: u64, arg1: &vector<vector<u128>>, arg2: u64, arg3: u64, arg4: u8) {
        let v0 = if (0 < arg0) {
            if (arg0 <= 10) {
                if (0 < arg2) {
                    if (arg2 <= arg3) {
                        if (arg3 <= 1000000000000) {
                            arg4 < 2
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 4);
        assert!(0x1::vector::length<vector<u128>>(arg1) == 4, 4);
        let v1 = 0;
        while (v1 < 4) {
            assert!(0x1::vector::length<u128>(0x1::vector::borrow<vector<u128>>(arg1, v1)) <= 16, 4);
            v1 = v1 + 1;
        };
    }

    fun check15(arg0: u64, arg1: &vector<vector<u128>>, arg2: u64, arg3: u64, arg4: u8) {
        let v0 = if (0 < arg0) {
            if (arg0 <= 10) {
                if (0 < arg2) {
                    if (arg2 <= arg3) {
                        if (arg3 <= 1000000000000) {
                            arg4 < 3
                        } else {
                            false
                        }
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 4);
        assert!(0x1::vector::length<vector<u128>>(arg1) == 5, 4);
        let v1 = 0;
        while (v1 < 5) {
            assert!(0x1::vector::length<u128>(0x1::vector::borrow<vector<u128>>(arg1, v1)) <= 16, 4);
            v1 = v1 + 1;
        };
    }

    fun on(arg0: u64, arg1: u8) : bool {
        arg0 & 1 << arg1 != 0
    }

    fun repay<T0>(arg0: &mut 0x2::balance::Balance<T0>, arg1: u64, arg2: u64) : 0x2::balance::Balance<T0> {
        assert!(0x2::balance::value<T0>(arg0) >= arg1 && 0x2::balance::value<T0>(arg0) - arg1 >= arg2, 3);
        0x2::balance::split<T0>(arg0, arg1)
    }

    fun send<T0>(arg0: 0x2::balance::Balance<T0>, arg1: address) {
        if (0x2::balance::value<T0>(&arg0) == 0) {
            0x2::balance::destroy_zero<T0>(arg0);
        } else {
            0x2::balance::send_funds<T0>(arg0, arg1);
        };
    }

    entry fun shoot12_dlmm<T0, T1, T2, T3, T4>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T0>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T0>, arg4: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg5: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T3, T0>, arg6: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T3, T4>, arg7: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg8: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T3>, arg9: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T1, T3>, arg10: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T3>, arg11: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg12: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg13: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg14: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg15: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg16: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg17: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg18: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg19: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg20: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg21: &0x2::clock::Clock, arg22: u64, arg23: u64, arg24: vector<vector<u128>>, arg25: u64, arg26: u64, arg27: u64, arg28: u8, arg29: address, arg30: &mut 0x2::tx_context::TxContext) {
        check(arg23, &arg24, arg25, arg26, arg28);
        let v0 = (on(arg22, 7) || on(arg22, 8)) && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_is_open(arg15);
        let v1 = if (v0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T0, T3>(arg15, arg21)
        } else {
            0
        };
        let v2 = if (v0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T3, T0>(arg15, arg21)
        } else {
            0
        };
        let v3 = if (on(arg22, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T3>(arg0, 1, 0, arg23, 0x1::option::none<u64>(), arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v4 = if (on(arg22, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T1, T3>(arg1, 2, 0, arg23, 0x1::option::none<u64>(), arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v5 = if (on(arg22, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T0>(arg2, 0, 1, 0x1::vector::borrow<vector<u128>>(&arg24, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v6 = if (on(arg22, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T0>(arg3, 0, 1, 0x1::vector::borrow<vector<u128>>(&arg24, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v7 = if (on(arg22, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T3>(arg4, 3, 0, 0x1::vector::borrow<vector<u128>>(&arg24, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v8 = if (on(arg22, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::dlmm_curve<T3, T0>(arg5, 0, 1, 3, arg20, arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v9 = if (on(arg22, 6)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::turbos_curve<T0, T3, T4>(arg6, 1, 0, 0x1::vector::borrow<vector<u128>>(&arg24, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v10 = if (on(arg22, 7)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T0, T3>(arg7, 1, 0, v2, v1, arg15, arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v11 = if (on(arg22, 8)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T3, T0>(arg8, 0, 1, v1, v2, arg15, arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v12 = if (on(arg22, 9)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T1, T3>(arg9, 2, 0, 10, arg16, arg17, arg18, arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v13 = if (on(arg22, 10)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T0, T3>(arg10, 1, 0, 10, arg16, arg17, arg18, arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v14 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v15 = &mut v14;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v3);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v4);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v5);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v6);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v7);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v8);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v9);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v10);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v11);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v12);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v13);
        let v16 = if (on(arg22, 11)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T2>(arg11, 1, 3, arg23, 0x1::option::none<u64>(), arg21)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 3)
        };
        let v17 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v17, v16);
        let v18 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan_with_twins(&v14, &v17, 4, arg25, arg26, arg27, 7, 8);
        let (v19, v20) = if (arg28 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v18), arg30)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v18), arg30)
        };
        let v21 = 0x2::coin::into_balance<T3>(v19);
        let v22 = 0x2::balance::zero<T2>();
        let v23 = 0x2::balance::zero<T1>();
        let v24 = 0x2::balance::zero<T0>();
        let v25 = 0;
        while (v25 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v18)) {
            let (v26, v27) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v18, &v14, v25);
            if (v26 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T3>(arg0, v27, &mut v24, &mut v21, arg21, arg30);
            } else if (v26 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T1, T3>(arg1, v27, &mut v23, &mut v21, arg21, arg30);
            } else if (v26 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T0>(arg2, v27, &mut v21, &mut v24, arg12, arg21);
            } else if (v26 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T0>(arg3, v27, &mut v21, &mut v24, arg12, arg21);
            } else if (v26 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg4, v27, &mut v22, &mut v21, arg13, arg21);
            } else if (v26 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_dlmm<T3, T0>(arg5, v27, &mut v21, &mut v24, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, 5), v27), arg19, arg20, arg21, arg30);
            } else if (v26 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_turbos<T0, T3, T4>(arg6, v27, &mut v24, &mut v21, arg14, arg21, arg30);
            } else if (v26 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T0, T3>(arg7, v27, &mut v24, &mut v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, 7), v27), arg15, arg21, arg30);
            } else if (v26 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T3, T0>(arg8, v27, &mut v21, &mut v24, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, 8), v27), arg15, arg21, arg30);
            } else if (v26 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T1, T3>(arg9, v27, &mut v23, &mut v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, 9), v27), arg16, arg17, arg18, arg21, arg30);
            } else if (v26 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T0, T3>(arg10, v27, &mut v24, &mut v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, 10), v27), arg16, arg17, arg18, arg21, arg30);
            } else if (v26 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T2>(arg11, v27, &mut v24, &mut v22, arg21, arg30);
            };
            v25 = v25 + 1;
        };
        let v28 = &mut v21;
        if (arg28 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v28, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v18), arg27), arg30), v20);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v28, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v18), arg27), arg30), v20);
        };
        send<T0>(v24, arg29);
        send<T1>(v23, arg29);
        send<T2>(v22, arg29);
        send<T3>(v21, arg29);
    }

    entry fun shoot15<T0, T1, T2, T3, T4>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T0>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T0>, arg4: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg5: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T3, T0>, arg6: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T3, T4>, arg7: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg8: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T3>, arg9: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T1, T3>, arg10: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T3>, arg11: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg12: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg13: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg14: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T3>, arg15: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg16: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg17: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg18: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg19: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg20: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg21: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg22: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg23: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg24: &0x2::clock::Clock, arg25: u64, arg26: u64, arg27: vector<vector<u128>>, arg28: u64, arg29: u64, arg30: u64, arg31: u8, arg32: address, arg33: &mut 0x2::tx_context::TxContext) {
        check15(arg26, &arg27, arg28, arg29, arg31);
        let v0 = (on(arg25, 7) || on(arg25, 8)) && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_is_open(arg18);
        let v1 = if (v0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T0, T3>(arg18, arg24)
        } else {
            0
        };
        let v2 = if (v0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T3, T0>(arg18, arg24)
        } else {
            0
        };
        let v3 = if (on(arg25, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T3>(arg0, 1, 0, arg26, 0x1::option::none<u64>(), arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v4 = if (on(arg25, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T1, T3>(arg1, 2, 0, arg26, 0x1::option::none<u64>(), arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v5 = if (on(arg25, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T0>(arg2, 0, 1, 0x1::vector::borrow<vector<u128>>(&arg27, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v6 = if (on(arg25, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T0>(arg3, 0, 1, 0x1::vector::borrow<vector<u128>>(&arg27, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v7 = if (on(arg25, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T3>(arg4, 3, 0, 0x1::vector::borrow<vector<u128>>(&arg27, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v8 = if (on(arg25, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::dlmm_curve<T3, T0>(arg5, 0, 1, 3, arg23, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v9 = if (on(arg25, 6)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::turbos_curve<T0, T3, T4>(arg6, 1, 0, 0x1::vector::borrow<vector<u128>>(&arg27, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v10 = if (on(arg25, 7)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T0, T3>(arg7, 1, 0, v2, v1, arg18, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v11 = if (on(arg25, 8)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T3, T0>(arg8, 0, 1, v1, v2, arg18, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v12 = if (on(arg25, 9)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T1, T3>(arg9, 2, 0, 10, arg19, arg20, arg21, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v13 = if (on(arg25, 10)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T0, T3>(arg10, 1, 0, 10, arg19, arg20, arg21, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v14 = if (on(arg25, 12)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T2, T3>(arg12, 3, 0, arg26, 0x1::option::none<u64>(), arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v15 = if (on(arg25, 14)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::old_curve<T0, T3>(arg14, 10, arg19, arg20, arg21, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v16 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v17 = &mut v16;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v3);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v4);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v5);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v6);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v7);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v8);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v9);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v10);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v11);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v12);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v13);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v14);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v15);
        let v18 = if (on(arg25, 11)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T2>(arg11, 1, 3, arg26, 0x1::option::none<u64>(), arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 3)
        };
        let v19 = if (on(arg25, 13)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg13, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg27, 4))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v20 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v21 = &mut v20;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v21, v18);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v21, v19);
        let v22 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deal(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::expanded(&v16, &v20, 4, arg28, arg29, arg30, 7, 8, 11, 1), &v20, arg28, arg29, arg30, 3);
        let v23 = 0;
        while (v23 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v22))) {
            let (v24, v25, v26, v27) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&v22, &v16, v23);
            if (v27) {
                v23 = v23 + 1;
                continue
            };
            let v28 = if (v24 < 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16)) {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, v24)
            } else {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v20, v24 - 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16))
            };
            let v29 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v28, v25, v26);
            let (v30, v31) = if (v24 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T0>(arg2, v25, v26, v29)
            } else if (v24 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T0>(arg3, v25, v26, v29)
            } else if (v24 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T3>(arg4, v25, v26, v29)
            } else if (v24 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_turbos<T0, T3, T4>(arg6, v25, v26, v29, arg17, arg24, arg33)
            } else {
                let v32;
                let v33;
                if (v24 == 14) {
                    let (v34, v35) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T0>(arg13, v25, v26, v29);
                    v33 = v35;
                    v32 = v34;
                } else {
                    /* goto 82 */
                };
                (v32, v33)
            };
            let v36 = v23;
            v23 = 0;
            if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::hear(&mut v22, &v16, &v20, v36, v29, v30)) {
                continue
            };
            let v37 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16);
            let v38 = if (v24 < v37) {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v16, v24)
            } else {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v20, v24 - v37)
            };
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::cut(v38, v25, v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::tries(&v22));
            let (v39, v40, v41) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::seek(&v16, &v20, 4, arg28, arg29, arg30, 7, 8, 11, 1);
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::renew(&mut v22, &v20, v39, v40, v41);
        };
        let v42 = *0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v22);
        let (v43, v44) = if (arg31 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg33)
        } else if (arg31 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg33)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg12, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg33)
        };
        let v45 = 0x2::coin::into_balance<T3>(v43);
        let v46 = 0x2::balance::zero<T2>();
        let v47 = 0x2::balance::zero<T1>();
        let v48 = 0x2::balance::zero<T0>();
        let v49 = 0;
        while (v49 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v42)) {
            let (v50, v51) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v42, &v16, v49);
            if (v50 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T3>(arg0, v51, &mut v48, &mut v45, arg24, arg33);
            } else if (v50 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T1, T3>(arg1, v51, &mut v47, &mut v45, arg24, arg33);
            } else if (v50 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T0>(arg2, v51, &mut v45, &mut v48, arg15, arg24);
            } else if (v50 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T0>(arg3, v51, &mut v45, &mut v48, arg15, arg24);
            } else if (v50 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg4, v51, &mut v46, &mut v45, arg16, arg24);
            } else if (v50 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_dlmm<T3, T0>(arg5, v51, &mut v45, &mut v48, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 5), v51), arg22, arg23, arg24, arg33);
            } else if (v50 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_turbos<T0, T3, T4>(arg6, v51, &mut v48, &mut v45, arg17, arg24, arg33);
            } else if (v50 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T0, T3>(arg7, v51, &mut v48, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 7), v51), arg18, arg24, arg33);
            } else if (v50 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T3, T0>(arg8, v51, &mut v45, &mut v48, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 8), v51), arg18, arg24, arg33);
            } else if (v50 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T1, T3>(arg9, v51, &mut v47, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 9), v51), arg19, arg20, arg21, arg24, arg33);
            } else if (v50 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T0, T3>(arg10, v51, &mut v48, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 10), v51), arg19, arg20, arg21, arg24, arg33);
            } else if (v50 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T2, T3>(arg12, v51, &mut v46, &mut v45, arg24, arg33);
            } else if (v50 == 12) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_old<T0, T3>(arg14, v51, &mut v48, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 12), v51), arg19, arg20, arg21, arg24, arg33);
            } else if (v50 == 13) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T2>(arg11, v51, &mut v48, &mut v46, arg24, arg33);
            } else if (v50 == 14) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg13, v51, &mut v46, &mut v48, arg15, arg24);
            };
            v49 = v49 + 1;
        };
        let v52 = &mut v45;
        if (arg31 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v52, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg30), arg33), v44);
        } else if (arg31 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v52, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg30), arg33), v44);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg12, 0x2::coin::from_balance<T3>(repay<T3>(v52, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg30), arg33), v44);
        };
        send<T0>(v48, arg32);
        send<T1>(v47, arg32);
        send<T2>(v46, arg32);
        send<T3>(v45, arg32);
    }

    entry fun shoot15_flowx<T0, T1, T2, T3, T4>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T0>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T0>, arg4: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg5: &mut 0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::pool::Pool<T3, T0>, arg6: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T3, T4>, arg7: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T0>, arg8: &mut 0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::pool::LiquidityPool<T3>, arg9: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T1, T3>, arg10: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook_v2::Pool<T0, T3>, arg11: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T2>, arg12: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg13: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg14: &mut 0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::orderbook::Pool<T0, T3>, arg15: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg16: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg17: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg18: &0xc8724de692400a2a08585f6f7c8617acfb783abe2c66ae6a4680a21b36a504c5::price_oracle::Oracle, arg19: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::versioned::Versioned, arg20: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::config::GlobalConfig, arg21: &0xbf7915f9fb7f3ccd2df1058c53e6869bdaef64b569ba0c89cfc1fbf43a7f87df::market_maker::MarketMaker, arg22: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::config::GlobalConfig, arg23: &0x5664f9d3fd82c84023870cfbda8ea84e14c8dd56ce557ad2116e0668581a682b::versioned::Versioned, arg24: &0x2::clock::Clock, arg25: u64, arg26: u64, arg27: vector<vector<u128>>, arg28: u64, arg29: u64, arg30: u64, arg31: u8, arg32: address, arg33: &mut 0xc3bcd467604d19ab2e2e87079e0f7dadba5a71f7c84f2b749b671e3e147dc2e::swap_router::Store, arg34: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::treasury::Treasury, arg35: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::trade_id_tracker::TradeIdTracker, arg36: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::partner_manager::PartnerRegistry, arg37: &0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::versioned::Versioned, arg38: &mut 0x2::tx_context::TxContext) {
        check15(arg26, &arg27, arg28, arg29, arg31);
        let v0 = (on(arg25, 7) || on(arg25, 8)) && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_is_open(arg18);
        let v1 = if (v0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T0, T3>(arg18, arg24)
        } else {
            0
        };
        let v2 = if (v0) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_price<T3, T0>(arg18, arg24)
        } else {
            0
        };
        let v3 = if (on(arg25, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T0, T3>(arg0, 1, 0, arg26, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v4 = if (on(arg25, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T1, T3>(arg1, 2, 0, arg26, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v5 = if (on(arg25, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T0>(arg2, 0, 1, 0x1::vector::borrow<vector<u128>>(&arg27, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v6 = if (on(arg25, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T0>(arg3, 0, 1, 0x1::vector::borrow<vector<u128>>(&arg27, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v7 = if (on(arg25, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T3>(arg4, 3, 0, 0x1::vector::borrow<vector<u128>>(&arg27, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v8 = if (on(arg25, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::dlmm_curve<T3, T0>(arg5, 0, 1, 3, arg23, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v9 = if (on(arg25, 6)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::turbos_curve<T0, T3, T4>(arg6, 1, 0, 0x1::vector::borrow<vector<u128>>(&arg27, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v10 = if (on(arg25, 7)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T0, T3>(arg7, 1, 0, v2, v1, arg18, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v11 = if (on(arg25, 8)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bolt_curve<T3, T0>(arg8, 0, 1, v1, v2, arg18, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 1)
        };
        let v12 = if (on(arg25, 9)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T1, T3>(arg9, 2, 0, 10, arg19, arg20, arg21, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v13 = if (on(arg25, 10)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::tide_curve<T0, T3>(arg10, 1, 0, 10, arg19, arg20, arg21, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v14 = if (on(arg25, 12)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T2, T3>(arg12, 3, 0, arg26, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v15 = if (on(arg25, 14)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::old_curve<T0, T3>(arg14, 10, arg19, arg20, arg21, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v16 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v17 = &mut v16;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v3);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v4);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v5);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v6);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v7);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v8);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v9);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v10);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v11);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v12);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v13);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v14);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v17, v15);
        let v18 = if (on(arg25, 11)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T0, T2>(arg11, 1, 3, arg26, arg24)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 3)
        };
        let v19 = if (on(arg25, 13)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg13, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg27, 4))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v20 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v21 = &mut v20;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v21, v18);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v21, v19);
        let v22 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deal(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::expanded(&v16, &v20, 4, arg28, arg29, arg30, 7, 8, 11, 1), &v20, arg28, arg29, arg30, 3);
        let v23 = 0;
        while (v23 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v22))) {
            let (v24, v25, v26, v27) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&v22, &v16, v23);
            if (v27) {
                v23 = v23 + 1;
                continue
            };
            let v28 = if (v24 < 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16)) {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, v24)
            } else {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v20, v24 - 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16))
            };
            let v29 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v28, v25, v26);
            let (v30, v31) = if (v24 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T0>(arg2, v25, v26, v29)
            } else if (v24 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T0>(arg3, v25, v26, v29)
            } else if (v24 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T3>(arg4, v25, v26, v29)
            } else if (v24 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_turbos<T0, T3, T4>(arg6, v25, v26, v29, arg17, arg24, arg38)
            } else {
                let v32;
                let v33;
                if (v24 == 14) {
                    let (v34, v35) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T0>(arg13, v25, v26, v29);
                    v33 = v35;
                    v32 = v34;
                } else {
                    /* goto 82 */
                };
                (v32, v33)
            };
            let v36 = v23;
            v23 = 0;
            if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::hear(&mut v22, &v16, &v20, v36, v29, v30)) {
                continue
            };
            let v37 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16);
            let v38 = if (v24 < v37) {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v16, v24)
            } else {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v20, v24 - v37)
            };
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::cut(v38, v25, v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::tries(&v22));
            let (v39, v40, v41) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::seek(&v16, &v20, 4, arg28, arg29, arg30, 7, 8, 11, 1);
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::renew(&mut v22, &v20, v39, v40, v41);
        };
        let v42 = *0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v22);
        let (v43, v44) = if (arg31 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg38)
        } else if (arg31 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg38)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg12, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg38)
        };
        let v45 = 0x2::coin::into_balance<T3>(v43);
        let v46 = 0x2::balance::zero<T2>();
        let v47 = 0x2::balance::zero<T1>();
        let v48 = 0x2::balance::zero<T0>();
        let v49 = 0;
        while (v49 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v42)) {
            let (v50, v51) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v42, &v16, v49);
            if (v50 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T0, T3>(arg0, v51, &mut v48, &mut v45, arg33, arg34, arg35, arg36, arg37, arg24, arg38);
            } else if (v50 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T1, T3>(arg1, v51, &mut v47, &mut v45, arg33, arg34, arg35, arg36, arg37, arg24, arg38);
            } else if (v50 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T0>(arg2, v51, &mut v45, &mut v48, arg15, arg24);
            } else if (v50 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T0>(arg3, v51, &mut v45, &mut v48, arg15, arg24);
            } else if (v50 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg4, v51, &mut v46, &mut v45, arg16, arg24);
            } else if (v50 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_dlmm<T3, T0>(arg5, v51, &mut v45, &mut v48, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 5), v51), arg22, arg23, arg24, arg38);
            } else if (v50 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_turbos<T0, T3, T4>(arg6, v51, &mut v48, &mut v45, arg17, arg24, arg38);
            } else if (v50 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T0, T3>(arg7, v51, &mut v48, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 7), v51), arg18, arg24, arg38);
            } else if (v50 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bolt<T3, T0>(arg8, v51, &mut v45, &mut v48, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 8), v51), arg18, arg24, arg38);
            } else if (v50 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T1, T3>(arg9, v51, &mut v47, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 9), v51), arg19, arg20, arg21, arg24, arg38);
            } else if (v50 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_tide<T0, T3>(arg10, v51, &mut v48, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 10), v51), arg19, arg20, arg21, arg24, arg38);
            } else if (v50 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T2, T3>(arg12, v51, &mut v46, &mut v45, arg33, arg34, arg35, arg36, arg37, arg24, arg38);
            } else if (v50 == 12) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_old<T0, T3>(arg14, v51, &mut v48, &mut v45, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::reach(0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v16, 12), v51), arg19, arg20, arg21, arg24, arg38);
            } else if (v50 == 13) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T0, T2>(arg11, v51, &mut v48, &mut v46, arg33, arg34, arg35, arg36, arg37, arg24, arg38);
            } else if (v50 == 14) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg13, v51, &mut v46, &mut v48, arg15, arg24);
            };
            v49 = v49 + 1;
        };
        let v52 = &mut v45;
        if (arg31 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v52, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg30), arg38), v44);
        } else if (arg31 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v52, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg30), arg38), v44);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg12, 0x2::coin::from_balance<T3>(repay<T3>(v52, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v42), arg30), arg38), v44);
        };
        send<T0>(v48, arg32);
        send<T1>(v47, arg32);
        send<T2>(v46, arg32);
        send<T3>(v45, arg32);
    }

    // decompiled from Move bytecode v7
}

