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
        let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deal(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20), &v14, arg18, arg19, arg20, 3);
        let v17 = 0;
        while (v17 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v16))) {
            let (v18, v19, v20, v21) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&v16, &v7, v17);
            if (v21) {
                v17 = v17 + 1;
                continue
            };
            let v22 = if (v18 < 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7)) {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7, v18)
            } else {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, v18 - 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7))
            };
            let v23 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v22, v19, v20);
            let (v24, v25) = if (v18 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T1>(arg3, v19, v20, v23)
            } else if (v18 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T2>(arg4, v19, v20, v23)
            } else if (v18 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T3>(arg5, v19, v20, v23)
            } else if (v18 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T3>(arg6, v19, v20, v23)
            } else if (v18 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T1>(arg7, v19, v20, v23)
            } else if (v18 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T0>(arg8, v19, v20, v23)
            } else if (v18 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T1, T2>(arg9, v19, v20, v23)
            } else if (v18 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T0>(arg10, v19, v20, v23)
            } else {
                let v26;
                let v27;
                if (v18 == 11) {
                    let (v28, v29) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T1>(arg11, v19, v20, v23);
                    v27 = v29;
                    v26 = v28;
                } else {
                    /* goto 73 */
                };
                (v26, v27)
            };
            let v30 = v17;
            v17 = 0;
            if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::hear(&mut v16, &v7, &v14, v30, v23, v24)) {
                continue
            };
            let v31 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7);
            let v32 = if (v18 < v31) {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, v18)
            } else {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, v18 - v31)
            };
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::cut(v32, v19, v25, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::tries(&v16));
            let (v33, v34, v35) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::seek(&v7, &v14, 4, arg18, arg19, arg20, 255, 255, 255, 255);
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::renew(&mut v16, &v14, v33, v34, v35);
        };
        let v36 = *0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v16);
        let (v37, v38) = if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg23)
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg23)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg2, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg23)
        };
        let v39 = 0x2::coin::into_balance<T3>(v37);
        let v40 = 0x2::balance::zero<T2>();
        let v41 = 0x2::balance::zero<T1>();
        let v42 = 0x2::balance::zero<T0>();
        let v43 = 0;
        while (v43 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v36)) {
            let (v44, v45) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v36, &v7, v43);
            if (v44 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T0, T3>(arg0, v45, &mut v42, &mut v39, arg14, arg23);
            } else if (v44 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T1, T3>(arg1, v45, &mut v41, &mut v39, arg14, arg23);
            } else if (v44 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book<T2, T3>(arg2, v45, &mut v40, &mut v39, arg14, arg23);
            } else if (v44 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg3, v45, &mut v39, &mut v41, arg12, arg14);
            } else if (v44 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg4, v45, &mut v39, &mut v40, arg12, arg14);
            } else if (v44 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T3>(arg5, v45, &mut v42, &mut v39, arg13, arg14);
            } else if (v44 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg6, v45, &mut v40, &mut v39, arg13, arg14);
            } else if (v44 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg7, v45, &mut v42, &mut v41, arg13, arg14);
            } else if (v44 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T0>(arg8, v45, &mut v40, &mut v42, arg13, arg14);
            } else if (v44 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T1, T2>(arg9, v45, &mut v41, &mut v40, arg13, arg14);
            } else if (v44 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg10, v45, &mut v40, &mut v42, arg12, arg14);
            } else if (v44 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T1>(arg11, v45, &mut v40, &mut v41, arg12, arg14);
            };
            v43 = v43 + 1;
        };
        let v46 = &mut v39;
        if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v46, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20), arg23), v38);
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v46, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20), arg23), v38);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg2, 0x2::coin::from_balance<T3>(repay<T3>(v46, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20), arg23), v38);
        };
        send<T0>(v42, arg22);
        send<T1>(v41, arg22);
        send<T2>(v40, arg22);
        send<T3>(v39, arg22);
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
        let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deal(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20), &v14, arg18, arg19, arg20, 3);
        let v17 = 0;
        while (v17 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v16))) {
            let (v18, v19, v20, v21) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&v16, &v7, v17);
            if (v21) {
                v17 = v17 + 1;
                continue
            };
            let v22 = if (v18 < 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7)) {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7, v18)
            } else {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, v18 - 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7))
            };
            let v23 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v22, v19, v20);
            let (v24, v25) = if (v18 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T1>(arg3, v19, v20, v23)
            } else if (v18 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T2>(arg4, v19, v20, v23)
            } else if (v18 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T3>(arg5, v19, v20, v23)
            } else if (v18 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T3>(arg6, v19, v20, v23)
            } else if (v18 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T1>(arg7, v19, v20, v23)
            } else if (v18 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T0>(arg8, v19, v20, v23)
            } else if (v18 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T1, T2>(arg9, v19, v20, v23)
            } else if (v18 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T0>(arg10, v19, v20, v23)
            } else {
                let v26;
                let v27;
                if (v18 == 11) {
                    let (v28, v29) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T1>(arg11, v19, v20, v23);
                    v27 = v29;
                    v26 = v28;
                } else {
                    /* goto 75 */
                };
                (v26, v27)
            };
            let v30 = v17;
            v17 = 0;
            if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::hear(&mut v16, &v7, &v14, v30, v23, v24)) {
                continue
            };
            let v31 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7);
            let v32 = if (v18 < v31) {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, v18)
            } else {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, v18 - v31)
            };
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::cut(v32, v19, v25, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::tries(&v16));
            let (v33, v34, v35) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::seek(&v7, &v14, 4, arg18, arg19, arg20, 255, 255, 255, 255);
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::renew(&mut v16, &v14, v33, v34, v35);
        };
        let v36 = *0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v16);
        let (v37, v38) = if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg26)
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg26)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg2, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg26)
        };
        let v39 = 0;
        let v40 = 0x2::coin::into_balance<T3>(v37);
        let v41 = 0x2::balance::zero<T2>();
        let v42 = 0x2::balance::zero<T1>();
        let v43 = 0x2::balance::zero<T0>();
        let v44 = 0;
        while (v44 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v36)) {
            let (v45, v46) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v36, &v7, v44);
            if (v45 == 0) {
                v39 = v39 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T0, T3>(arg0, v46, &mut v43, &mut v40, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v36), arg23, arg14, arg26);
            } else if (v45 == 1) {
                v39 = v39 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T1, T3>(arg1, v46, &mut v42, &mut v40, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v36), arg23, arg14, arg26);
            } else if (v45 == 2) {
                v39 = v39 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_book_deep<T2, T3>(arg2, v46, &mut v41, &mut v40, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::bought(&v36), arg23, arg14, arg26);
            } else if (v45 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg3, v46, &mut v40, &mut v42, arg12, arg14);
            } else if (v45 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg4, v46, &mut v40, &mut v41, arg12, arg14);
            } else if (v45 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T3>(arg5, v46, &mut v43, &mut v40, arg13, arg14);
            } else if (v45 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg6, v46, &mut v41, &mut v40, arg13, arg14);
            } else if (v45 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg7, v46, &mut v43, &mut v42, arg13, arg14);
            } else if (v45 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T0>(arg8, v46, &mut v41, &mut v43, arg13, arg14);
            } else if (v45 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T1, T2>(arg9, v46, &mut v42, &mut v41, arg13, arg14);
            } else if (v45 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg10, v46, &mut v41, &mut v43, arg12, arg14);
            } else if (v45 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T1>(arg11, v46, &mut v41, &mut v42, arg12, arg14);
            };
            v44 = v44 + 1;
        };
        if (v39 > arg25) {
            abort 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::told(5, v39)
        };
        let v47 = &mut v40;
        if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v47, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v36)), arg26), v38);
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v47, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v36)), arg26), v38);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg2, 0x2::coin::from_balance<T3>(repay<T3>(v47, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20 + 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deep(&v36)), arg26), v38);
        };
        send<T0>(v43, arg22);
        send<T1>(v42, arg22);
        send<T2>(v41, arg22);
        send<T3>(v40, arg22);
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
        let v16 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::deal(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::plan(&v7, &v14, 4, arg18, arg19, arg20), &v14, arg18, arg19, arg20, 3);
        let v17 = 0;
        while (v17 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v16))) {
            let (v18, v19, v20, v21) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::ask(&v16, &v7, v17);
            if (v21) {
                v17 = v17 + 1;
                continue
            };
            let v22 = if (v18 < 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7)) {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7, v18)
            } else {
                0x1::vector::borrow<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v14, v18 - 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7))
            };
            let v23 = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::out(v22, v19, v20);
            let (v24, v25) = if (v18 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T1>(arg3, v19, v20, v23)
            } else if (v18 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T3, T2>(arg4, v19, v20, v23)
            } else if (v18 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T3>(arg5, v19, v20, v23)
            } else if (v18 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T3>(arg6, v19, v20, v23)
            } else if (v18 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T0, T1>(arg7, v19, v20, v23)
            } else if (v18 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T2, T0>(arg8, v19, v20, v23)
            } else if (v18 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_bluefin<T1, T2>(arg9, v19, v20, v23)
            } else if (v18 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T0>(arg10, v19, v20, v23)
            } else {
                let v26;
                let v27;
                if (v18 == 11) {
                    let (v28, v29) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::ask_cetus<T2, T1>(arg11, v19, v20, v23);
                    v27 = v29;
                    v26 = v28;
                } else {
                    /* goto 73 */
                };
                (v26, v27)
            };
            let v30 = v17;
            v17 = 0;
            if (0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::hear(&mut v16, &v7, &v14, v30, v23, v24)) {
                continue
            };
            let v31 = 0x1::vector::length<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&v7);
            let v32 = if (v18 < v31) {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v7, v18)
            } else {
                0x1::vector::borrow_mut<0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::Curve>(&mut v14, v18 - v31)
            };
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::curve::cut(v32, v19, v25, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::tries(&v16));
            let (v33, v34, v35) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::seek(&v7, &v14, 4, arg18, arg19, arg20, 255, 255, 255, 255);
            0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::renew(&mut v16, &v14, v33, v34, v35);
        };
        let v36 = *0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::agreed(&v16);
        let (v37, v38) = if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T0, T3>(arg0, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg28)
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T1, T3>(arg1, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg28)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::borrow_flashloan_quote<T2, T3>(arg2, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg28)
        };
        let v39 = 0x2::coin::into_balance<T3>(v37);
        let v40 = 0x2::balance::zero<T2>();
        let v41 = 0x2::balance::zero<T1>();
        let v42 = 0x2::balance::zero<T0>();
        let v43 = 0;
        while (v43 < 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::legs(&v36)) {
            let (v44, v45) = 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::leg(&v36, &v7, v43);
            if (v44 == 0) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T0, T3>(arg0, v45, &mut v42, &mut v39, arg23, arg24, arg25, arg26, arg27, arg14, arg28);
            } else if (v44 == 1) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T1, T3>(arg1, v45, &mut v41, &mut v39, arg23, arg24, arg25, arg26, arg27, arg14, arg28);
            } else if (v44 == 2) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_flowx<T2, T3>(arg2, v45, &mut v40, &mut v39, arg23, arg24, arg25, arg26, arg27, arg14, arg28);
            } else if (v44 == 3) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T1>(arg3, v45, &mut v39, &mut v41, arg12, arg14);
            } else if (v44 == 4) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T3, T2>(arg4, v45, &mut v39, &mut v40, arg12, arg14);
            } else if (v44 == 5) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T3>(arg5, v45, &mut v42, &mut v39, arg13, arg14);
            } else if (v44 == 6) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T3>(arg6, v45, &mut v40, &mut v39, arg13, arg14);
            } else if (v44 == 7) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T0, T1>(arg7, v45, &mut v42, &mut v41, arg13, arg14);
            } else if (v44 == 8) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T2, T0>(arg8, v45, &mut v40, &mut v42, arg13, arg14);
            } else if (v44 == 9) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_bluefin<T1, T2>(arg9, v45, &mut v41, &mut v40, arg13, arg14);
            } else if (v44 == 10) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T0>(arg10, v45, &mut v40, &mut v42, arg12, arg14);
            } else if (v44 == 11) {
                0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::venue::swap_cetus<T2, T1>(arg11, v45, &mut v40, &mut v41, arg12, arg14);
            };
            v43 = v43 + 1;
        };
        let v46 = &mut v39;
        if (arg21 == 0) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T0, T3>(arg0, 0x2::coin::from_balance<T3>(repay<T3>(v46, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20), arg28), v38);
        } else if (arg21 == 1) {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T1, T3>(arg1, 0x2::coin::from_balance<T3>(repay<T3>(v46, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20), arg28), v38);
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::return_flashloan_quote<T2, T3>(arg2, 0x2::coin::from_balance<T3>(repay<T3>(v46, 0xf224956fc7586e13bbf37554083ec63d0cea7f6f9a742cc8705188d4aa95afe3::search::size(&v36), arg20), arg28), v38);
        };
        send<T0>(v42, arg22);
        send<T1>(v41, arg22);
        send<T2>(v40, arg22);
        send<T3>(v39, arg22);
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

