module 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::fused {
    public fun arb_bluefin_bluefin_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg2, true, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg10, arg0, arg1, arg3, arg4, arg6);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg10, arg0, arg2, v0, arg7, arg9), v1, arg8, arg9)
    }

    public fun arb_bluefin_bluefin_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg2, false, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg10, arg0, arg1, arg3, arg4, arg6);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg10, arg0, arg2, v0, arg7, arg9), v1, arg8, arg9)
    }

    public fun arb_bluefin_bluefin_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg2, true, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg10, arg0, arg1, arg3, arg4, arg6);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg10, arg0, arg2, v0, arg7, arg9), v1, arg8, arg9)
    }

    public fun arb_bluefin_bluefin_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg2, false, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg10, arg0, arg1, arg3, arg4, arg6);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg10, arg0, arg2, v0, arg7, arg9), v1, arg8, arg9)
    }

    public fun arb_bluefin_cetus_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_cetus_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_cetus_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_cetus_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_magma_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_magma_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_magma_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_magma_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_bluefin_mmt_aa<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_a2b<T1, T0>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_bluefin_mmt_ab<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_a2b<T0, T1>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_b2a<T0, T1>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_bluefin_mmt_ba<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_a2b<T1, T0>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_bluefin_mmt_bb<T0, T1>(arg0: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg1: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_bluefin_b2a<T1, T0>(arg11, arg0, arg1, arg4, arg5, arg7);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_bluefin_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_b2a<T0, T1>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_cetus_bluefin_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_cetus_bluefin_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_cetus_bluefin_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_cetus_bluefin_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_cetus_cetus_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg2, true, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg6, arg10);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg0, arg2, v0, arg7, arg9, arg10), v1, arg8, arg9)
    }

    public fun arb_cetus_cetus_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg2, false, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg3, arg4, arg6, arg10);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg0, arg2, v0, arg7, arg9, arg10), v1, arg8, arg9)
    }

    public fun arb_cetus_cetus_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg2, true, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg3, arg4, arg6, arg10);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg0, arg2, v0, arg7, arg9, arg10), v1, arg8, arg9)
    }

    public fun arb_cetus_cetus_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg2, false, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg3, arg4, arg6, arg10);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg0, arg2, v0, arg7, arg9, arg10), v1, arg8, arg9)
    }

    public fun arb_cetus_magma_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_cetus_magma_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_cetus_magma_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_cetus_magma_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg3: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_magma<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_magma_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_cetus_mmt_aa<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_a2b<T1, T0>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_cetus_mmt_ab<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_b2a<T0, T1>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_cetus_mmt_ba<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_a2b<T1, T0>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_cetus_mmt_bb<T0, T1>(arg0: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg1: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg2: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg3: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_cetus_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_cetus_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_b2a<T0, T1>(arg3, v0, arg8, arg10, arg11, arg2, arg12), v1, arg9, arg10)
    }

    public fun arb_magma_bluefin_aa<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_magma_bluefin_ab<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_magma_bluefin_ba<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_magma_bluefin_bb<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg9, arg10)
    }

    public fun arb_magma_cetus_aa<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_magma_cetus_ab<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_a2b<T0, T1>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_a2b<T0, T1>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_magma_cetus_ba<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_magma_cetus_bb<T0, T1>(arg0: &0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::config::GlobalConfig, arg1: &mut 0x4a35d3dfef55ed3631b7158544c6322a23bc434fe4fca1234cb680ce0505f82d::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_magma_b2a<T1, T0>(arg0, arg1, arg4, arg5, arg7, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_magma_b2a<T1, T0>(arg0, arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg9, arg10)
    }

    public fun arb_mmt_bluefin_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_a2b<T0, T1>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_a2b<T0, T1>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_bluefin_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_a2b<T0, T1>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_a2b<T0, T1>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_bluefin_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_b2a<T1, T0>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_b2a<T1, T0>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_a2b<T1, T0>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_bluefin_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg2: &0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::config::GlobalConfig, arg3: &mut 0x3492c874c1e3b3e2984e8c41b589e642d4d0a5d6459e5a9cfc2d52fd7c89c267::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_bluefin<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_b2a<T1, T0>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_b2a<T1, T0>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_bluefin_b2a<T0, T1>(arg11, arg2, arg3, v0, arg8, arg10), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_cetus_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_a2b<T0, T1>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_a2b<T0, T1>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_cetus_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_a2b<T0, T1>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_a2b<T0, T1>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_cetus_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T1, T0>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T1, T0>(arg3, true, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_b2a<T1, T0>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_b2a<T1, T0>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_a2b<T1, T0>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_cetus_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg2: &0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::config::GlobalConfig, arg3: &mut 0x1eabed72c53feb3805120a081dc15963c204dc8d091542592abaf7a35689b2fb::pool::Pool<T0, T1>, arg4: u64, arg5: u128, arg6: u128, arg7: u128, arg8: u128, arg9: u64, arg10: address, arg11: &0x2::clock::Clock, arg12: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_cetus<T0, T1>(arg3, false, arg6);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_b2a<T1, T0>(arg1, arg4, arg5, arg7, arg11, arg0, arg12);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_b2a<T1, T0>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_cetus_b2a<T0, T1>(arg2, arg3, v0, arg8, arg10, arg11), v1, arg0, arg9, arg10, arg12)
    }

    public fun arb_mmt_mmt_aa<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T1, T0>(arg2, true, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_a2b<T0, T1>(arg1, arg3, arg4, arg6, arg10, arg0, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_a2b<T0, T1>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_a2b<T1, T0>(arg2, v0, arg7, arg9, arg10, arg0, arg11), v1, arg0, arg8, arg9, arg11)
    }

    public fun arb_mmt_mmt_ab<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T0, T1>(arg2, false, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_a2b<T0, T1>(arg1, arg3, arg4, arg6, arg10, arg0, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_a2b<T0, T1>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_b2a<T0, T1>(arg2, v0, arg7, arg9, arg10, arg0, arg11), v1, arg0, arg8, arg9, arg11)
    }

    public fun arb_mmt_mmt_ba<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T1, T0>(arg2, true, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_b2a<T1, T0>(arg1, arg3, arg4, arg6, arg10, arg0, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_b2a<T1, T0>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_a2b<T1, T0>(arg2, v0, arg7, arg9, arg10, arg0, arg11), v1, arg0, arg8, arg9, arg11)
    }

    public fun arb_mmt_mmt_bb<T0, T1>(arg0: &0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::version::Version, arg1: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T1, T0>, arg2: &mut 0x70285592c97965e811e0c6f98dccc3a9c2b4ad854b3594faab9597ada267b860::pool::Pool<T0, T1>, arg3: u64, arg4: u128, arg5: u128, arg6: u128, arg7: u128, arg8: u64, arg9: address, arg10: &0x2::clock::Clock, arg11: &0x2::tx_context::TxContext) : u64 {
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::chk_mmt<T0, T1>(arg2, false, arg5);
        let (v0, v1) = 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::flash_mmt_b2a<T1, T0>(arg1, arg3, arg4, arg6, arg10, arg0, arg11);
        0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::repay_settle_mmt_b2a<T1, T0>(arg1, 0x21a110794bab7334c72bfb41a3e2daeea850899cb71e820e1ec4ac173f3c5e50::clmm::swap_mmt_b2a<T0, T1>(arg2, v0, arg7, arg9, arg10, arg0, arg11), v1, arg0, arg8, arg9, arg11)
    }

    // decompiled from Move bytecode v7
}

