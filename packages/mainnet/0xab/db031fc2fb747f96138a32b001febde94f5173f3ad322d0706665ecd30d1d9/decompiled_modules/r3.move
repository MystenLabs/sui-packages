module 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::r3 {
    struct LegV2 has copy, drop {
        desired_price: u64,
        actual_price: u64,
        econ_bound: u64,
        requested_offset: u8,
        realized_offset: u64,
        kind: u8,
        quantity: u64,
        order_id: u128,
        kept: bool,
        cancelled: bool,
        placed: bool,
        breach_cancel: bool,
    }

    struct AnchorV2 has copy, drop {
        source_anchor: u64,
        live_bid: u64,
        live_ask: u64,
        live_mid: u64,
        drift_bps: u64,
        drift_ok: bool,
        source_age_ms: u64,
    }

    struct TakeV2 has copy, drop {
        venue: u8,
        side: u8,
        quantity: u64,
        all_in_price: u64,
        gross_edge_bps: u64,
        fee: u64,
        slippage_bps: u64,
        net_edge_bps: u64,
        executed: bool,
        base_delta: u64,
        base_delta_neg: bool,
        quote_delta: u64,
        quote_delta_neg: bool,
    }

    struct QuoteV2 has copy, drop {
        desk_id: 0x2::object::ID,
        sequence: u64,
        venue: u8,
        side: u8,
        quantity: u64,
        all_in_price: u64,
        fee: u64,
        slippage_bps: u64,
        net_edge_bps: u64,
        reject: u8,
    }

    struct CycleV2 has copy, drop {
        schema: u8,
        desk_id: 0x2::object::ID,
        sequence: u64,
        source_ts_ms: u64,
        markout_side: u8,
        markout_ppb: u64,
        conviction_ppm: u64,
        target_price: u64,
        anchor: AnchorV2,
        take: TakeV2,
        bid: LegV2,
        ask: LegV2,
        inventory_base: u64,
        reason: u8,
        status: u64,
    }

    fun lg<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: bool, arg8: u64, arg9: u8, arg10: u64, arg11: u64, arg12: u64, arg13: u64, arg14: u64, arg15: u64, arg16: u8, arg17: u64, arg18: bool, arg19: bool, arg20: u64, arg21: &0x2::clock::Clock, arg22: &mut 0x2::tx_context::TxContext) : (u64, LegV2) {
        let v0 = empty_leg(arg16);
        v0.desired_price = arg8;
        v0.econ_bound = arg10;
        v0.kind = arg9;
        v0.breach_cancel = arg18;
        v0.quantity = arg11;
        let v1 = if (arg8 > 0) {
            if (arg17 > 0) {
                arg13 > 0
            } else {
                false
            }
        } else {
            false
        };
        if (v1) {
            let v2 = if (arg7) {
                if (arg8 > arg17) {
                    arg8 - arg17
                } else {
                    0
                }
            } else if (arg17 > arg8) {
                arg17 - arg8
            } else {
                0
            };
            v0.realized_offset = v2 / arg13;
        };
        let v3 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, arg7);
        if (arg8 == 0 || arg11 < arg12) {
            let v4 = cx<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg20, arg21, arg22);
            let v5 = if (arg7) {
                8
            } else {
                64
            };
            v0.cancelled = v4 & v5 != 0;
            return (v4, v0)
        };
        let v6 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::rqd(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v3), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v3), arg8, arg7, arg10, imp(arg19, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 26)), arg13, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::le(&v3), arg15, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 5));
        let v7 = if (v6 == 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::act_keep()) {
            if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v3)) {
                0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lq(&v3) == arg11
            } else {
                false
            }
        } else {
            false
        };
        if (v7) {
            v0.kept = true;
            v0.actual_price = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v3);
            v0.order_id = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lo(&v3);
            let v8 = if (arg7) {
                4
            } else {
                32
            };
            return (arg20 | v8, v0)
        };
        if (v6 == 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::act_cancel()) {
            let v9 = cx<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg20, arg21, arg22);
            let v10 = if (arg7) {
                8
            } else {
                64
            };
            v0.cancelled = v9 & v10 != 0;
            return (v9, v0)
        };
        let v11 = cx<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg20, arg21, arg22);
        let v12 = if (arg7) {
            8
        } else {
            64
        };
        v0.cancelled = v11 & v12 != 0;
        let v13 = if (arg7) {
            let v14 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fv(arg8, arg11, true);
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg5) >= v14 + 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fa(arg14, v14)
        } else {
            0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg5) >= arg11 + 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fa(arg14, arg11)
        };
        if (!v13) {
            return (v11, v0)
        };
        let v15 = arg15 + 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 4);
        let v16 = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::place_limit_order<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg6, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::cy<T0, T1>(arg0), 3, 1, arg8, arg11, arg7, v15, arg21, arg22);
        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lset<T0, T1>(arg0, arg7, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::mk(v16, arg8, arg11, arg15, v15, arg9, false));
        v0.placed = true;
        v0.actual_price = arg8;
        v0.order_id = v16;
        let v17 = if (arg7) {
            2
        } else {
            16
        };
        (v11 | v17, v0)
    }

    public(friend) fun aiq(arg0: bool, arg1: u64, arg2: u64, arg3: u64) : u64 {
        if (arg0) {
            implied(arg2, arg1)
        } else {
            implied(arg3, arg2)
        }
    }

    public fun ap<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg8: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg9: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg12: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg13: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg14: u64, arg15: u64, arg16: u64, arg17: u8, arg18: u64, arg19: u64, arg20: u8, arg21: &0x2::clock::Clock, arg22: &mut 0x2::tx_context::TxContext) : u64 {
        apply<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, 0, 0, arg21, arg22)
    }

    public fun ap2<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg8: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg9: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg12: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg13: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg14: u64, arg15: u64, arg16: u64, arg17: u8, arg18: u64, arg19: u64, arg20: u8, arg21: u64, arg22: &0x2::clock::Clock, arg23: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg21 > 0, 1);
        apply<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, 0, arg22, arg23)
    }

    public fun ap3<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg8: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg9: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg12: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg13: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg14: u64, arg15: u64, arg16: u64, arg17: u8, arg18: u64, arg19: u64, arg20: u8, arg21: u64, arg22: u8, arg23: &0x2::clock::Clock, arg24: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = if (arg21 > 0) {
            if (arg22 >= 1) {
                arg22 <= 5
            } else {
                false
            }
        } else {
            false
        };
        assert!(v0, 1);
        assert!(arg20 == 128, 1);
        apply<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11, arg12, arg13, arg14, arg15, arg16, arg17, arg18, arg19, arg20, arg21, arg22, arg23, arg24)
    }

    public fun ap4<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &mut 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::DeepBookDesk<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg6: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg7: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg8: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg9: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg11: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg12: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg13: u64, arg14: u64, arg15: u64, arg16: u8, arg17: u64, arg18: u64, arg19: u8, arg20: &0x2::clock::Clock, arg21: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(arg19 >= 1 && arg19 <= 5, 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::vid<T0, T1>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1) && 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::vault_id<T0, T1>(arg2) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::xg<T0, T1>(arg0, 2) == 0x2::object::id<0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::DeepBookDesk<T0, T1>>(arg2), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::poid<T0, T1>(arg0) == 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg5) && 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::pool_id<T0, T1>(arg2) == 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg5), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pcid<T0, T1>(arg0) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg9), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pbid<T0, T1>(arg0) == 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg12), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pmid<T0, T1>(arg0) == 0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg6), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::xg<T0, T1>(arg0, 1) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg10), 1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_executor<T1>(arg1, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0), 0x2::tx_context::sender(arg21));
        let v0 = 0x2::clock::timestamp_ms(arg20);
        let (v1, v2) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::balances<T0, T1>(arg2);
        let (v3, _) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::ta<T0, T1>(arg0, arg13, arg14, v0);
        if (!v3) {
            emit_cycle<T0, T1>(arg0, arg13, arg14, arg16, arg17, arg18, 0, empty_anchor(arg15), empty_take(), empty_leg(128), empty_leg(128), 0, 1, 1024);
            return 1024
        };
        let v5 = if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::zp<T0, T1>(arg0)) {
            true
        } else if (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_paused<T1>(arg1)) {
            true
        } else if (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::version(arg3) != arg4) {
            true
        } else {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::status(arg3) != 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::status_normal()
        };
        let v6 = 0;
        let v7 = v6;
        let v8 = if (v5) {
            2
        } else {
            0
        };
        let v9 = v8;
        let (v10, v11, v12) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg5);
        let v13 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 18);
        let v14 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::mid_price<T0, T1>(arg5, arg20);
        let v15 = ex<T0, T1>(arg5, true, v10, v13, v14, 0, 0, arg20);
        let v16 = ex<T0, T1>(arg5, false, v10, v13, v14, 0, 0, arg20);
        let v17 = if (v15 > 0) {
            if (v16 > 0) {
                v16 > v15
            } else {
                false
            }
        } else {
            false
        };
        let v18 = if (v17) {
            (v15 + v16) / 2
        } else {
            0
        };
        if (!v17) {
            v7 = v6 | 256;
            if (v8 == 0) {
                v9 = 3;
            };
        };
        let v19 = if (v0 > arg14) {
            v0 - arg14
        } else {
            0
        };
        let v20 = v19 <= 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 21);
        let (v21, v22) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::ad(arg15, v18, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 20));
        let v23 = if (v17) {
            if (v20) {
                v21
            } else {
                false
            }
        } else {
            false
        };
        if (!v23) {
            v7 = v7 | 512;
            if (v9 == 0) {
                let v24 = if (!v20) {
                    5
                } else {
                    4
                };
                v9 = v24;
            };
        };
        let v25 = AnchorV2{
            source_anchor : arg15,
            live_bid      : v15,
            live_ask      : v16,
            live_mid      : v18,
            drift_bps     : v22,
            drift_ok      : v23,
            source_age_ms : v19,
        };
        let v26 = arg16 == 1;
        let v27 = arg16 == 1 || arg16 == 2;
        let v28 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::tg(arg15, arg16, arg17, !v26);
        if (v28 == 0 && v9 == 0) {
            v9 = 6;
        };
        let v29 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 14);
        let v30 = if (v29 > 0) {
            (((0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 13) as u128) * (arg18 as u128) / 1000000) as u64) / v29 * v29
        } else {
            (((0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 13) as u128) * (arg18 as u128) / 1000000) as u64)
        };
        let v31 = v30 - v30 % v11;
        let v32 = if (v23) {
            if (!v5) {
                v28 > 0
            } else {
                false
            }
        } else {
            false
        };
        let v33 = empty_take();
        let v34 = if (v32) {
            if (v27) {
                v31 >= v12
            } else {
                false
            }
        } else {
            false
        };
        if (v34) {
            let v35 = if (v26) {
                0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::side_buy()
            } else {
                0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::side_sell()
            };
            let v36 = if (v26) {
                v16
            } else {
                v15
            };
            let v37 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 25);
            v33.side = arg16;
            v33.quantity = v31;
            let v38 = if (arg19 == 1) {
                0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg5)
            } else if (arg19 == 2) {
                0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg9)
            } else if (arg19 == 3) {
                0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg10)
            } else if (arg19 == 4) {
                0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg12)
            } else {
                0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg6)
            };
            let v39 = if (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::is_dex_allowed(arg3, 9)) {
                if (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_dex_allowed<T1>(arg1, 9)) {
                    if (0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_pool_allowed<T1>(arg1, v38)) {
                        arg19 == 1 || 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::is_dex_allowed(arg3, core_dex(arg19)) && 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_dex_allowed<T1>(arg1, core_dex(arg19))
                    } else {
                        false
                    }
                } else {
                    false
                }
            } else {
                false
            };
            if (!v39) {
                let v40 = QuoteV2{
                    desk_id      : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0),
                    sequence     : arg13,
                    venue        : arg19,
                    side         : arg16,
                    quantity     : v31,
                    all_in_price : 0,
                    fee          : 0,
                    slippage_bps : 0,
                    net_edge_bps : 0,
                    reject       : 12,
                };
                0x2::event::emit<QuoteV2>(v40);
                v9 = 12;
            } else {
                let v41 = if (arg19 == 1) {
                    if (v26) {
                        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qd_buy<T0, T1>(arg5, arg19, widen(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fv(v36, v31, true), v37), v31, arg20)
                    } else {
                        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qd<T0, T1>(arg5, arg19, v31, arg20)
                    }
                } else if (arg19 == 2) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qc<T0, T1>(arg9, arg19, v35, v31, climit(v26))
                } else if (arg19 == 3) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qc<T0, T1>(arg10, arg19, v35, v31, climit(v26))
                } else if (arg19 == 4) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qb<T0, T1>(arg12, arg19, v35, v31, blimit(v26))
                } else {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qm<T0, T1>(arg6, arg19, v35, v31, blimit(v26))
                };
                let v42 = v41;
                let v43 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::eco_in(&v42);
                let v44 = aiq(v26, v31, v43, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tao(&v42));
                let (v45, v46) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::ed(v26, v28, v44, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 10));
                let v47 = bps_gap(v44, v36);
                let v48 = if (!0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tc_(&v42)) {
                    true
                } else if (!v45) {
                    true
                } else {
                    v46 == 0
                };
                let v49 = if (v48) {
                    7
                } else if (v47 > v37) {
                    8
                } else if (!0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::iv(&v42, v1, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 16), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 17))) {
                    9
                } else if (!fnd(v26, v2, v1, v43)) {
                    10
                } else {
                    0
                };
                let v50 = if (v45) {
                    v46
                } else {
                    0
                };
                let v51 = QuoteV2{
                    desk_id      : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0),
                    sequence     : arg13,
                    venue        : arg19,
                    side         : arg16,
                    quantity     : v31,
                    all_in_price : v44,
                    fee          : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tf(&v42),
                    slippage_bps : v47,
                    net_edge_bps : v50,
                    reject       : v49,
                };
                0x2::event::emit<QuoteV2>(v51);
                if (v49 != 0) {
                    v9 = v49;
                } else {
                    v33.venue = arg19;
                    v33.all_in_price = v44;
                    v33.fee = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tf(&v42);
                    v33.slippage_bps = v47;
                    v33.net_edge_bps = v46;
                    let (v52, v53) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::ed(v26, v28, v44, 0);
                    let v54 = if (v52) {
                        v53
                    } else {
                        0
                    };
                    v33.gross_edge_bps = v54;
                    let v55 = if (v26) {
                        v31
                    } else {
                        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fv(v28, v31, false)
                    };
                    if (arg19 == 1) {
                        let v56 = tick_align(v28, v10, v26);
                        if (v56 > 0) {
                            0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::place_limit_order<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::cy<T0, T1>(arg0), 1, 1, v56, v31, v26, v0 + 1000, arg20, arg21);
                        };
                    } else if (arg19 == 2) {
                        let (_, _) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::swap_cetus<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg8, arg9, !v26, v43, v55, climit(v26), arg20, arg21);
                    } else if (arg19 == 3) {
                        let (_, _) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::swap_cetus<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg8, arg10, !v26, v43, v55, climit(v26), arg20, arg21);
                    } else if (arg19 == 4) {
                        let (_, _) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::swap_bluefin<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg11, arg12, !v26, v43, v55, blimit(v26), arg20, arg21);
                    } else {
                        let (_, _) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::swap_momentum<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg6, arg7, !v26, v43, v55, blimit(v26), arg20, arg21);
                    };
                    let (v65, v66) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::balances<T0, T1>(arg2);
                    let (v67, v68) = delta(v1, v65);
                    let (v69, v70) = delta(v2, v66);
                    v33.base_delta = v67;
                    v33.base_delta_neg = v68;
                    v33.quote_delta = v69;
                    v33.quote_delta_neg = v70;
                    if (v68) {
                        v7 = v7 | 4096;
                    };
                    if (v70) {
                        v7 = v7 | 8192;
                    };
                    let v71 = v26 && v67 > 0 && !v68 || v69 > 0 && !v70;
                    v33.executed = v71;
                    if (v33.executed) {
                        v7 = v7 | 1;
                    };
                };
            };
        } else {
            let v72 = if (v32) {
                if (v27) {
                    v9 == 0
                } else {
                    false
                }
            } else {
                false
            };
            if (v72) {
                v9 = 11;
            };
        };
        let (v73, _) = 0xfa724196340c7fc87268885d7a1c629ac8e99da40e4ec98ac3d574b969854ef1::deepbook_desk::balances<T0, T1>(arg2);
        emit_cycle<T0, T1>(arg0, arg13, arg14, arg16, arg17, arg18, v28, v25, v33, empty_leg(128), empty_leg(128), v73, v9, v7);
        v7
    }

    fun apply<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &mut 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg8: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg9: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg10: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg11: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg12: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg13: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg14: u64, arg15: u64, arg16: u64, arg17: u8, arg18: u64, arg19: u64, arg20: u8, arg21: u64, arg22: u8, arg23: &0x2::clock::Clock, arg24: &mut 0x2::tx_context::TxContext) : u64 {
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::vid<T0, T1>(arg0) == 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::id<T1>(arg1), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::aid<T0, T1>(arg0) == 0x2::object::id<0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>>(arg2), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::poid<T0, T1>(arg0) == 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg6), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::mid<T0, T1>(arg0) == 0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager>(arg5), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pcid<T0, T1>(arg0) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg10), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pbid<T0, T1>(arg0) == 0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg13), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pmid<T0, T1>(arg0) == 0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg7), 1);
        assert!(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::xg<T0, T1>(arg0, 1) == 0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg11), 1);
        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::assert_executor<T1>(arg1, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0), 0x2::tx_context::sender(arg24));
        let v0 = 0x2::clock::timestamp_ms(arg23);
        let (v1, _) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::ta<T0, T1>(arg0, arg14, arg15, v0);
        if (!v1) {
            emit_cycle<T0, T1>(arg0, arg14, arg15, arg17, arg18, arg19, 0, empty_anchor(arg16), empty_take(), empty_leg(arg20), empty_leg(arg20), 0, 1, 1024);
            return 1024
        };
        let v3 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::zp<T0, T1>(arg0);
        let (v4, v5, v6) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::pool_book_params<T0, T1>(arg6);
        let v7 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 18);
        let v8 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fr<T0, T1>(arg6);
        let v9 = 0;
        let v10 = if (v3) {
            2
        } else {
            0
        };
        let v11 = v10;
        let v12 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, true);
        let v13 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, false);
        let v14 = 0x2::vec_set::into_keys<u128>(0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_open_orders<T0, T1>(arg6, arg5));
        let v15 = 0;
        let v16 = 0;
        let v17 = false;
        let v18 = false;
        let v19 = 0;
        while (v19 < 0x1::vector::length<u128>(&v14)) {
            let v20 = *0x1::vector::borrow<u128>(&v14, v19);
            let v21 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v12) && v20 == 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lo(&v12);
            let v22 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v13) && v20 == 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lo(&v13);
            if (v21) {
                v17 = true;
                let v23 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order<T0, T1>(arg6, v20);
                v15 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::quantity(&v23) - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::filled_quantity(&v23);
            };
            if (v22) {
                v18 = true;
                let v24 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_order<T0, T1>(arg6, v20);
                v16 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::quantity(&v24) - 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::order::filled_quantity(&v24);
            };
            if (!v21 && !v22) {
                0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::cancel_order<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg6, v20, arg23, arg24);
                v9 = v9 | 128;
            };
            v19 = v19 + 1;
        };
        if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v12) && !v17) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lclr<T0, T1>(arg0, true);
        };
        if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v13) && !v18) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lclr<T0, T1>(arg0, false);
        };
        let v25 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::mid_price<T0, T1>(arg6, arg23);
        let v26 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, true);
        let v27 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, false);
        let v28 = if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v26)) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v26)
        } else {
            0
        };
        let v29 = ex<T0, T1>(arg6, true, v4, v7, v25, v28, v15, arg23);
        let v30 = if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v27)) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v27)
        } else {
            0
        };
        let v31 = ex<T0, T1>(arg6, false, v4, v7, v25, v30, v16, arg23);
        let v32 = if (v29 > 0) {
            if (v31 > 0) {
                v31 > v29
            } else {
                false
            }
        } else {
            false
        };
        let v33 = if (v32) {
            (v29 + v31) / 2
        } else {
            0
        };
        if (!v32) {
            v9 = v9 | 256;
            if (v10 == 0) {
                v11 = 3;
            };
        };
        let v34 = if (v0 > arg15) {
            v0 - arg15
        } else {
            0
        };
        let v35 = v34 <= 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 21);
        let (v36, v37) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::ad(arg16, v33, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 20));
        let v38 = if (v32) {
            if (v35) {
                v36
            } else {
                false
            }
        } else {
            false
        };
        if (!v38) {
            v9 = v9 | 512;
            if (v11 == 0) {
                let v39 = if (!v35) {
                    5
                } else {
                    4
                };
                v11 = v39;
            };
        };
        let v40 = AnchorV2{
            source_anchor : arg16,
            live_bid      : v29,
            live_ask      : v31,
            live_mid      : v33,
            drift_bps     : v37,
            drift_ok      : v38,
            source_age_ms : v34,
        };
        let v41 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::tg(arg16, arg17, arg18, false);
        let v42 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::tg(arg16, arg17, arg18, true);
        if (v41 == 0 || v42 == 0) {
            if (v11 == 0) {
                v11 = 6;
            };
        };
        let v43 = if (v38) {
            if (!v3) {
                v41 > 0
            } else {
                false
            }
        } else {
            false
        };
        let v44 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 19) + 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 24);
        let v45 = clamp_offset<T0, T1>(arg0, arg20);
        let v46 = arg18 / 10;
        let v47 = if (arg17 == 2) {
            v46
        } else {
            0
        };
        let v48 = if (arg17 == 1) {
            v46
        } else {
            0
        };
        let v49 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, true);
        let v50 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m0::lx(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lf(&v49), v47, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 2), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 3));
        let v51 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, false);
        let v52 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m0::lx(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lf(&v51), v48, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 2), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 3));
        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lflag<T0, T1>(arg0, true, v50);
        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lflag<T0, T1>(arg0, false, v52);
        let (v53, v54) = if (v43) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::mkp(true, v41, v44, v29, v31, v45, v4)
        } else {
            (0, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::kind_none())
        };
        let (v55, v56) = if (v43) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::mkp(false, v42, v44, v29, v31, v45, v4)
        } else {
            (0, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::kind_none())
        };
        let v57 = if (v43 && v50) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m0::px3(v29, v4, v47, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 1), true)
        } else {
            0
        };
        let v58 = if (v43 && v52) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m0::px3(v31, v4, v48, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 1), false)
        } else {
            0
        };
        let v59 = if (arg21 > 0) {
            tick_align(arg21, v4, true)
        } else {
            18446744073709551615
        };
        let v60 = if (arg21 > 0) {
            tick_align(arg21, v4, false)
        } else {
            0
        };
        let v61 = if (v57 > 0 && v57 < v53) {
            v57
        } else {
            v53
        };
        let v62 = if (v58 > v55) {
            v58
        } else {
            v55
        };
        let v63 = if (v61 > v59) {
            v59
        } else {
            v61
        };
        let v64 = if (v62 < v60) {
            v60
        } else {
            v62
        };
        let v65 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 11);
        let v66 = if (sdn(v47, v65)) {
            0
        } else {
            v63
        };
        let v67 = if (sdn(v48, v65)) {
            0
        } else {
            v64
        };
        let v68 = if (v43) {
            if (v50) {
                v66 > 0
            } else {
                false
            }
        } else {
            false
        };
        let v69 = if (v68) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::kind_backoff()
        } else {
            v54
        };
        let v70 = if (v43) {
            if (v52) {
                v67 > 0
            } else {
                false
            }
        } else {
            false
        };
        let v71 = if (v70) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::kind_backoff()
        } else {
            v56
        };
        let v72 = bound(true, v41, v44);
        let v73 = bound(false, v42, v44);
        let v74 = if (v72 > v59) {
            v59
        } else {
            v72
        };
        let v75 = if (v73 < v60) {
            v60
        } else {
            v73
        };
        let v76 = false;
        let v77 = false;
        let v78 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, true);
        if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v78) && (!v43 || 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v78) > v74)) {
            v9 = cx<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, true, v9, arg23, arg24);
            v76 = v43;
        };
        let v79 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, false);
        if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v79) && (!v43 || 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v79) < v75)) {
            v9 = cx<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, false, v9, arg23, arg24);
            v77 = v43;
        };
        if (v76 || v77) {
            v9 = v9 | 2048;
        };
        let v80 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg5);
        let v81 = empty_take();
        let v82 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 14);
        let v83 = if (v82 > 0) {
            (((0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 13) as u128) * (arg19 as u128) / 1000000) as u64) / v82 * v82
        } else {
            (((0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 13) as u128) * (arg19 as u128) / 1000000) as u64)
        };
        let v84 = v83 - v83 % v5;
        let v85 = if (v43) {
            if (arg17 == 1 || arg17 == 2) {
                v84 >= v6
            } else {
                false
            }
        } else {
            false
        };
        if (v85) {
            let v86 = arg17 == 1;
            let v87 = if (v86) {
                v41
            } else {
                v42
            };
            let v88 = if (v86) {
                v31
            } else {
                v29
            };
            let v89 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 25);
            let v90 = if (v86) {
                0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::side_buy()
            } else {
                0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::side_sell()
            };
            let v91 = 0;
            let v92 = 0;
            let v93 = v92;
            let v94 = 0;
            let v95 = 0;
            let v96 = 0;
            let v97 = 0;
            let v98 = 0;
            let v99 = coverage_routes(arg22);
            while (!0x1::vector::is_empty<u8>(&v99)) {
                let v100 = 0x1::vector::pop_back<u8>(&mut v99);
                let v101 = core_dex(v100);
                let v102 = if (v100 == 1) {
                    0x2::object::id<0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>>(arg6)
                } else if (v100 == 2) {
                    0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg10)
                } else if (v100 == 3) {
                    0x2::object::id<0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>>(arg11)
                } else if (v100 == 4) {
                    0x2::object::id<0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>>(arg13)
                } else {
                    0x2::object::id<0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>>(arg7)
                };
                let v103 = if (!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::is_dex_allowed(arg3, v101)) {
                    true
                } else if (!0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_dex_allowed<T1>(arg1, v101)) {
                    true
                } else {
                    !0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::is_pool_allowed<T1>(arg1, v102)
                };
                if (v103) {
                    let v104 = QuoteV2{
                        desk_id      : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0),
                        sequence     : arg14,
                        venue        : v100,
                        side         : arg17,
                        quantity     : v84,
                        all_in_price : 0,
                        fee          : 0,
                        slippage_bps : 0,
                        net_edge_bps : 0,
                        reject       : 12,
                    };
                    0x2::event::emit<QuoteV2>(v104);
                    if (v98 == 0) {
                        v98 = 12;
                        continue
                    } else {
                        continue
                    };
                };
                let v105 = if (v100 == 1) {
                    if (v86) {
                        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qd_buy<T0, T1>(arg6, v100, widen(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fv(v88, v84, true), v89), v84, arg23)
                    } else {
                        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qd<T0, T1>(arg6, v100, v84, arg23)
                    }
                } else if (v100 == 2) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qc<T0, T1>(arg10, v100, v90, v84, climit(v86))
                } else if (v100 == 3) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qc<T0, T1>(arg11, v100, v90, v84, climit(v86))
                } else if (v100 == 4) {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qb<T0, T1>(arg13, v100, v90, v84, blimit(v86))
                } else {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::qm<T0, T1>(arg7, v100, v90, v84, blimit(v86))
                };
                let v106 = v105;
                let v107 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::eco_in(&v106);
                let v108 = aiq(v86, v84, v107, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tao(&v106));
                let (v109, v110) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::ed(v86, v87, v108, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 10));
                let v111 = bps_gap(v108, v88);
                let v112 = if (!0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tc_(&v106) || !v109) {
                    7
                } else if (v111 > v89) {
                    8
                } else if (!0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::iv(&v106, v80 + v16, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 16), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 17))) {
                    9
                } else if (!fnd(v86, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg5), v80, v107)) {
                    10
                } else {
                    0
                };
                let v113 = if (v109) {
                    v110
                } else {
                    0
                };
                let v114 = QuoteV2{
                    desk_id      : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0),
                    sequence     : arg14,
                    venue        : v100,
                    side         : arg17,
                    quantity     : v84,
                    all_in_price : v108,
                    fee          : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tf(&v106),
                    slippage_bps : v111,
                    net_edge_bps : v113,
                    reject       : v112,
                };
                0x2::event::emit<QuoteV2>(v114);
                if (v112 == 0 && v110 > v92) {
                    v93 = v110;
                    v91 = v100;
                    v94 = v108;
                    v95 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::tf(&v106);
                    v96 = v111;
                    v97 = v107;
                    continue
                };
                if (v112 != 0 && v98 == 0) {
                    v98 = v112;
                };
            };
            v81.side = arg17;
            v81.quantity = v84;
            v81.venue = v91;
            v81.all_in_price = v94;
            v81.fee = v95;
            v81.slippage_bps = v96;
            v81.net_edge_bps = v93;
            let (v115, v116) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::ed(v86, v87, v94, 0);
            let v117 = if (v115) {
                v116
            } else {
                0
            };
            v81.gross_edge_bps = v117;
            if (v91 == 0) {
                if (v11 == 0) {
                    let v118 = if (v98 == 0) {
                        7
                    } else {
                        v98
                    };
                    v11 = v118;
                };
            } else {
                if (v91 == 1) {
                    let v119 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, !v86);
                    if (0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v119) && 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m0::xs(v86, v87, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lx(&v119))) {
                        v9 = cx<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, !v86, v9, arg23, arg24);
                    };
                };
                let v120 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg5);
                let v121 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg5);
                let v122 = if (v86) {
                    v84
                } else {
                    0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::q0::fv(v87, v84, false)
                };
                if (v91 == 1) {
                    let v123 = tick_align(v87, v4, v86);
                    if (v123 > 0) {
                        0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::place_limit_order<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg6, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::cy<T0, T1>(arg0), 1, 1, v123, v84, v86, v0 + 1000, arg23, arg24);
                    };
                } else if (v91 == 2) {
                    let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::swap_via_manager_cetus<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg9, arg10, !v86, v97, v122, climit(v86), arg23, arg24);
                } else if (v91 == 3) {
                    let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::swap_via_manager_cetus<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg9, arg11, !v86, v97, v122, climit(v86), arg23, arg24);
                } else if (v91 == 4) {
                    let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::swap_via_manager_bluefin<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg12, arg13, !v86, v97, v122, blimit(v86), arg23, arg24);
                } else {
                    let (_, _) = 0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::swap_via_manager_momentum<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg7, arg8, !v86, v97, v122, blimit(v86), arg23, arg24);
                };
                let v132 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg5);
                let v133 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T1>(arg5);
                let (v134, v135) = if (v132 >= v120) {
                    (v132 - v120, false)
                } else {
                    (v120 - v132, true)
                };
                let (v136, v137) = if (v133 >= v121) {
                    (v133 - v121, false)
                } else {
                    (v121 - v133, true)
                };
                v81.base_delta = v134;
                v81.base_delta_neg = v135;
                v81.quote_delta = v136;
                v81.quote_delta_neg = v137;
                if (v135) {
                    v9 = v9 | 4096;
                };
                if (v137) {
                    v9 = v9 | 8192;
                };
                let v138 = v86 && v134 > 0 && !v135 || v136 > 0 && !v137;
                v81.executed = v138;
                if (v81.executed) {
                    v9 = v9 | 1;
                };
            };
        } else {
            let v139 = if (v43) {
                if (arg17 == 1 || arg17 == 2) {
                    v11 == 0
                } else {
                    false
                }
            } else {
                false
            };
            if (v139) {
                v11 = 11;
            };
        };
        let (v140, v141) = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m0::iz(0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 6), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 16), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 17), 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 14), v5, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg5) + v16);
        let (v142, v143) = lg<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, true, v66, v69, v74, v140, v6, v4, v8, v0, arg20, v29, v76, v50, v9, arg23, arg24);
        let (v144, v145) = lg<T0, T1>(arg0, arg1, arg2, arg3, arg4, arg5, arg6, false, v67, v71, v75, v141, v6, v4, v8, v0, arg20, v31, v77, v52, v142, arg23, arg24);
        emit_cycle<T0, T1>(arg0, arg14, arg15, arg17, arg18, arg19, v41, v40, v81, v143, v145, 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::balance<T0>(arg5) + v16, v11, v144);
        v144
    }

    fun blimit(arg0: bool) : u128 {
        if (arg0) {
            79226673515401279992447579054
        } else {
            4295048017
        }
    }

    fun bound(arg0: bool, arg1: u64, arg2: u64) : u64 {
        if (arg0) {
            (((arg1 as u128) * 10000 / (10000 + (arg2 as u128))) as u64)
        } else {
            ((((arg1 as u128) * (10000 + (arg2 as u128)) + 9999) / 10000) as u64)
        }
    }

    fun bps_gap(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = (arg0 as u128);
        let v1 = (arg1 as u128);
        let v2 = if (v0 > v1) {
            v0 - v1
        } else {
            v1 - v0
        };
        ((v2 * 10000 / v1) as u64)
    }

    fun clamp_offset<T0, T1>(arg0: &0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: u8) : u64 {
        let v0 = (arg1 as u64);
        let v1 = if (v0 == 0) {
            0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 22)
        } else {
            v0
        };
        let v2 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::pv<T0, T1>(arg0, 23);
        if (v1 > v2) {
            v2
        } else {
            v1
        }
    }

    fun climit(arg0: bool) : u128 {
        if (arg0) {
            4295048017
        } else {
            79226673515401279992447579054
        }
    }

    fun core_dex(arg0: u8) : u8 {
        if (arg0 == 1) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_deepbook()
        } else if (arg0 == 2 || arg0 == 3) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_cetus()
        } else if (arg0 == 4) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_bluefin()
        } else {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::dex_momentum()
        }
    }

    public(friend) fun coverage_routes(arg0: u8) : vector<u8> {
        if (arg0 == 0) {
            let v0 = 0x1::vector::empty<u8>();
            let v1 = &mut v0;
            0x1::vector::push_back<u8>(v1, 1);
            0x1::vector::push_back<u8>(v1, 2);
            0x1::vector::push_back<u8>(v1, 3);
            0x1::vector::push_back<u8>(v1, 4);
            0x1::vector::push_back<u8>(v1, 5);
            return v0
        };
        assert!(arg0 >= 1 && arg0 <= 5, 1);
        let v2 = 0x1::vector::empty<u8>();
        0x1::vector::push_back<u8>(&mut v2, arg0);
        v2
    }

    fun cx<T0, T1>(arg0: &mut 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::vault::Vault<T1>, arg2: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::DeepBookAccount<T0, T1>, arg3: &0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::config::LotusConfig, arg4: u64, arg5: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::balance_manager::BalanceManager, arg6: &mut 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg7: bool, arg8: u64, arg9: &0x2::clock::Clock, arg10: &mut 0x2::tx_context::TxContext) : u64 {
        let v0 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lg<T0, T1>(arg0, arg7);
        if (!0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lr(&v0)) {
            return arg8
        };
        let v1 = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::account_open_orders<T0, T1>(arg6, arg5);
        let v2 = 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lo(&v0);
        if (0x2::vec_set::contains<u128>(&v1, &v2)) {
            0xa876c373a5270907acb358d298f6b01d8b8ae991274993b789d94eaae8139264::deepbook_adapter::cancel_order<T0, T1>(arg1, arg2, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::kb<T0, T1>(arg0), arg3, arg4, arg5, arg6, 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lo(&v0), arg9, arg10);
            let v3 = if (arg7) {
                8
            } else {
                64
            };
            arg8 = arg8 | v3;
        };
        0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::lclr<T0, T1>(arg0, arg7);
        arg8
    }

    fun delta(arg0: u64, arg1: u64) : (u64, bool) {
        if (arg1 >= arg0) {
            (arg1 - arg0, false)
        } else {
            (arg0 - arg1, true)
        }
    }

    fun emit_cycle<T0, T1>(arg0: &0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::D<T0, T1>, arg1: u64, arg2: u64, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: AnchorV2, arg8: TakeV2, arg9: LegV2, arg10: LegV2, arg11: u64, arg12: u8, arg13: u64) {
        let v0 = CycleV2{
            schema         : 2,
            desk_id        : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::d0::did<T0, T1>(arg0),
            sequence       : arg1,
            source_ts_ms   : arg2,
            markout_side   : arg3,
            markout_ppb    : arg4,
            conviction_ppm : arg5,
            target_price   : arg6,
            anchor         : arg7,
            take           : arg8,
            bid            : arg9,
            ask            : arg10,
            inventory_base : arg11,
            reason         : arg12,
            status         : arg13,
        };
        0x2::event::emit<CycleV2>(v0);
    }

    fun empty_anchor(arg0: u64) : AnchorV2 {
        AnchorV2{
            source_anchor : arg0,
            live_bid      : 0,
            live_ask      : 0,
            live_mid      : 0,
            drift_bps     : 0,
            drift_ok      : false,
            source_age_ms : 0,
        }
    }

    fun empty_leg(arg0: u8) : LegV2 {
        LegV2{
            desired_price    : 0,
            actual_price     : 0,
            econ_bound       : 0,
            requested_offset : arg0,
            realized_offset  : 0,
            kind             : 0x8588bf772f76920555f443cccfee2fe1b37afb8241105141d3a5159e23d5c3c::m1::kind_none(),
            quantity         : 0,
            order_id         : 0,
            kept             : false,
            cancelled        : false,
            placed           : false,
            breach_cancel    : false,
        }
    }

    fun empty_take() : TakeV2 {
        TakeV2{
            venue           : 0,
            side            : 0,
            quantity        : 0,
            all_in_price    : 0,
            gross_edge_bps  : 0,
            fee             : 0,
            slippage_bps    : 0,
            net_edge_bps    : 0,
            executed        : false,
            base_delta      : 0,
            base_delta_neg  : false,
            quote_delta     : 0,
            quote_delta_neg : false,
        }
    }

    fun ex<T0, T1>(arg0: &0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::Pool<T0, T1>, arg1: bool, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: &0x2::clock::Clock) : u64 {
        if (arg4 == 0) {
            return 0
        };
        let v0 = arg2 * 64;
        let (v1, v2) = if (arg1) {
            let v3 = if (arg4 > v0) {
                arg4 - v0
            } else {
                1
            };
            (v3, arg4)
        } else {
            (arg4, arg4 + v0)
        };
        let (v4, v5) = 0x2c8d603bc51326b8c13cef9dd07031a408a48dddb541963357661df5d3204809::pool::get_level2_range<T0, T1>(arg0, v1, v2, arg1, arg7);
        let v6 = v5;
        let v7 = v4;
        let v8 = 0;
        while (v8 < 0x1::vector::length<u64>(&v7) && v8 < arg3) {
            let v9 = *0x1::vector::borrow<u64>(&v7, v8);
            let v10 = if (arg5 != 0 && v9 == arg5) {
                arg6
            } else {
                0
            };
            if (*0x1::vector::borrow<u64>(&v6, v8) > v10) {
                return v9
            };
            v8 = v8 + 1;
        };
        0
    }

    public(friend) fun fnd(arg0: bool, arg1: u64, arg2: u64, arg3: u64) : bool {
        arg0 && arg1 >= arg3 || arg2 >= arg3
    }

    public(friend) fun imp(arg0: bool, arg1: u64) : u64 {
        if (arg0) {
            1
        } else {
            arg1
        }
    }

    fun implied(arg0: u64, arg1: u64) : u64 {
        if (arg1 == 0) {
            return 0
        };
        let v0 = (arg0 as u128) * 1000000000 / (arg1 as u128);
        if (v0 > 18446744073709551615) {
            0
        } else {
            (v0 as u64)
        }
    }

    public(friend) fun sdn(arg0: u64, arg1: u64) : bool {
        arg1 > 0 && arg0 >= arg1
    }

    fun tick_align(arg0: u64, arg1: u64, arg2: bool) : u64 {
        if (arg1 == 0) {
            return 0
        };
        if (arg2) {
            arg0 - arg0 % arg1
        } else {
            let v1 = arg0 % arg1;
            if (v1 == 0) {
                arg0
            } else {
                arg0 + arg1 - v1
            }
        }
    }

    public(friend) fun widen(arg0: u64, arg1: u64) : u64 {
        let v0 = (arg0 as u128) * ((10000 + arg1) as u128) / 10000;
        if (v0 > 18446744073709551615) {
            18446744073709551615
        } else {
            (v0 as u64)
        }
    }

    // decompiled from Move bytecode v7
}

