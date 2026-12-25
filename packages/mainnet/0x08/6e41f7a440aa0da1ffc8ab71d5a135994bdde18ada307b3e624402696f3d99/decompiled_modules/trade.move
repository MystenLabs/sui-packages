module 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::trade {
    struct Filled has copy, drop {
        pool: 0x2::object::ID,
        a2b: bool,
        paid: u64,
        received: u64,
    }

    fun amount<T0, T1>(arg0: &0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: bool, arg2: u64, arg3: u64) : u64 {
        if (arg1) {
            0x1::u64::min(0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::value<T0>(arg0), arg2)
        } else {
            0x1::u64::min(0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::value<T1>(arg0), arg3)
        }
    }

    public fun bluefin<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::current_sqrt_price<T0, T1>(arg2), 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::liquidity<T0, T1>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::flash_swap<T0, T1>(arg8, arg1, arg2, v2, true, amount<T0, T1>(arg0, v2, arg5, arg6), v3);
            let v7 = v6;
            let v8 = 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::swap_pay_amount<T0, T1>(&v7);
            let (v9, v10) = debt<T0, T1>(arg0, v2, v8);
            0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::repay_flash_swap<T0, T1>(arg1, arg2, v9, v10, v7);
            settle<T0, T1>(arg0, 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg2), v2, v8, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    public fun cetus<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::current_sqrt_price<T0, T1>(arg2), 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::liquidity<T0, T1>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::flash_swap<T0, T1>(arg1, arg2, v2, true, amount<T0, T1>(arg0, v2, arg5, arg6), v3, arg8);
            let v7 = v6;
            let v8 = 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::swap_pay_amount<T0, T1>(&v7);
            let (v9, v10) = debt<T0, T1>(arg0, v2, v8);
            0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::repay_flash_swap<T0, T1>(arg1, arg2, v9, v10, v7);
            settle<T0, T1>(arg0, 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>>(arg2), v2, v8, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    fun debt<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: bool, arg2: u64) : (0x2::balance::Balance<T0>, 0x2::balance::Balance<T1>) {
        if (arg1) {
            (0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::split<T0>(arg0, arg2), 0x2::balance::zero<T1>())
        } else {
            (0x2::balance::zero<T0>(), 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::split<T1>(arg0, arg2))
        }
    }

    fun decide<T0, T1>(arg0: &0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: u128, arg2: u128, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::tx_context::TxContext) : 0x1::option::Option<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote> {
        0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::check_crew(arg0, arg8);
        if (arg1 <= arg3 && arg1 >= arg4) {
            return 0x1::option::none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>()
        };
        let v0 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::quote(arg1, arg2, arg3, arg4, 0x1::u64::min(0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::value<T0>(arg0), arg5), 0x1::u64::min(0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::value<T1>(arg0), arg6));
        let v1 = &v0;
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v1) && 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::gain(0x1::option::borrow<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v1)) >= arg7) {
            v0
        } else {
            0x1::option::none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>()
        }
    }

    public fun deepbook<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg2: u128, arg3: u128, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock, arg8: &mut 0x2::tx_context::TxContext) {
        0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::check_crew(arg0, arg8);
        let v0 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::book::price(arg2, true);
        let v1 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::book::price(arg3, false);
        let (v2, v3) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg1, v0, 9223372036854775807, true, arg7);
        let v4 = v2;
        let v5 = !0x1::vector::is_empty<u64>(&v4);
        let (v6, v7) = if (v5) {
            (v4, v3)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg1, 1, v1, false, arg7)
        };
        let v8 = v7;
        let v9 = v6;
        if (0x1::vector::is_empty<u64>(&v9)) {
            return
        };
        let (v10, _, _) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_trade_params<T0, T1>(arg1);
        let (_, v14, v15) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg1);
        let v16 = 1000000000 + (v10 as u128) * 5 / 4;
        let v17 = amount<T0, T1>(arg0, v5, arg4, arg5);
        let v18 = if (v5) {
            v0
        } else {
            v1
        };
        let (v19, v20, v21) = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::book::fill(&v9, &v8, v18, v5, (((v17 as u128) * 1000000000 / v16) as u64), v14, v15);
        if (v19 == 0 || v21 < arg6) {
            return
        };
        let (v22, v23) = if (v5) {
            (v19, v20)
        } else {
            (v20, v19)
        };
        let v24 = 0x1::u64::min((((v22 as u128) * v16 / 1000000000) as u64) + 10, v17);
        let (v25, v26) = debt<T0, T1>(arg0, v5, v24);
        let (v27, v28, v29) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::swap_exact_quantity<T0, T1>(arg1, 0x2::coin::from_balance<T0>(v25, arg8), 0x2::coin::from_balance<T1>(v26, arg8), 0x2::coin::zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(arg8), v23 - v23 / 10000 - 0x1::u64::min(v23, 10), arg7, arg8);
        0x2::coin::destroy_zero<0xdeeb7a4662eec9f2f3def03fb937a663dddaa2e215b8078a284d026b7946c270::deep::DEEP>(v29);
        let v30 = 0x2::coin::into_balance<T1>(v28);
        let v31 = 0x2::coin::into_balance<T0>(v27);
        let v32 = if (v5) {
            0x2::balance::value<T0>(&v31)
        } else {
            0x2::balance::value<T1>(&v30)
        };
        settle<T0, T1>(arg0, 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg1), v5, v24 - v32, v31, v30);
    }

    public fun ferra_v3<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::config::GlobalConfig, arg2: &mut 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::current_sqrt_price<T0, T1>(arg2), 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::liquidity<T0, T1>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::flash_swap<T0, T1>(arg1, arg2, v2, true, amount<T0, T1>(arg0, v2, arg5, arg6), v3, arg8);
            let v7 = v6;
            let v8 = 0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::swap_pay_amount<T0, T1>(&v7);
            let (v9, v10) = debt<T0, T1>(arg0, v2, v8);
            0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::repay_flash_swap<T0, T1>(arg1, arg2, v9, v10, v7);
            settle<T0, T1>(arg0, 0x2::object::id<0xc895342d87127c9c67b76c8ad7f9a22b8bfe1dcdc2c5af82bd85266783115e31::pool::Pool<T0, T1>>(arg2), v2, v8, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    public fun flowx_v3<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::versioned::Versioned, arg2: &mut 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::PoolRegistry, arg3: u64, arg4: u128, arg5: u128, arg6: u64, arg7: u64, arg8: u64, arg9: &0x2::clock::Clock, arg10: &0x2::tx_context::TxContext) {
        let v0 = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool_manager::borrow_mut_pool<T0, T1>(arg2, arg3);
        let v1 = decide<T0, T1>(arg0, 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::sqrt_price_current<T0, T1>(v0), 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::liquidity<T0, T1>(v0), arg4, arg5, arg6, arg7, arg8, arg10);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v1)) {
            let v2 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v1);
            let v3 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v2);
            let v4 = if (v3) {
                arg4
            } else {
                arg5
            };
            let (v5, v6, v7) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap<T0, T1>(v0, v3, true, amount<T0, T1>(arg0, v3, arg6, arg7), v4, arg1, arg9, arg10);
            let v8 = v7;
            let (v9, v10) = 0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::swap_receipt_debts(&v8);
            let v11 = if (v3) {
                v9
            } else {
                v10
            };
            let (v12, v13) = debt<T0, T1>(arg0, v3, v11);
            0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::pay<T0, T1>(v0, v8, v12, v13, arg1, arg10);
            settle<T0, T1>(arg0, 0x2::object::id<0x25929e7f29e0a30eb4e692952ba1b5b65a3a4d65ab5f2a32e1ba3edcb587f26d::pool::Pool<T0, T1>>(v0), v3, v11, v5, v6);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v1);
        };
    }

    public fun fullsail<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::config::GlobalConfig, arg2: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::rewarder::RewarderGlobalVault, arg3: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::stats::Stats, arg4: &0xb49be008cf304b1dae7e7ece661b5f1b0e15324bc1422ec8c73b10eb4a6dcb19::price_provider::PriceProvider, arg5: &mut 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>, arg6: u128, arg7: u128, arg8: u64, arg9: u64, arg10: u64, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::current_sqrt_price<T0, T1>(arg5), 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::liquidity<T0, T1>(arg5), arg6, arg7, arg8, arg9, arg10, arg12);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg6
            } else {
                arg7
            };
            let (v4, v5, v6) = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::flash_swap<T0, T1>(arg1, arg2, arg5, v2, true, amount<T0, T1>(arg0, v2, arg8, arg9), v3, arg3, arg4, arg11);
            let v7 = v6;
            let v8 = 0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::swap_pay_amount<T0, T1>(&v7);
            let (v9, v10) = debt<T0, T1>(arg0, v2, v8);
            0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::repay_flash_swap<T0, T1>(arg1, arg5, v9, v10, v7);
            settle<T0, T1>(arg0, 0x2::object::id<0xe74104c66dd9f16b3096db2cc00300e556aa92edc871be4bc052b5dfb80db239::pool::Pool<T0, T1>>(arg5), v2, v8, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    public fun magma<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg2: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::current_sqrt_price<T0, T1>(arg2), 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::liquidity<T0, T1>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::flash_swap<T0, T1>(arg1, arg2, v2, true, amount<T0, T1>(arg0, v2, arg5, arg6), v3, arg8);
            let v7 = v6;
            let v8 = 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::swap_pay_amount<T0, T1>(&v7);
            let (v9, v10) = debt<T0, T1>(arg0, v2, v8);
            0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::repay_flash_swap<T0, T1>(arg1, arg2, v9, v10, v7);
            settle<T0, T1>(arg0, 0x2::object::id<0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>>(arg2), v2, v8, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    public fun momentum<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::sqrt_price<T0, T1>(arg2), 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::liquidity<T0, T1>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::flash_swap<T0, T1>(arg2, v2, true, amount<T0, T1>(arg0, v2, arg5, arg6), v3, arg8, arg1, arg9);
            let v7 = v6;
            let (v8, v9) = 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::swap_receipt_debts(&v7);
            let v10 = if (v2) {
                v8
            } else {
                v9
            };
            let (v11, v12) = debt<T0, T1>(arg0, v2, v10);
            0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::trade::repay_flash_swap<T0, T1>(arg2, v7, v11, v12, arg1, arg9);
            settle<T0, T1>(arg0, 0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg2), v2, v10, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    public fun not_after(arg0: u64, arg1: &0x2::clock::Clock) {
        assert!(0x2::clock::timestamp_ms(arg1) <= arg0, 1);
    }

    fun settle<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: 0x2::object::ID, arg2: bool, arg3: u64, arg4: 0x2::balance::Balance<T0>, arg5: 0x2::balance::Balance<T1>) {
        let v0 = if (arg2) {
            0x2::balance::value<T1>(&arg5)
        } else {
            0x2::balance::value<T0>(&arg4)
        };
        let v1 = Filled{
            pool     : arg1,
            a2b      : arg2,
            paid     : arg3,
            received : v0,
        };
        0x2::event::emit<Filled>(v1);
        0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::join<T0>(arg0, arg4);
        0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::join<T1>(arg0, arg5);
    }

    public fun suidex_v3<T0, T1>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::version::Version, arg2: &mut 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::sqrt_price<T0, T1>(arg2), 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::liquidity<T0, T1>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::flash_swap<T0, T1>(arg2, v2, true, amount<T0, T1>(arg0, v2, arg5, arg6), v3, arg8, arg1, arg9);
            let v7 = v6;
            let (v8, v9) = 0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::swap_receipt_debts(&v7);
            let v10 = if (v2) {
                v8
            } else {
                v9
            };
            let (v11, v12) = debt<T0, T1>(arg0, v2, v10);
            0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::trade::repay_flash_swap<T0, T1>(arg2, v7, v11, v12, arg1, arg9);
            settle<T0, T1>(arg0, 0x2::object::id<0xb5f529c1dcda6580a61bf7ee9fbd524b50be62f11044d137c8202c8cbace9e56::pool::Pool<T0, T1>>(arg2), v2, v10, v4, v5);
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    public fun turbos<T0, T1, T2>(arg0: &mut 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::vault::Vault, arg1: &0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Versioned, arg2: &mut 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>, arg3: u128, arg4: u128, arg5: u64, arg6: u64, arg7: u64, arg8: &0x2::clock::Clock, arg9: &mut 0x2::tx_context::TxContext) {
        let v0 = decide<T0, T1>(arg0, 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_sqrt_price<T0, T1, T2>(arg2), 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_pool_liquidity<T0, T1, T2>(arg2), arg3, arg4, arg5, arg6, arg7, arg9);
        if (0x1::option::is_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(&v0)) {
            let v1 = 0x1::option::destroy_some<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
            let v2 = 0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::a2b(&v1);
            let v3 = if (v2) {
                arg3
            } else {
                arg4
            };
            let (v4, v5, v6) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::flash_swap<T0, T1, T2>(arg2, 0x2::tx_context::sender(arg9), v2, (amount<T0, T1>(arg0, v2, arg5, arg6) as u128), true, v3, arg8, arg1, arg9);
            let v7 = v6;
            let (_, _, v10) = 0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::get_flash_swap_receipt_info<T0, T1>(&v7);
            let (v11, v12) = debt<T0, T1>(arg0, v2, v10);
            0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::repay_flash_swap<T0, T1, T2>(arg2, 0x2::coin::from_balance<T0>(v11, arg9), 0x2::coin::from_balance<T1>(v12, arg9), v7, arg1);
            settle<T0, T1>(arg0, 0x2::object::id<0x91bfbc386a41afcfd9b2533058d7e915a1d3829089cc268ff4333d54d6339ca1::pool::Pool<T0, T1, T2>>(arg2), v2, v10, 0x2::coin::into_balance<T0>(v4), 0x2::coin::into_balance<T1>(v5));
        } else {
            0x1::option::destroy_none<0x86e41f7a440aa0da1ffc8ab71d5a135994bdde18ada307b3e624402696f3d99::quote::Quote>(v0);
        };
    }

    // decompiled from Move bytecode v7
}

