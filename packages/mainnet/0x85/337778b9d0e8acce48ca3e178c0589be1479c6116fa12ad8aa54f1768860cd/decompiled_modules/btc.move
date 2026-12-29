module 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::btc {
    fun check(arg0: u64, arg1: &vector<vector<u128>>, arg2: u64, arg3: u64, arg4: u64, arg5: u8, arg6: u8) {
        let v0 = if (0 < arg0) {
            if (arg0 <= 10) {
                if (0 < arg3) {
                    if (arg3 <= arg4) {
                        if (arg4 <= 1000000000000) {
                            arg5 < arg6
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
        assert!(0x1::vector::length<vector<u128>>(arg1) == arg2, 4);
        let v1 = 0;
        while (v1 < arg2) {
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

    entry fun shoot12<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T1>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg7: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg8: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T0>, arg9: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T1>, arg12: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg13: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg14: &0x2::clock::Clock, arg15: u64, arg16: u64, arg17: vector<vector<u128>>, arg18: u64, arg19: u64, arg20: u64, arg21: u8, arg22: address, arg23: &mut 0x2::tx_context::TxContext) {
        check(arg16, &arg17, 9, arg18, arg19, arg21, 3);
        let v0 = if (on(arg15, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T3>(arg0, 1, 0, arg16, 0x1::option::none<u64>(), arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v1 = if (on(arg15, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T1, T3>(arg1, 2, 0, arg16, 0x1::option::none<u64>(), arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v2 = if (on(arg15, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T2, T3>(arg2, 3, 0, arg16, 0x1::option::none<u64>(), arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v3 = if (on(arg15, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T1>(arg3, 0, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 2)
        };
        let v4 = if (on(arg15, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T2>(arg4, 0, 3, 0x1::vector::borrow<vector<u128>>(&arg17, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 3)
        };
        let v5 = if (on(arg15, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T3>(arg5, 1, 0, 0x1::vector::borrow<vector<u128>>(&arg17, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v6 = if (on(arg15, 6)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T3>(arg6, 3, 0, 0x1::vector::borrow<vector<u128>>(&arg17, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v7 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v8 = &mut v7;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v0);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v1);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v2);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v3);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v4);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v5);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v6);
        let v9 = if (on(arg15, 7)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T1>(arg7, 1, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 4))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 2)
        };
        let v10 = if (on(arg15, 8)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T0>(arg8, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg17, 5))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v11 = if (on(arg15, 9)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T1, T2>(arg9, 2, 3, 0x1::vector::borrow<vector<u128>>(&arg17, 6))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 3)
        };
        let v12 = if (on(arg15, 10)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg10, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg17, 7))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v13 = if (on(arg15, 11)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T1>(arg11, 3, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 8))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 2)
        };
        let v14 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v15 = &mut v14;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v9);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v10);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v11);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v12);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v13);
        let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20);
        let v17 = 0;
        loop {
            let v18 = &v16;
            let v19 = 0;
            while (v19 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v18)) {
                let (v20, v21) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(v18, &v7, v19);
                if (v20 == 3 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T3, T1>(arg3, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 3), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 4 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T3, T2>(arg4, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 4), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 5 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T0, T3>(arg5, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 5), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 6 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T2, T3>(arg6, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 6), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 7 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T0, T1>(arg7, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 0), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 8 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T2, T0>(arg8, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 1), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 9 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T1, T2>(arg9, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 2), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 10 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T2, T0>(arg10, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 3), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 11 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T2, T1>(arg11, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 4), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17)) {
                    break
                };
                v19 = v19 + 1;
            };
            if (v19 == 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v18)) {
                break
            };
            v17 = v17 + 1;
            v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20);
        };
        let (v22, v23) = if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg23)
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg23)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg2, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg23)
        };
        let v24 = 0x2::coin::into_balance<T3>(v22);
        let v25 = 0x2::balance::zero<T2>();
        let v26 = 0x2::balance::zero<T1>();
        let v27 = 0x2::balance::zero<T0>();
        let v28 = 0;
        while (v28 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v16)) {
            let (v29, v30) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v16, &v7, v28);
            if (v29 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T3>(arg0, v30, &mut v27, &mut v24, arg14, arg23);
            } else if (v29 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T1, T3>(arg1, v30, &mut v26, &mut v24, arg14, arg23);
            } else if (v29 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T2, T3>(arg2, v30, &mut v25, &mut v24, arg14, arg23);
            } else if (v29 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg3, v30, &mut v24, &mut v26, arg12, arg14);
            } else if (v29 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg4, v30, &mut v24, &mut v25, arg12, arg14);
            } else if (v29 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T3>(arg5, v30, &mut v27, &mut v24, arg13, arg14);
            } else if (v29 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg6, v30, &mut v25, &mut v24, arg13, arg14);
            } else if (v29 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg7, v30, &mut v27, &mut v26, arg13, arg14);
            } else if (v29 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T0>(arg8, v30, &mut v25, &mut v27, arg13, arg14);
            } else if (v29 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T1, T2>(arg9, v30, &mut v26, &mut v25, arg13, arg14);
            } else if (v29 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg10, v30, &mut v25, &mut v27, arg12, arg14);
            } else if (v29 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T1>(arg11, v30, &mut v25, &mut v26, arg12, arg14);
            };
            v28 = v28 + 1;
        };
        let v31 = &mut v24;
        if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20), arg23), v23);
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20), arg23), v23);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg2, 0x2::coin::from_balance<T3>(repay<T3>(v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20), arg23), v23);
        };
        send<T0>(v27, arg22);
        send<T1>(v26, arg22);
        send<T2>(v25, arg22);
        send<T3>(v24, arg22);
    }

    entry fun shoot12_deep<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T1>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg7: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg8: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T0>, arg9: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T1>, arg12: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg13: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg14: &0x2::clock::Clock, arg15: u64, arg16: u64, arg17: vector<vector<u128>>, arg18: u64, arg19: u64, arg20: u64, arg21: u8, arg22: address, arg23: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg24: u64, arg25: u64, arg26: &mut 0x2::tx_context::TxContext) {
        check(arg16, &arg17, 9, arg18, arg19, arg21, 3);
        assert!(arg24 <= 10000000, 4);
        let v0 = if (on(arg15, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T3>(arg0, 1, 0, arg16, 0x1::option::some<u64>(arg24), arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v1 = if (on(arg15, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T1, T3>(arg1, 2, 0, arg16, 0x1::option::some<u64>(arg24), arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v2 = if (on(arg15, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T2, T3>(arg2, 3, 0, arg16, 0x1::option::some<u64>(arg24), arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v3 = if (on(arg15, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T1>(arg3, 0, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 2)
        };
        let v4 = if (on(arg15, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T2>(arg4, 0, 3, 0x1::vector::borrow<vector<u128>>(&arg17, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 3)
        };
        let v5 = if (on(arg15, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T3>(arg5, 1, 0, 0x1::vector::borrow<vector<u128>>(&arg17, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v6 = if (on(arg15, 6)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T3>(arg6, 3, 0, 0x1::vector::borrow<vector<u128>>(&arg17, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v7 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v8 = &mut v7;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v0);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v1);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v2);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v3);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v4);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v5);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v6);
        let v9 = if (on(arg15, 7)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T1>(arg7, 1, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 4))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 2)
        };
        let v10 = if (on(arg15, 8)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T0>(arg8, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg17, 5))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v11 = if (on(arg15, 9)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T1, T2>(arg9, 2, 3, 0x1::vector::borrow<vector<u128>>(&arg17, 6))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 3)
        };
        let v12 = if (on(arg15, 10)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg10, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg17, 7))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v13 = if (on(arg15, 11)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T1>(arg11, 3, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 8))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 2)
        };
        let v14 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v15 = &mut v14;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v9);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v10);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v11);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v12);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v13);
        let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20);
        let v17 = 0;
        loop {
            let v18 = &v16;
            let v19 = 0;
            while (v19 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v18)) {
                let (v20, v21) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(v18, &v7, v19);
                if (v20 == 3 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T3, T1>(arg3, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 3), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 4 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T3, T2>(arg4, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 4), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 5 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T0, T3>(arg5, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 5), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 6 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T2, T3>(arg6, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 6), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 7 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T0, T1>(arg7, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 0), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 8 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T2, T0>(arg8, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 1), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 9 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T1, T2>(arg9, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 2), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 10 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T2, T0>(arg10, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 3), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 11 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T2, T1>(arg11, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 4), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17)) {
                    break
                };
                v19 = v19 + 1;
            };
            if (v19 == 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v18)) {
                break
            };
            v17 = v17 + 1;
            v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20);
        };
        let (v22, v23) = if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg26)
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg26)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg2, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg26)
        };
        let v24 = 0;
        let v25 = 0x2::coin::into_balance<T3>(v22);
        let v26 = 0x2::balance::zero<T2>();
        let v27 = 0x2::balance::zero<T1>();
        let v28 = 0x2::balance::zero<T0>();
        let v29 = 0;
        while (v29 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v16)) {
            let (v30, v31) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v16, &v7, v29);
            if (v30 == 0) {
                v24 = v24 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T0, T3>(arg0, v31, &mut v28, &mut v25, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v16), arg23, arg14, arg26);
            } else if (v30 == 1) {
                v24 = v24 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T1, T3>(arg1, v31, &mut v27, &mut v25, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v16), arg23, arg14, arg26);
            } else if (v30 == 2) {
                v24 = v24 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T2, T3>(arg2, v31, &mut v26, &mut v25, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v16), arg23, arg14, arg26);
            } else if (v30 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg3, v31, &mut v25, &mut v27, arg12, arg14);
            } else if (v30 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg4, v31, &mut v25, &mut v26, arg12, arg14);
            } else if (v30 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T3>(arg5, v31, &mut v28, &mut v25, arg13, arg14);
            } else if (v30 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg6, v31, &mut v26, &mut v25, arg13, arg14);
            } else if (v30 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg7, v31, &mut v28, &mut v27, arg13, arg14);
            } else if (v30 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T0>(arg8, v31, &mut v26, &mut v28, arg13, arg14);
            } else if (v30 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T1, T2>(arg9, v31, &mut v27, &mut v26, arg13, arg14);
            } else if (v30 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg10, v31, &mut v26, &mut v28, arg12, arg14);
            } else if (v30 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T1>(arg11, v31, &mut v26, &mut v27, arg12, arg14);
            };
            v29 = v29 + 1;
        };
        if (v24 > arg25) {
            abort 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::told(5, v24)
        };
        let v32 = &mut v25;
        if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v32, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v16)), arg26), v23);
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v32, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v16)), arg26), v23);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg2, 0x2::coin::from_balance<T3>(repay<T3>(v32, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v16)), arg26), v23);
        };
        send<T0>(v28, arg22);
        send<T1>(v27, arg22);
        send<T2>(v26, arg22);
        send<T3>(v25, arg22);
    }

    entry fun shoot12_flowx<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T2, T3>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T1>, arg4: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg5: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T3>, arg6: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T3>, arg7: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg8: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T2, T0>, arg9: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T2>, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T1>, arg12: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg13: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg14: &0x2::clock::Clock, arg15: u64, arg16: u64, arg17: vector<vector<u128>>, arg18: u64, arg19: u64, arg20: u64, arg21: u8, arg22: address, arg23: &mut 0xc3bcd467604d19ab2e2e87079e0f7dadba5a71f7c84f2b749b671e3e147dc2e::swap_router::Store, arg24: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::treasury::Treasury, arg25: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::trade_id_tracker::TradeIdTracker, arg26: &mut 0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::partner_manager::PartnerRegistry, arg27: &0xc263060d3cbb4155057f0010f92f63ca56d5121c298d01f7a33607342ec299b0::versioned::Versioned, arg28: &mut 0x2::tx_context::TxContext) {
        check(arg16, &arg17, 9, arg18, arg19, arg21, 3);
        let v0 = if (on(arg15, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T0, T3>(arg0, 1, 0, arg16, arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v1 = if (on(arg15, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T1, T3>(arg1, 2, 0, arg16, arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v2 = if (on(arg15, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::sponsored_curve<T2, T3>(arg2, 3, 0, arg16, arg14)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v3 = if (on(arg15, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T1>(arg3, 0, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 2)
        };
        let v4 = if (on(arg15, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T2>(arg4, 0, 3, 0x1::vector::borrow<vector<u128>>(&arg17, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 3)
        };
        let v5 = if (on(arg15, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T3>(arg5, 1, 0, 0x1::vector::borrow<vector<u128>>(&arg17, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v6 = if (on(arg15, 6)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T3>(arg6, 3, 0, 0x1::vector::borrow<vector<u128>>(&arg17, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 0)
        };
        let v7 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v8 = &mut v7;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v0);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v1);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v2);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v3);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v4);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v5);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v8, v6);
        let v9 = if (on(arg15, 7)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T1>(arg7, 1, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 4))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 2)
        };
        let v10 = if (on(arg15, 8)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T2, T0>(arg8, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg17, 5))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v11 = if (on(arg15, 9)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T1, T2>(arg9, 2, 3, 0x1::vector::borrow<vector<u128>>(&arg17, 6))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 3)
        };
        let v12 = if (on(arg15, 10)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg10, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg17, 7))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v13 = if (on(arg15, 11)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T1>(arg11, 3, 2, 0x1::vector::borrow<vector<u128>>(&arg17, 8))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 2)
        };
        let v14 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v15 = &mut v14;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v9);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v10);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v11);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v12);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v15, v13);
        let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20);
        let v17 = 0;
        loop {
            let v18 = &v16;
            let v19 = 0;
            while (v19 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v18)) {
                let (v20, v21) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(v18, &v7, v19);
                if (v20 == 3 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T3, T1>(arg3, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 3), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 4 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T3, T2>(arg4, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 4), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 5 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T0, T3>(arg5, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 5), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 6 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T2, T3>(arg6, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, 6), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 7 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T0, T1>(arg7, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 0), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 8 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T2, T0>(arg8, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 1), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 9 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_bluefin<T1, T2>(arg9, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 2), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 10 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T2, T0>(arg10, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 3), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17) || v20 == 11 && 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::check_cetus<T2, T1>(arg11, 0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, 4), v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::input(v18, &v14, v19), v17)) {
                    break
                };
                v19 = v19 + 1;
            };
            if (v19 == 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(v18)) {
                break
            };
            v17 = v17 + 1;
            v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20);
        };
        let (v22, v23) = if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg28)
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg28)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg2, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg28)
        };
        let v24 = 0x2::coin::into_balance<T3>(v22);
        let v25 = 0x2::balance::zero<T2>();
        let v26 = 0x2::balance::zero<T1>();
        let v27 = 0x2::balance::zero<T0>();
        let v28 = 0;
        while (v28 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v16)) {
            let (v29, v30) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v16, &v7, v28);
            if (v29 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T0, T3>(arg0, v30, &mut v27, &mut v24, arg23, arg24, arg25, arg26, arg27, arg14, arg28);
            } else if (v29 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T1, T3>(arg1, v30, &mut v26, &mut v24, arg23, arg24, arg25, arg26, arg27, arg14, arg28);
            } else if (v29 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T2, T3>(arg2, v30, &mut v25, &mut v24, arg23, arg24, arg25, arg26, arg27, arg14, arg28);
            } else if (v29 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg3, v30, &mut v24, &mut v26, arg12, arg14);
            } else if (v29 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg4, v30, &mut v24, &mut v25, arg12, arg14);
            } else if (v29 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T3>(arg5, v30, &mut v27, &mut v24, arg13, arg14);
            } else if (v29 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg6, v30, &mut v25, &mut v24, arg13, arg14);
            } else if (v29 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg7, v30, &mut v27, &mut v26, arg13, arg14);
            } else if (v29 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T0>(arg8, v30, &mut v25, &mut v27, arg13, arg14);
            } else if (v29 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T1, T2>(arg9, v30, &mut v26, &mut v25, arg13, arg14);
            } else if (v29 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg10, v30, &mut v25, &mut v27, arg12, arg14);
            } else if (v29 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T1>(arg11, v30, &mut v25, &mut v26, arg12, arg14);
            };
            v28 = v28 + 1;
        };
        let v31 = &mut v24;
        if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20), arg28), v23);
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20), arg28), v23);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg2, 0x2::coin::from_balance<T3>(repay<T3>(v31, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v16), arg20), arg28), v23);
        };
        send<T0>(v27, arg22);
        send<T1>(v26, arg22);
        send<T2>(v25, arg22);
        send<T3>(v24, arg22);
    }

    entry fun shoot6<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg4: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg8: &0x2::clock::Clock, arg9: u64, arg10: u64, arg11: vector<vector<u128>>, arg12: u64, arg13: u64, arg14: u64, arg15: u8, arg16: address, arg17: &mut 0x2::tx_context::TxContext) {
        check(arg10, &arg11, 4, arg12, arg13, arg15, 2);
        let v0 = if (on(arg9, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T3>(arg0, 1, 0, arg10, 0x1::option::none<u64>(), arg8)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v1 = if (on(arg9, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T1, T3>(arg1, 2, 0, arg10, 0x1::option::none<u64>(), arg8)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v2 = if (on(arg9, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T1>(arg2, 0, 2, 0x1::vector::borrow<vector<u128>>(&arg11, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 2)
        };
        let v3 = if (on(arg9, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T2>(arg3, 0, 3, 0x1::vector::borrow<vector<u128>>(&arg11, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 3)
        };
        let v4 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v5 = &mut v4;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v0);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v1);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v2);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v3);
        let v6 = if (on(arg9, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T1>(arg4, 1, 2, 0x1::vector::borrow<vector<u128>>(&arg11, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 2)
        };
        let v7 = if (on(arg9, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg5, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg11, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v8 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v9 = &mut v8;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v9, v6);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v9, v7);
        let v10 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v4, &v8, 4, arg12, arg13, arg14);
        let (v11, v12) = if (arg15 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg17)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg17)
        };
        let v13 = 0x2::coin::into_balance<T3>(v11);
        let v14 = 0x2::balance::zero<T2>();
        let v15 = 0x2::balance::zero<T1>();
        let v16 = 0x2::balance::zero<T0>();
        let v17 = 0;
        while (v17 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v10)) {
            let (v18, v19) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v10, &v4, v17);
            if (v18 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T3>(arg0, v19, &mut v16, &mut v13, arg8, arg17);
            } else if (v18 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T1, T3>(arg1, v19, &mut v15, &mut v13, arg8, arg17);
            } else if (v18 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg2, v19, &mut v13, &mut v15, arg6, arg8);
            } else if (v18 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg3, v19, &mut v13, &mut v14, arg6, arg8);
            } else if (v18 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg4, v19, &mut v16, &mut v15, arg7, arg8);
            } else if (v18 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg5, v19, &mut v14, &mut v16, arg6, arg8);
            };
            v17 = v17 + 1;
        };
        let v20 = &mut v13;
        if (arg15 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v20, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg14), arg17), v12);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v20, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg14), arg17), v12);
        };
        send<T0>(v16, arg16);
        send<T1>(v15, arg16);
        send<T2>(v14, arg16);
        send<T3>(v13, arg16);
    }

    entry fun shoot6_deep<T0, T1, T2, T3>(arg0: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T3>, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T1, T3>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T1>, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T3, T2>, arg4: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg5: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T2, T0>, arg6: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg7: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg8: &0x2::clock::Clock, arg9: u64, arg10: u64, arg11: vector<vector<u128>>, arg12: u64, arg13: u64, arg14: u64, arg15: u8, arg16: address, arg17: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg18: u64, arg19: u64, arg20: &mut 0x2::tx_context::TxContext) {
        check(arg10, &arg11, 4, arg12, arg13, arg15, 2);
        assert!(arg18 <= 10000000, 4);
        let v0 = if (on(arg9, 0)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T0, T3>(arg0, 1, 0, arg10, 0x1::option::some<u64>(arg18), arg8)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 0)
        };
        let v1 = if (on(arg9, 1)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::book_curve<T1, T3>(arg1, 2, 0, arg10, 0x1::option::some<u64>(arg18), arg8)
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(2, 0)
        };
        let v2 = if (on(arg9, 2)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T1>(arg2, 0, 2, 0x1::vector::borrow<vector<u128>>(&arg11, 0))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 2)
        };
        let v3 = if (on(arg9, 3)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T3, T2>(arg3, 0, 3, 0x1::vector::borrow<vector<u128>>(&arg11, 1))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(0, 3)
        };
        let v4 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v5 = &mut v4;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v0);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v1);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v2);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v5, v3);
        let v6 = if (on(arg9, 4)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::bluefin_curve<T0, T1>(arg4, 1, 2, 0x1::vector::borrow<vector<u128>>(&arg11, 2))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(1, 2)
        };
        let v7 = if (on(arg9, 5)) {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::cetus_curve<T2, T0>(arg5, 3, 1, 0x1::vector::borrow<vector<u128>>(&arg11, 3))
        } else {
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::none(3, 1)
        };
        let v8 = 0x1::vector::empty<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>();
        let v9 = &mut v8;
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v9, v6);
        0x1::vector::push_back<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(v9, v7);
        let v10 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v4, &v8, 4, arg12, arg13, arg14);
        let (v11, v12) = if (arg15 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg20)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg20)
        };
        let v13 = 0;
        let v14 = 0x2::coin::into_balance<T3>(v11);
        let v15 = 0x2::balance::zero<T2>();
        let v16 = 0x2::balance::zero<T1>();
        let v17 = 0x2::balance::zero<T0>();
        let v18 = 0;
        while (v18 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v10)) {
            let (v19, v20) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v10, &v4, v18);
            if (v19 == 0) {
                v13 = v13 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T0, T3>(arg0, v20, &mut v17, &mut v14, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v10), arg17, arg8, arg20);
            } else if (v19 == 1) {
                v13 = v13 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T1, T3>(arg1, v20, &mut v16, &mut v14, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v10), arg17, arg8, arg20);
            } else if (v19 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg2, v20, &mut v14, &mut v16, arg6, arg8);
            } else if (v19 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg3, v20, &mut v14, &mut v15, arg6, arg8);
            } else if (v19 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg4, v20, &mut v17, &mut v16, arg7, arg8);
            } else if (v19 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg5, v20, &mut v15, &mut v17, arg6, arg8);
            };
            v18 = v18 + 1;
        };
        if (v13 > arg19) {
            abort 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::told(5, v13)
        };
        let v21 = &mut v14;
        if (arg15 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg14 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v10)), arg20), v12);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v21, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v10), arg14 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v10)), arg20), v12);
        };
        send<T0>(v17, arg16);
        send<T1>(v16, arg16);
        send<T2>(v15, arg16);
        send<T3>(v14, arg16);
    }

    // decompiled from Move bytecode v7
}

